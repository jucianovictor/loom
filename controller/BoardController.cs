using Godot;
using Loom.Domain;
using Loom.Presentation;

namespace Loom;

public partial class BoardController : Node2D
{
	public event Action<Card>? CardSelected;
	public event Action<Card>? CardInspected;
	public event Action<Card, bool>? CardPlaced;
	public event Action<Card, Board.MoveResult>? InvalidMove;
	public event Action? StockDrawn;
	public event Action? StockRecycled;
	public event Action<Category, int, int>? CategoryCompleted;
	public event Action<int>? MovesChanged;
	public event Action<int>? UndosChanged;
	public event Action<int, int>? UndoApplied;
	public event Action? OutOfMoves;
	public event Action<int>? GameWon;

	private const float DesignHeight = 1920f;
	private const int StockVisibleDepth = 5;
	private const float StockStep = 3f;
	private const string HintAgain = "LABEL_AGAIN";

	[Export] public PackedScene CardScene { get; set; } = null!;
	[Export] public PackedScene SlotScene { get; set; } = null!;
	[Export(PropertyHint.Range, "2,6")] public int ColumnCount { get; set; } = 4;
	[Export(PropertyHint.Range, "1,4")] public int FoundationCount { get; set; } = 4;
	[Export(PropertyHint.Range, "1,6")] public int ColumnDepth { get; set; } = 3;
	[Export(PropertyHint.Range, "0,9")] public int UndoLimit { get; set; } = 2;
	[Export(PropertyHint.Range, "0,3")] public int MismatchPenalty { get; set; } = 1;
	[Export] public float SideMargin { get; set; } = 36f;
	[Export] public float MaxSlotGap { get; set; } = 16f;
	[Export] public float TopRowY { get; set; } = 316f;
	[Export] public float FoundationRowY { get; set; } = 662f;
	[Export] public float WasteFanStep { get; set; } = 56f;
	[Export] public float WasteShift { get; set; } = 24f;
	[Export] public float ColumnsY { get; set; } = 926f;
	[Export] public float FaceDownStep { get; set; } = 46f;
	[Export] public float FaceUpStep { get; set; } = 70f;
	[Export] public float FoundationStep { get; set; } = 3f;
	[Export(PropertyHint.Range, "0.05,0.9")] public float MinDropOverlap { get; set; } = 0.2f;
	[Export] public float DealInterval { get; set; } = 0.05f;
	[Export] public float CompletionDelay { get; set; } = 0.3f;

	private Board? _model;
	private Deck? _deck;
	private string _cardLanguage = "";
	private Palette _palette = new();
	private readonly Dictionary<Card, CardController> _nodes = new();
	private readonly Dictionary<Pile, DeckSlotController> _slots = new();
	private CardController? _active;
	private readonly List<CardController> _draggedRun = new();
	private DeckSlotController? _hoverSlot;
	private CardController? _hoverCard;
	private bool _dealing;
	private Tween? _dealTween;
	private Node2D _slotsRoot = null!;
	private Node2D _cardsRoot = null!;

	public override void _Ready()
	{
		_slotsRoot = GetNode<Node2D>("Slots");
		_cardsRoot = GetNode<Node2D>("Cards");
		SetProcess(false);
		GetViewport().SizeChanged += OnViewportResized;
	}

	public void StartGame(Deck deck, string cardLanguage, int rngSeed = -1)
	{
		ClearBoard();
		_deck = deck;
		_cardLanguage = cardLanguage;
		_model = new Board { MismatchPenalty = MismatchPenalty, UndoLimit = UndoLimit };
		_model.Setup(deck, ColumnCount, FoundationCount, ColumnDepth, rngSeed);
		ConnectModel();
		BuildSlots();
		BuildCards();
		PlayDeal();
		MovesChanged?.Invoke(_model.MovesLeft);
		UndosChanged?.Invoke(_model.UndosLeft);
	}

	public bool Undo()
	{
		if (_model == null || _dealing || _active != null || !_model.CanUndo)
			return false;
		return _model.Undo();
	}

	public void AddMoves(int amount) => _model?.AddMoves(amount);

	public void ApplyPalette(Palette palette)
	{
		_palette = palette;
		if (_model == null)
			return;
		foreach (var pile in _model.AllPiles())
		{
			SlotOf(pile).ApplyPalette(palette);
			foreach (var card in pile.Cards)
				NodeOf(card).ApplyPalette(palette, PaperOf(card, pile));
		}
	}

	public bool IsPlayable() => _model != null && _model.IsPlayable() && !_dealing;

	public override void _UnhandledInput(InputEvent @event)
	{
		if (@event is InputEventMouseButton button)
		{
			button = (InputEventMouseButton)MakeInputLocal(button);
			if (button.ButtonIndex != MouseButton.Left)
				return;
			if (button.Pressed)
				PointerPressed(button.Position);
			else
				PointerReleased();
		}
		else if (@event is InputEventMouseMotion motion && _active != null)
		{
			motion = (InputEventMouseMotion)MakeInputLocal(motion);
			_active.PointerMoved(motion.Position);
		}
	}

	private void PointerPressed(Vector2 point)
	{
		if (_model == null || _dealing || _active != null)
			return;
		if (SlotOf(_model.Stock).ContainsPoint(point))
		{
			_model.DrawFromStock();
			return;
		}
		var node = CardAt(point);
		if (node == null || !node.FaceUp)
			return;
		_active = node;
		var canDrag = _model.IsPlayable() && _model.MovableRun(node.Data).Count > 0;
		node.Press(point, canDrag);
	}

	private void PointerReleased() => _active?.Release();

	public Card? CardAtGlobal(Vector2 global) => _model == null ? null : CardAt(ToLocal(global))?.Data;

	private CardController? CardAt(Vector2 point)
	{
		var piles = new List<Pile> { _model!.Waste };
		piles.AddRange(_model.Foundations);
		piles.AddRange(_model.Columns);
		foreach (var pile in piles)
		{
			for (var i = pile.Cards.Count - 1; i >= 0; i--)
			{
				var node = NodeOf(pile.Cards[i]);
				if (node.ContainsPoint(point))
					return node;
			}
		}
		return null;
	}

	public override void _Process(double delta)
	{
		if (_active != null && _active.State == CardController.Motion.Dragging)
			SetHover(PileUnder(_active));
	}

	private void OnCardPicked(CardController node) => CardSelected?.Invoke(node.Data);
	private void OnCardLongPressed(CardController node) => CardInspected?.Invoke(node.Data);

	private void OnCardDragStarted(CardController node)
	{
		var run = _model!.MovableRun(node.Data);
		_draggedRun.Clear();
		var previous = node;
		for (var i = 0; i < run.Count; i++)
		{
			var member = NodeOf(run[i]);
			_draggedRun.Add(member);
			if (i > 0)
			{
				member.Follow(previous, new Vector2(0f, FaceUpStep), i);
				previous = member;
			}
		}
		SetProcess(true);
	}

	private void OnCardReleased(CardController node, bool dragged)
	{
		_active = null;
		SetProcess(false);
		SetHover(null);
		if (!dragged)
			return;
		var source = _model!.FindPile(node.Data);
		var target = PileUnder(node);
		var result = Board.MoveResult.NoOp;
		if (target != null)
			result = _model.TryMove(node.Data, target);
		_draggedRun.Clear();
		if (result == Board.MoveResult.Ok)
			return;
		var soft = result is Board.MoveResult.NoOp or Board.MoveResult.NotPlayable;
		if (source != null)
			RefreshPile(source, soft ? CardController.SettleStyle.Glide : CardController.SettleStyle.BounceBack);
	}

	private void ConnectModel()
	{
		var model = _model!;
		model.StockDrawn += OnModelStockDrawn;
		model.StockRecycled += OnModelStockRecycled;
		model.CardsMoved += OnModelCardsMoved;
		model.CardRevealed += OnModelCardRevealed;
		model.MoveRejected += OnModelMoveRejected;
		model.CategoryCompleted += OnModelCategoryCompleted;
		model.MovesChanged += moves => MovesChanged?.Invoke(moves);
		model.UndosChanged += left => UndosChanged?.Invoke(left);
		model.UndoApplied += OnModelUndone;
		model.Won += () => GameWon?.Invoke(_model!.MovesUsed);
		model.OutOfMoves += () => OutOfMoves?.Invoke();
	}

	private void OnModelStockDrawn(Card card)
	{
		var node = NodeOf(card);
		node.RaiseForFlight();
		node.SetFaceUp(true, true);
		RefreshPile(_model!.Waste, CardController.SettleStyle.Snap);
		RefreshPile(_model.Stock);
		StockDrawn?.Invoke();
	}

	private void OnModelStockRecycled()
	{
		for (var i = 0; i < _model!.Stock.Cards.Count; i++)
		{
			var node = NodeOf(_model.Stock.Cards[i]);
			node.RaiseForFlight(i);
			node.SetFaceUp(false, true);
		}
		RefreshPile(_model.Stock, CardController.SettleStyle.Glide, 0.03f);
		UpdateSlotLabels();
		StockRecycled?.Invoke();
	}

	private void OnModelCardsMoved(IReadOnlyList<Card> cards, Pile from, Pile to)
	{
		var onFoundation = to.Type == Pile.Kind.Foundation;
		for (var i = 0; i < cards.Count; i++)
		{
			var node = NodeOf(cards[i]);
			node.RaiseForFlight(i);
			if (onFoundation && cards[i].IsWord)
				node.SetPaper(PaperOf(cards[i], to));
		}
		RefreshPile(to, CardController.SettleStyle.Snap);
		RefreshPile(from);
		CardPlaced?.Invoke(cards[0], onFoundation);
	}

	private void OnModelCardRevealed(Card card, Pile pile)
	{
		NodeOf(card).SetFaceUp(true, true, 0.12f);
		RefreshPile(pile);
	}

	private void OnModelMoveRejected(Card card, Pile target, Board.MoveResult reason) =>
		InvalidMove?.Invoke(card, reason);

	private void OnModelCategoryCompleted(Category category, Pile pile, IReadOnlyList<Card> cards)
	{
		var gatherAt = SlotOf(pile).Position;
		for (var i = 0; i < cards.Count; i++)
		{
			var node = NodeOf(cards[i]);
			_nodes.Remove(cards[i]);
			node.Vanish(gatherAt, CompletionDelay + 0.04f * i);
		}
		UpdateSlotLabels();
		CategoryCompleted?.Invoke(category, _model!.CompletedCount, _deck!.Categories.Count);
	}

	private void ClearBoard()
	{
		if (_dealTween != null && _dealTween.IsValid())
			_dealTween.Kill();
		foreach (var child in _cardsRoot.GetChildren())
			child.QueueFree();
		foreach (var child in _slotsRoot.GetChildren())
			child.QueueFree();
		_nodes.Clear();
		_slots.Clear();
		_draggedRun.Clear();
		_active = null;
		_hoverSlot = null;
		_hoverCard = null;
		_dealing = false;
		SetProcess(false);
	}

	private void BuildSlots()
	{
		foreach (var pile in _model!.AllPiles())
		{
			var slot = SlotScene.Instantiate<DeckSlotController>();
			_slotsRoot.AddChild(slot);
			_slots[pile] = slot;
			slot.ApplyPalette(_palette);
			if (pile.Type == Pile.Kind.Waste)
				slot.SetOutlineVisible(false);
			slot.SetCrownVisible(pile.Type == Pile.Kind.Foundation);
		}
		LayoutSlots();
	}

	private void BuildCards()
	{
		var origin = SlotOf(_model!.Stock).Position;
		var order = 0;
		foreach (var pile in _model.AllPiles())
		{
			foreach (var card in pile.Cards)
			{
				var node = CreateCardNode(card, pile, origin);
				node.ZIndex = order;
				order += 1;
			}
		}
	}

	private CardController CreateCardNode(Card card, Pile pile, Vector2 origin)
	{
		var node = CardScene.Instantiate<CardController>();
		_cardsRoot.AddChild(node);
		var category = _deck!.FindCategory(card.CategoryId);
		node.Setup(card, card.Word.In(_cardLanguage), category?.Title.In(_cardLanguage) ?? "");
		node.ApplyPalette(_palette, PaperOf(card, pile));
		if (card.IsCategory)
			node.SetProgress(0, category!.Cards.Count);
		node.Position = origin;
		node.Picked += OnCardPicked;
		node.LongPressed += OnCardLongPressed;
		node.DragStarted += OnCardDragStarted;
		node.Released += OnCardReleased;
		_nodes[card] = node;
		return node;
	}

	private void OnModelUndone()
	{
		SetHover(null);
		foreach (var pile in _model!.AllPiles())
		{
			for (var i = 0; i < pile.Cards.Count; i++)
			{
				var card = pile.Cards[i];
				if (!_nodes.TryGetValue(card, out var node))
				{
					node = CreateCardNode(card, pile, SlotOf(pile).Position);
					node.SetFaceUp(pile.Type != Pile.Kind.Stock && (pile.Type != Pile.Kind.Column || pile.IsFaceUp(i)));
				}
				else
				{
					var faceUp = pile.Type != Pile.Kind.Stock && (pile.Type != Pile.Kind.Column || pile.IsFaceUp(i));
					node.SetFaceUp(faceUp, true);
				}
				node.ApplyPalette(_palette, PaperOf(card, pile));
			}
		}
		foreach (var pile in _model.AllPiles())
			RefreshPile(pile, CardController.SettleStyle.Glide);
		UndoApplied?.Invoke(_model.CompletedCount, _deck!.Categories.Count);
	}

	private void PlayDeal()
	{
		_dealing = true;
		RefreshPile(_model!.Stock);
		var order = 0;
		for (var row = 0; row < ColumnDepth; row++)
		{
			foreach (var pile in _model.Columns)
			{
				if (row >= pile.Cards.Count)
					continue;
				var node = NodeOf(pile.Cards[row]);
				var delay = DealInterval * order;
				node.RaiseForFlight(order);
				node.SetShadowEnabled(row == pile.Cards.Count - 1);
				node.Settle(RestPosition(pile, row), row, CardController.SettleStyle.Glide, delay);
				if (pile.IsFaceUp(row))
					node.SetFaceUp(true, true, delay + 0.12f);
				order += 1;
			}
		}
		UpdateSlotLabels();
		_dealTween = CreateTween();
		_dealTween.TweenInterval(DealInterval * order + 0.35f);
		_dealTween.TweenCallback(Callable.From(() => _dealing = false));
	}

	private void OnViewportResized()
	{
		if (_model == null)
			return;
		LayoutSlots();
		foreach (var pile in _model.AllPiles())
			RefreshPile(pile);
	}

	private void LayoutSlots()
	{
		var view = GetViewportRect().Size;
		var spanCount = Math.Max(_model!.Columns.Count, _model.Foundations.Count);
		var pitch = CardController.Size.X + MaxSlotGap;
		if (spanCount > 1)
		{
			var available = view.X - 2f * SideMargin - CardController.Size.X;
			pitch = Mathf.Min(pitch, available / (spanCount - 1));
		}
		var left = view.X * 0.5f - pitch * (spanCount - 1) * 0.5f;
		var extraY = Mathf.Max(view.Y - DesignHeight, 0f) * 0.25f;
		var topY = TopRowY + extraY;
		var foundationY = FoundationRowY + extraY;
		var columnShift = (spanCount - _model.Columns.Count) * 0.5f;
		for (var i = 0; i < _model.Foundations.Count; i++)
			SlotOf(_model.Foundations[i]).Position = new Vector2(left + pitch * i, foundationY);
		SlotOf(_model.Waste).Position = new Vector2(left + pitch + WasteShift, topY);
		SlotOf(_model.Stock).Position = new Vector2(left + pitch * (spanCount - 1), topY);
		for (var i = 0; i < _model.Columns.Count; i++)
			SlotOf(_model.Columns[i]).Position = new Vector2(left + pitch * (i + columnShift), ColumnsY + extraY);
	}
	private Vector2 RestPosition(Pile pile, int cardIndex)
	{
		var rest = SlotOf(pile).Position;
		switch (pile.Type)
		{
			case Pile.Kind.Stock:
				return rest - new Vector2(0f, StockStep * Math.Min(cardIndex, StockVisibleDepth));
			case Pile.Kind.Foundation:
				return rest + new Vector2(FoundationStep, FoundationStep) * cardIndex;
			case Pile.Kind.Column:
				var faceDown = Math.Min(cardIndex, pile.FaceDownCount);
				var faceUp = cardIndex - faceDown;
				return rest + new Vector2(0f, FaceDownStep * faceDown + FaceUpStep * faceUp);
			case Pile.Kind.Waste:
				var depth = Math.Min(pile.Cards.Count - 1 - cardIndex, 2);
				return rest + new Vector2(WasteFanStep * depth, 0f);
			default:
				return rest;
		}
	}

	private void RefreshPile(Pile pile, CardController.SettleStyle style = CardController.SettleStyle.Glide, float stagger = 0f)
	{
		var last = pile.Cards.Count - 1;
		var onFoundation = pile.Type == Pile.Kind.Foundation;
		for (var i = 0; i < pile.Cards.Count; i++)
		{
			var node = NodeOf(pile.Cards[i]);
			var stackZ = onFoundation ? pile.Cards.Count - i : i;
			node.SetShadowEnabled(i == (onFoundation ? 0 : last));
			node.SetBadgeVisible(onFoundation);
			var target = RestPosition(pile, i);
			if (node.IsRestingAt(target, stackZ))
				continue;
			node.Settle(target, stackZ, style, stagger * i);
		}
		UpdateSlotLabels();
	}

	private void UpdateSlotLabels()
	{
		var stockSlot = SlotOf(_model!.Stock);
		stockSlot.SetCountText(_model.Stock.IsEmpty ? "" : _model.Stock.Cards.Count.ToString());
		stockSlot.SetHintText(_model.Waste.IsEmpty ? "" : HintAgain);
		foreach (var pile in _model.Foundations)
		{
			if (pile.IsEmpty || !pile.Cards[0].IsCategory)
				continue;
			var total = _model.CategoryOf(pile.Cards[0]).Cards.Count;
			NodeOf(pile.Cards[0]).SetProgress(pile.Cards.Count - 1, total);
		}
	}

	private Pile? PileUnder(CardController node)
	{
		var cardRect = new Rect2(node.Position - CardController.Size * 0.5f, CardController.Size);
		var source = _model!.FindPile(node.Data);
		Pile? best = null;
		var bestArea = cardRect.Area * MinDropOverlap;
		var candidates = new List<Pile>();
		candidates.AddRange(_model.Foundations);
		candidates.AddRange(_model.Columns);
		foreach (var pile in candidates)
		{
			var held = pile == source ? _draggedRun.Count : 0;
			var area = cardRect.Intersection(PileBounds(pile, held)).Area;
			if (area > bestArea)
			{
				best = pile;
				bestArea = area;
			}
		}
		return best;
	}

	private Rect2 PileBounds(Pile pile, int held)
	{
		var topLeft = SlotOf(pile).Position - CardController.Size * 0.5f;
		var resting = Math.Max(pile.Cards.Count - held, 1);
		var bottom = RestPosition(pile, resting - 1).Y + CardController.Size.Y * 0.5f;
		return new Rect2(topLeft, new Vector2(CardController.Size.X, bottom - topLeft.Y));
	}

	private void SetHover(Pile? pile)
	{
		DeckSlotController? slot = null;
		CardController? card = null;
		if (pile != null && pile != _model!.FindPile(_active!.Data))
		{
			if (pile.IsEmpty)
				slot = SlotOf(pile);
			else
				card = NodeOf(pile.Top!);
		}
		if (slot != _hoverSlot)
		{
			_hoverSlot?.SetHighlight(false);
			slot?.SetHighlight(true);
			_hoverSlot = slot;
		}
		if (card != _hoverCard)
		{
			if (IsInstanceValid(_hoverCard))
				_hoverCard!.SetHighlight(false);
			card?.SetHighlight(true);
			_hoverCard = card;
		}
	}

	private Color PaperOf(Card card, Pile pile)
	{
		if (card.IsWord && pile.Type != Pile.Kind.Foundation)
			return _palette.Card;
		var category = _deck!.FindCategory(card.CategoryId)!;
		return _palette.CategoryColor(_deck.Categories.IndexOf(category));
	}

	private CardController NodeOf(Card card) => _nodes[card];
	private DeckSlotController SlotOf(Pile pile) => _slots[pile];
}
