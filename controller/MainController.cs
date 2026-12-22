using Godot;
using Loom.Domain;
using Loom.Infrastructure;
using Loom.Presentation;

namespace Loom;

public partial class MainController : Node
{
    private enum Phase { ChoosingLanguage, ChoosingLevel, Playing, Won, OutOfMoves }

    [Export] public int StartDeckIndex { get; set; }
    [Export] public int ExtraMoves { get; set; } = 5;
    [Export] public int InspectLimit { get; set; } = 2;
    [Export] public float EndScreenDelay { get; set; } = 1.5f;

    private App? _app;
    private LanguagePreference _preference = new();
    private readonly Palette _palette = new();
    private IReadOnlyList<string> _deckIds = Array.Empty<string>();
    private Deck? _deck;
    private int _deckIndex;
    private Phase _phase = Phase.ChoosingLanguage;
    private int _combo;
    private Card? _focusedCard;
    private int _movesLeft;
    private int _inspectsLeft;
    private int _session;

    private BoardController _board = null!;
    private HudController _hud = null!;
    private EndScreenController _endScreen = null!;
    private LanguageSelectController _languageSelect = null!;
    private LevelSelectController _levelSelect = null!;
    private Phase _resumePhase = Phase.ChoosingLanguage;
    private AudioController _audio = null!;
    private BackgroundController _background = null!;
    private ColorRect _postFx = null!;

    public override void _Ready()
    {
        _board = GetNode<BoardController>("BoardLayer/Board");
        _hud = GetNode<HudController>("UiLayer/Hud");
        _endScreen = GetNode<EndScreenController>("UiLayer/EndScreen");
        _languageSelect = GetNode<LanguageSelectController>("UiLayer/LanguageSelect");
        _levelSelect = GetNode<LevelSelectController>("UiLayer/LevelSelect");
        _audio = GetNode<AudioController>("AudioController");
        _background = GetNode<BackgroundController>("BackgroundLayer/Background");
        _postFx = GetNode<ColorRect>("PostLayer/PostFx");

        _board.CardSelected += OnCardSelected;
        _board.CardPlaced += OnCardPlaced;
        _board.InvalidMove += OnInvalidMove;
        _board.StockDrawn += OnStockDrawn;
        _board.StockRecycled += _audio.PlaySlide;
        _board.CategoryCompleted += OnCategoryCompleted;
        _board.MovesChanged += OnMovesChanged;
        _board.OutOfMoves += OnOutOfMoves;
        _board.GameWon += OnGameWon;
        _hud.UndoPressed += OnUndoPressed;
        _board.UndosChanged += _hud.SetUndos;
        _board.UndoApplied += OnUndoApplied;
        _hud.InspectPressed += OnInspectPressed;
        _hud.InspectDropped += OnInspectDropped;
        _endScreen.RestartRequested += RestartDeck;
        _endScreen.NextDeckRequested += NextDeck;
        _endScreen.ExtraMovesRequested += OnExtraMovesRequested;
        _languageSelect.KnownLanguageChanged += InterfaceLocale.Set;
        _languageSelect.LanguagesConfirmed += OnLanguagesConfirmed;
        _levelSelect.DeckChosen += OnDeckChosen;
        _levelSelect.Closed += OnLevelMenuClosed;
        _hud.LevelsPressed += () => OpenLevelMenu(true);

        ChooseLanguages();
    }

    private void ApplyPalette()
    {
        _background.ShowColor(BackgroundColor());
        ((ShaderMaterial)_postFx.Material).SetShaderParameter("vignette_color", _palette.Vignette());
        _board.ApplyPalette(_palette);
        _hud.ApplyPalette(_palette);
        _endScreen.ApplyPalette(_palette);
        _languageSelect.ApplyPalette(_palette);
        _levelSelect.ApplyPalette(_palette);
    }

    private void OnUndoPressed()
    {
        if (_phase == Phase.Playing)
            _board.Undo();
    }

    private void OnUndoApplied(int completed, int total)
    {
        SetCombo(0);
        _hud.SetProgress(completed, total);
        _hud.HideCardInfo();
        _audio.PlaySlide();
    }

    private void ChooseLanguages()
    {
        if (OS.HasFeature("editor"))
            DatabaseBuilder.RebuildIfStale();
        _app = App.Open();
        if (_app == null)
        {
            GD.PushError($"MainController: nenhum idioma em {SqliteDatabase.ContentPath}.");
            return;
        }
        var catalog = _app.LoadLanguages.Execute();
        if (catalog.Languages.Count == 0)
        {
            GD.PushError($"MainController: nenhum idioma em {SqliteDatabase.ContentPath}.");
            return;
        }
        InterfaceLocale.Apply(catalog);
        var codes = new List<string>();
        foreach (var language in catalog.Languages)
            codes.Add(language.Code);
        _preference = _app.RestoreLanguage.Execute(codes);
        var known = _preference.Known;
        if (known.Length == 0)
            known = _app.GuessLanguage.Execute(OS.GetLocale(), codes);
        InterfaceLocale.Set(known);
        ApplyPalette();
        _hud.Visible = false;
        _languageSelect.Present(catalog.Languages, known, _preference.Learning);
    }

    private void OnLanguagesConfirmed(string known, string learning)
    {
        if (_phase != Phase.ChoosingLanguage || _app == null)
            return;
        var deckIds = _app.ListDecks.Execute(learning);
        if (deckIds.Count == 0)
        {
            _languageSelect.ShowNotice("MSG_NO_DECKS");
            return;
        }
        if (!_app.StoreLanguage.Execute(known, learning))
            return;
        _preference.Known = known;
        _preference.Learning = learning;
        _deckIds = deckIds;
        InterfaceLocale.Set(known);
        _languageSelect.Dismiss();
        _phase = Phase.ChoosingLevel;
        OpenLevelMenu(false);
    }

    private void ShowPlay()
    {
        _hud.Visible = true;
        _hud.SetLevelsAvailable(true);
        _board.Visible = true;
    }

    private void OpenLevelMenu(bool canClose)
    {
        if (_app == null || _phase == Phase.ChoosingLanguage)
            return;
        if (_phase != Phase.ChoosingLevel)
            _resumePhase = _phase;
        var entries = new List<LevelSelectController.Entry>();
        for (var i = 0; i < _deckIds.Count; i++)
        {
            var loaded = _app.LoadDeck.Execute(_deckIds[i]);
            if (loaded.Deck == null)
            {
                foreach (var problem in loaded.Problems)
                    GD.PushError($"LoadDeck [{_deckIds[i]}]: {problem}");
                continue;
            }
            entries.Add(new LevelSelectController.Entry(i, loaded.Deck.Level, loaded.Deck.Title.In(_preference.Learning)));
        }
        _phase = Phase.ChoosingLevel;
        _hud.Visible = false;
        _board.Visible = false;
        _endScreen.Visible = false;
        _levelSelect.Present(entries, canClose && _deck != null, _deck == null ? -1 : _deckIndex);
    }

    private void OnDeckChosen(int index)
    {
        ShowPlay();
        _levelSelect.Dismiss();
        StartDeck(index);
    }

    private void OnLevelMenuClosed()
    {
        if (_deck == null)
            return;
        _phase = _resumePhase;
        ShowPlay();
        _endScreen.Visible = _phase is Phase.Won or Phase.OutOfMoves;
        _levelSelect.Dismiss();
    }

    public void StartDeck(int index)
    {
        if (_deckIds.Count == 0 || _app == null)
            return;
        _deckIndex = Mathf.PosMod(index, _deckIds.Count);
        var loaded = _app.LoadDeck.Execute(_deckIds[_deckIndex]);
        foreach (var problem in loaded.Problems)
            GD.PushError($"LoadDeck [{_deckIds[_deckIndex]}]: {problem}");
        if (loaded.Deck == null)
        {
            _hud.ShowMessage(Tr("MSG_DECK_ERROR"));
            return;
        }
        _session += 1;
        _deck = loaded.Deck;
        _phase = Phase.Playing;
        _focusedCard = null;
        SetCombo(0);
        _endScreen.Dismiss();
        _hud.HideCardInfo();
        _hud.SetDeck(_deck.Title.In(_preference.Learning), _deck.Level);
        _hud.SetProgress(0, _deck.Categories.Count);
        _background.TransitionTo(BackgroundColor());
        _audio.PlaySlide();
        _board.StartGame(_deck, _preference.Learning);
        _inspectsLeft = InspectLimit;
        _hud.SetInspects(_inspectsLeft);
    }

    public void RestartDeck() => StartDeck(_deckIndex);

    public void NextDeck() => StartDeck(_deckIndex + 1);

    private void OnCardSelected(Card card)
    {
        _focusedCard = card;
        _hud.HideCardInfo();
        _audio.PlayTap();
    }

    private void OnInspectPressed() =>
        _hud.ShowMessage(Tr(_inspectsLeft > 0 ? "MSG_INSPECT_HINT" : "MSG_INSPECT_NONE"));

    private void OnInspectDropped(Vector2 global)
    {
        if (_phase != Phase.Playing)
            return;
        if (_inspectsLeft <= 0)
        {
            _hud.ShowMessage(Tr("MSG_INSPECT_NONE"));
            return;
        }
        var card = _board.CardAtGlobal(global);
        if (card == null)
            return;
        _inspectsLeft -= 1;
        _hud.SetInspects(_inspectsLeft);
        _focusedCard = card;
        ShowCardInfo(card);
    }

    private void OnCardPlaced(Card card, bool onFoundation)
    {
        SetCombo(_combo + 1);
        _audio.PlayComboNote(_combo);
    }

    private void OnInvalidMove(Card card, Board.MoveResult reason)
    {
        SetCombo(0);
        _audio.PlayError();
        switch (reason)
        {
            case Board.MoveResult.WrongCategory:
                var penalty = _board.MismatchPenalty;
                _hud.ShowMessage(penalty > 0
                    ? TextFormat.Apply(Tr("MSG_WRONG_CATEGORY_PENALTY"), penalty)
                    : Tr("MSG_WRONG_CATEGORY"));
                break;
            case Board.MoveResult.NeedsCategory:
                _hud.ShowMessage(Tr("MSG_NEEDS_CATEGORY"));
                break;
            default:
                _hud.ShowMessage(Tr("MSG_RULE"));
                break;
        }
    }

    private void OnStockDrawn()
    {
        SetCombo(0);
        _audio.PlaySlide();
    }

    private void OnCategoryCompleted(Category category, int completed, int total)
    {
        _hud.SetProgress(completed, total);
        _hud.ShowBanner(category.Title.In(_preference.Learning), category.Hint.In(_preference.Known));
        _audio.PlayCategoryComplete();
        _background.Pulse();
    }

    private void OnMovesChanged(int movesLeft)
    {
        _movesLeft = movesLeft;
        _hud.SetMoves(movesLeft);
    }

    private async void OnGameWon(int movesUsed)
    {
        _phase = Phase.Won;
        _background.TransitionTo(BackgroundColor());
        var session = _session;
        await ToSignal(GetTree().CreateTimer(EndScreenDelay), SceneTreeTimer.SignalName.Timeout);
        if (session != _session || _deck == null)
            return;
        _audio.PlayVictory();
        _endScreen.ShowVictory(
            _deck.Title.In(_preference.Learning),
            movesUsed,
            _movesLeft,
            _deckIds.Count > 1);
    }

    private async void OnOutOfMoves()
    {
        _phase = Phase.OutOfMoves;
        _background.TransitionTo(BackgroundColor());
        var session = _session;
        await ToSignal(GetTree().CreateTimer(EndScreenDelay * 0.5f), SceneTreeTimer.SignalName.Timeout);
        if (session != _session || _phase != Phase.OutOfMoves)
            return;
        _endScreen.ShowOutOfMoves(ExtraMoves);
    }

    private void OnExtraMovesRequested()
    {
        if (_phase != Phase.OutOfMoves)
            return;
        _phase = Phase.Playing;
        _endScreen.Dismiss();
        _background.TransitionTo(BackgroundColor());
        _board.AddMoves(ExtraMoves);
    }

    private void SetCombo(int value)
    {
        _combo = value;
        _hud.SetCombo(value);
    }

    private void ShowCardInfo(Card card)
    {
        var meaning = card.IsCategory ? _deck!.FindCategory(card.CategoryId)!.Hint : card.Word;
        _hud.ShowCardInfo(card.Word.In(_preference.Learning), meaning.In(_preference.Known));
    }

    private Color BackgroundColor() => _phase switch
    {
        Phase.Won => _palette.VictoryBackground(),
        Phase.OutOfMoves => _palette.OutOfMovesBackground(),
        _ => _palette.LevelBackground(_deck?.Level ?? ""),
    };
}
