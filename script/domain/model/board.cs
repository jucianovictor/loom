namespace Loom.Domain;

/// <summary>
/// Regras do Solitaire Associations. Não conhece nó, cena, áudio nem banco.
/// </summary>
public sealed class Board
{
    public enum MoveResult { Ok, NoOp, NotPlayable, RuleViolation, NeedsCategory, WrongCategory }

    public Deck Deck { get; private set; } = null!;
    public Pile Stock { get; private set; } = null!;
    public Pile Waste { get; private set; } = null!;
    public List<Pile> Foundations { get; } = new();
    public List<Pile> Columns { get; } = new();
    public int MovesLeft { get; private set; }
    public int MovesUsed { get; private set; }
    public int CompletedCount { get; private set; }
    public int MismatchPenalty { get; set; } = 1;
    public int UndoLimit { get; set; } = 2;
    public int UndosLeft { get; private set; }

    public event Action<Card>? StockDrawn;
    public event Action? StockRecycled;
    public event Action<IReadOnlyList<Card>, Pile, Pile>? CardsMoved;
    public event Action<Card, Pile>? CardRevealed;
    public event Action<Card, Pile, MoveResult>? MoveRejected;
    public event Action<Category, Pile, IReadOnlyList<Card>>? CategoryCompleted;
    public event Action<int>? MovesChanged;
    public event Action<int>? UndosChanged;
    public event Action? UndoApplied;
    public event Action? Won;
    public event Action? OutOfMoves;

    private sealed record Snapshot(List<List<Card>> Piles, int[] FaceDown, int MovesUsed, int Completed);

    private readonly List<Snapshot> _history = new();
    private bool _finished;
    private Random _random = new();

    public void Setup(Deck source, int columnCount, int foundationCount, int columnDepth, int rngSeed = -1)
    {
        Deck = source;
        _random = rngSeed >= 0 ? new Random(rngSeed) : new Random();
        MovesLeft = Deck.MaxMoves;
        MovesUsed = 0;
        CompletedCount = 0;
        UndosLeft = Math.Max(UndoLimit, 0);
        _history.Clear();
        _finished = false;

        var categoryTotal = Deck.Categories.Count;
        var columnTotal = Math.Max(columnCount, 2);
        var minFoundations = Math.Max(1, categoryTotal - (columnTotal - 1));
        var foundationTotal = Math.Clamp(foundationCount, minFoundations, Math.Max(categoryTotal, 1));

        Stock = new Pile(Pile.Kind.Stock);
        Waste = new Pile(Pile.Kind.Waste);
        Foundations.Clear();
        for (var i = 0; i < foundationTotal; i++)
            Foundations.Add(new Pile(Pile.Kind.Foundation, i));
        Columns.Clear();
        for (var i = 0; i < columnTotal; i++)
            Columns.Add(new Pile(Pile.Kind.Column, i));

        var words = Deck.WordCards();
        Shuffle(words);
        var dealt = Math.Min(columnTotal * Math.Max(columnDepth, 1), words.Count);
        for (var i = 0; i < dealt; i++)
            Columns[i % columnTotal].Cards.Add(Pop(words));
        foreach (var column in Columns)
            column.FaceDownCount = Math.Max(column.Cards.Count - 1, 0);

        var bases = Deck.BaseCards();
        Shuffle(bases);
        var opener = Pop(bases);
        words.AddRange(bases);
        Shuffle(words);
        words.Add(opener);
        Stock.Cards = words;
    }

    public bool IsPlayable() => !_finished && MovesLeft > 0;

    public bool IsWon => _finished;

    public void AddMoves(int amount)
    {
        MovesLeft += amount;
        MovesChanged?.Invoke(MovesLeft);
    }

    public Pile? FindPile(Card card)
    {
        foreach (var pile in AllPiles())
        {
            if (pile.Cards.Contains(card))
                return pile;
        }
        return null;
    }

    public List<Pile> AllPiles()
    {
        var piles = new List<Pile> { Stock, Waste };
        piles.AddRange(Foundations);
        piles.AddRange(Columns);
        return piles;
    }

    public Category CategoryOf(Card card) => Deck.FindCategory(card.CategoryId)!;

    public bool DrawFromStock()
    {
        if (!IsPlayable())
            return false;
        if (Stock.IsEmpty && Waste.IsEmpty)
            return false;
        Remember();
        if (Stock.IsEmpty)
        {
            while (!Waste.IsEmpty)
                Stock.Cards.Add(Pop(Waste.Cards));
            StockRecycled?.Invoke();
            return true;
        }

        var card = Pop(Stock.Cards);
        Waste.Cards.Add(card);
        Spend(1);
        StockDrawn?.Invoke(card);
        CheckOutOfMoves();
        return true;
    }

    public List<Card> MovableRun(Card card)
    {
        var run = new List<Card>();
        var pile = FindPile(card);
        if (pile == null)
            return run;
        var start = pile.Cards.IndexOf(card);
        switch (pile.Type)
        {
            case Pile.Kind.Waste:
                if (start == pile.Cards.Count - 1)
                    run.Add(card);
                break;
            case Pile.Kind.Column:
                if (!pile.IsFaceUp(start))
                    return run;
                for (var i = start; i < pile.Cards.Count; i++)
                {
                    if (pile.Cards[i].CategoryId != card.CategoryId)
                        return new List<Card>();
                    run.Add(pile.Cards[i]);
                }
                break;
        }
        return run;
    }

    public MoveResult CheckMove(Card card, Pile? target)
    {
        if (!IsPlayable())
            return MoveResult.NotPlayable;
        var source = FindPile(card);
        if (source == null || target == null || target == source)
            return MoveResult.NoOp;
        if (MovableRun(card).Count == 0)
            return MoveResult.RuleViolation;
        return target.Type switch
        {
            Pile.Kind.Foundation => CheckFoundation(card, target),
            Pile.Kind.Column => CheckColumn(card, source, target),
            _ => MoveResult.RuleViolation,
        };
    }

    public MoveResult TryMove(Card card, Pile target)
    {
        var result = CheckMove(card, target);
        if (result is MoveResult.NoOp or MoveResult.NotPlayable)
            return result;
        if (result != MoveResult.Ok)
        {
            if (result == MoveResult.WrongCategory && MismatchPenalty > 0)
                Spend(MismatchPenalty);
            MoveRejected?.Invoke(card, target, result);
            CheckOutOfMoves();
            return result;
        }

        Remember();
        var source = FindPile(card)!;
        var run = MovableRun(card);
        source.Cards.RemoveRange(source.Cards.Count - run.Count, run.Count);
        target.Cards.AddRange(run);
        Spend(1);
        CardsMoved?.Invoke(run, source, target);
        RevealTop(source);
        if (target.Type == Pile.Kind.Foundation)
            CheckCompletion(target);
        CheckOutOfMoves();
        return result;
    }

    public bool CanUndo => !_finished && UndosLeft > 0 && _history.Count > 0;

    /// <summary>Volta uma jogada (compra, movimento ou reciclagem). Limitado a UndoLimit usos por partida.</summary>
    public bool Undo()
    {
        if (!CanUndo)
            return false;
        var snapshot = _history[^1];
        _history.RemoveAt(_history.Count - 1);
        var piles = AllPiles();
        for (var i = 0; i < piles.Count; i++)
        {
            piles[i].Cards = new List<Card>(snapshot.Piles[i]);
            piles[i].FaceDownCount = snapshot.FaceDown[i];
        }
        MovesLeft += MovesUsed - snapshot.MovesUsed;
        MovesUsed = snapshot.MovesUsed;
        CompletedCount = snapshot.Completed;
        UndosLeft -= 1;
        MovesChanged?.Invoke(MovesLeft);
        UndosChanged?.Invoke(UndosLeft);
        UndoApplied?.Invoke();
        return true;
    }

    private void Remember()
    {
        if (UndoLimit <= 0)
            return;
        var piles = AllPiles();
        var cards = new List<List<Card>>(piles.Count);
        var faceDown = new int[piles.Count];
        for (var i = 0; i < piles.Count; i++)
        {
            cards.Add(new List<Card>(piles[i].Cards));
            faceDown[i] = piles[i].FaceDownCount;
        }
        _history.Add(new Snapshot(cards, faceDown, MovesUsed, CompletedCount));
        while (_history.Count > UndoLimit)
            _history.RemoveAt(0);
    }

    private MoveResult CheckFoundation(Card card, Pile target)
    {
        if (target.IsEmpty)
            return card.IsCategory ? MoveResult.Ok : MoveResult.NeedsCategory;
        if (card.IsCategory)
            return MoveResult.RuleViolation;
        return card.CategoryId == target.Cards[0].CategoryId ? MoveResult.Ok : MoveResult.WrongCategory;
    }

    private static MoveResult CheckColumn(Card card, Pile source, Pile target)
    {
        if (card.IsCategory)
            return MoveResult.RuleViolation;
        if (target.IsEmpty)
        {
            var wholeColumn = source.Type == Pile.Kind.Column && source.Cards[0] == card;
            return wholeColumn ? MoveResult.NoOp : MoveResult.Ok;
        }
        return target.Top!.CategoryId == card.CategoryId ? MoveResult.Ok : MoveResult.WrongCategory;
    }

    private void RevealTop(Pile pile)
    {
        if (pile.Type != Pile.Kind.Column || pile.IsEmpty)
            return;
        if (pile.FaceDownCount >= pile.Cards.Count)
        {
            pile.FaceDownCount = pile.Cards.Count - 1;
            CardRevealed?.Invoke(pile.Top!, pile);
        }
    }

    private void CheckCompletion(Pile pile)
    {
        var category = CategoryOf(pile.Cards[0]);
        if (pile.Cards.Count < category.Cards.Count + 1)
            return;
        var collected = pile.Cards.ToList();
        pile.Cards.Clear();
        CompletedCount += 1;
        CategoryCompleted?.Invoke(category, pile, collected);
        if (CompletedCount >= Deck.Categories.Count)
        {
            _finished = true;
            Won?.Invoke();
        }
    }

    private void Spend(int amount)
    {
        MovesUsed += amount;
        MovesLeft = Math.Max(MovesLeft - amount, 0);
        MovesChanged?.Invoke(MovesLeft);
    }

    private void CheckOutOfMoves()
    {
        if (!_finished && MovesLeft <= 0)
            OutOfMoves?.Invoke();
    }

    private void Shuffle(List<Card> cards)
    {
        for (var i = cards.Count - 1; i > 0; i--)
        {
            var j = _random.Next(0, i + 1);
            (cards[i], cards[j]) = (cards[j], cards[i]);
        }
    }

    private static Card Pop(List<Card> cards)
    {
        var card = cards[^1];
        cards.RemoveAt(cards.Count - 1);
        return card;
    }
}
