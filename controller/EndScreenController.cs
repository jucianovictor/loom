using Godot;
using Loom.Presentation;

namespace Loom;

public partial class EndScreenController : Control
{
    public event Action? RestartRequested;
    public event Action? ExtraMovesRequested;
    public event Action? NextDeckRequested;

    private enum Mode { Hidden, Victory, OutOfMoves }

    private Mode _mode = Mode.Hidden;
    private bool _hasNextDeck;
    private Tween? _tween;
    private ColorRect _dim = null!;
    private PanelContainer _card = null!;
    private Label _title = null!;
    private Label _subtitle = null!;
    private Label _stats = null!;
    private Button _primary = null!;
    private Button _secondary = null!;

    public override void _Ready()
    {
        _dim = GetNode<ColorRect>("%Dim");
        _card = GetNode<PanelContainer>("%Card");
        _title = GetNode<Label>("%Title");
        _subtitle = GetNode<Label>("%Subtitle");
        _stats = GetNode<Label>("%Stats");
        _primary = GetNode<Button>("%PrimaryButton");
        _secondary = GetNode<Button>("%SecondaryButton");
        Visible = false;
        _primary.Pressed += OnPrimaryPressed;
        _secondary.Pressed += OnSecondaryPressed;
    }

    public void ApplyPalette(Palette palette)
    {
        _dim.Color = new Color(palette.Ink.Darkened(0.15f), _dim.Color.A);
        PaletteStyle.Box(_card, "panel", palette.Surface);
        PaletteStyle.Labels(_card, palette.Ink, _stats);
        PaletteStyle.Text(_stats, palette.Accent.Darkened(0.3f));
        PaletteStyle.PrimaryButton(_primary, palette);
        PaletteStyle.QuietButton(_secondary, palette.Ink, palette.Ink);
    }

    public void ShowVictory(string deckTitle, int movesUsed, int movesLeft, bool hasNextDeck)
    {
        _mode = Mode.Victory;
        _hasNextDeck = hasNextDeck;
        _title.Text = Tr("END_VICTORY_TITLE");
        _subtitle.Text = TextFormat.Apply(Tr("END_VICTORY_SUBTITLE"), deckTitle);
        _stats.Text = TextFormat.Apply(Tr("END_STATS"), movesUsed, movesLeft);
        _stats.Visible = true;
        _primary.Text = hasNextDeck ? Tr("END_NEXT_DECK") : Tr("END_PLAY_AGAIN");
        _secondary.Text = Tr("END_PLAY_AGAIN");
        _secondary.Visible = hasNextDeck;
        Present();
    }

    public void ShowOutOfMoves(int extraMoves)
    {
        _mode = Mode.OutOfMoves;
        _title.Text = Tr("END_OUT_TITLE");
        _subtitle.Text = Tr("END_OUT_SUBTITLE");
        _stats.Visible = false;
        _primary.Text = TextFormat.Apply(Tr("END_EXTRA_MOVES"), extraMoves);
        _secondary.Text = Tr("END_RESTART_DECK");
        _secondary.Visible = true;
        Present();
    }

    public void Dismiss()
    {
        _mode = Mode.Hidden;
        KillTween();
        Visible = false;
    }

    private void Present()
    {
        KillTween();
        Visible = true;
        _dim.Modulate = new Color(_dim.Modulate, 0f);
        _card.Modulate = new Color(_card.Modulate, 0f);
        _card.PivotOffset = _card.Size * 0.5f;
        _card.Scale = new Vector2(0.85f, 0.85f);
        _tween = CreateTween().SetParallel(true);
        _tween.TweenProperty(_dim, "modulate:a", 1f, 0.3);
        _tween.TweenProperty(_card, "modulate:a", 1f, 0.2);
        _tween.TweenProperty(_card, "scale", Vector2.One, 0.4)
            .SetTrans(Tween.TransitionType.Back)
            .SetEase(Tween.EaseType.Out);
    }

    private void OnPrimaryPressed()
    {
        switch (_mode)
        {
            case Mode.Victory:
                if (_hasNextDeck)
                    NextDeckRequested?.Invoke();
                else
                    RestartRequested?.Invoke();
                break;
            case Mode.OutOfMoves:
                ExtraMovesRequested?.Invoke();
                break;
        }
    }

    private void OnSecondaryPressed()
    {
        if (_mode != Mode.Hidden)
            RestartRequested?.Invoke();
    }

    private void KillTween()
    {
        if (_tween != null && _tween.IsValid())
            _tween.Kill();
    }
}
