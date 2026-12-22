using Godot;
using Loom.Presentation;

namespace Loom;

public partial class HudController : Control
{
    public event Action? UndoPressed;
    public event Action? InspectPressed;
    public event Action? LevelsPressed;
    public event Action<Vector2>? InspectDropped;

    [Export] public float InfoDuration { get; set; } = 4.5f;
    [Export] public float BannerDuration { get; set; } = 2.2f;
    [Export] public float MessageDuration { get; set; } = 1.8f;
    [Export] public int LowMovesThreshold { get; set; } = 5;
    [Export] public Color AlertColor { get; set; } = new(0.86f, 0.36f, 0.46f);

    private Color _movesColor = Colors.White;
    private bool _movesLow;
    private Tween? _infoTween;
    private Tween? _bannerTween;
    private Tween? _messageTween;
    private Tween? _movesTween;

    private Label _levelLabel = null!;
    private Label _titleLabel = null!;
    private Label _progressLabel = null!;
    private Label _movesValue = null!;
    private Label _movesCaption = null!;
    private Polygon2D _ribbon = null!;
    private Polygon2D _ribbonEdge = null!;
    private Panel _infoMark = null!;
    private Label _infoMarkLabel = null!;
    private ColorRect _infoFrame = null!;
    private ColorRect _messageFrame = null!;
    private ColorRect _bannerFrame = null!;
    private ShaderMaterial _infoMaterial = null!;
    private ShaderMaterial _messageMaterial = null!;
    private ShaderMaterial _bannerMaterial = null!;
    private const float InspectDragThreshold = 28f;

    private Button _inspectButton = null!;
    private Panel _inspectBadge = null!;
    private Label _inspectCount = null!;
    private Panel _inspectGhost = null!;
    private int _inspectsLeft;
    private bool _inspectHeld;
    private bool _inspectDragging;
    private Vector2 _inspectOrigin;
    private Button _undoButton = null!;
    private Button _levelsButton = null!;
    private Panel _undoBadge = null!;
    private Label _undoCount = null!;
    private int _undosLeft;
    private PanelContainer _banner = null!;
    private Label _bannerTitle = null!;
    private Label _bannerHint = null!;
    private PanelContainer _message = null!;
    private Label _messageLabel = null!;
    private PanelContainer _info = null!;
    private Label _infoWord = null!;
    private Label _infoTranslation = null!;

    public override void _Ready()
    {
        _levelLabel = GetNode<Label>("%LevelLabel");
        _titleLabel = GetNode<Label>("%TitleLabel");
        _progressLabel = GetNode<Label>("%ProgressLabel");
        _movesValue = GetNode<Label>("%MovesValue");
        _movesCaption = GetNode<Label>("%MovesCaption");
        _ribbon = GetNode<Polygon2D>("%Ribbon");
        _ribbonEdge = GetNode<Polygon2D>("%RibbonEdge");
        _infoMark = GetNode<Panel>("%InfoMark");
        _infoMarkLabel = GetNode<Label>("Info/Row/InfoMark/InfoMarkLabel");
        _inspectButton = GetNode<Button>("%InspectButton");
        _inspectBadge = GetNode<Panel>("%InspectBadge");
        _inspectCount = GetNode<Label>("%InspectCount");
        _inspectGhost = GetNode<Panel>("%InspectGhost");
        _inspectGhost.Visible = false;
        _undoButton = GetNode<Button>("%UndoButton");
        _undoBadge = GetNode<Panel>("%UndoBadge");
        _undoCount = GetNode<Label>("%UndoCount");
        _banner = GetNode<PanelContainer>("%Banner");
        _bannerTitle = GetNode<Label>("%BannerTitle");
        _bannerHint = GetNode<Label>("%BannerHint");
        _message = GetNode<PanelContainer>("%Message");
        _messageLabel = GetNode<Label>("%MessageLabel");
        _info = GetNode<PanelContainer>("%Info");
        _infoWord = GetNode<Label>("%InfoWord");
        _infoTranslation = GetNode<Label>("%InfoTranslation");
        _infoFrame = GetNode<ColorRect>("%InfoFrame");
        _messageFrame = GetNode<ColorRect>("%MessageFrame");
        _bannerFrame = GetNode<ColorRect>("%BannerFrame");
        _infoMaterial = OwnMaterial(_infoFrame);
        _messageMaterial = OwnMaterial(_messageFrame);
        _bannerMaterial = OwnMaterial(_bannerFrame);
        _info.Resized += SyncFrames;
        _message.Resized += SyncFrames;
        _banner.Resized += SyncFrames;

        _undoButton.Pressed += () =>
        {
            if (_undosLeft > 0)
                UndoPressed?.Invoke();
        };
        BuildLevelsButton();
        _inspectButton.ButtonDown += OnInspectDown;
        SetProcess(false);
        foreach (CanvasItem panel in new CanvasItem[] { _banner, _message })
        {
            panel.Visible = false;
            panel.Modulate = new Color(panel.Modulate, 0f);
        }
    }

    private void BuildLevelsButton()
    {
        _levelsButton = new Button
        {
            Text = "HUD_LEVELS",
            FocusMode = FocusModeEnum.None,
        };
        _levelsButton.SetAnchorsPreset(LayoutPreset.TopRight);
        _levelsButton.OffsetLeft = -250f;
        _levelsButton.OffsetTop = 28f;
        _levelsButton.OffsetRight = -28f;
        _levelsButton.OffsetBottom = 100f;
        _levelsButton.AddThemeFontOverride("font", _undoButton.GetThemeFont("font"));
        _levelsButton.AddThemeFontSizeOverride("font_size", 28);
        foreach (var name in new StringName[] { "normal", "hover", "pressed", "disabled" })
        {
            var style = new StyleBoxFlat
            {
                BgColor = new Color(1f, 1f, 1f, 0.9f),
                ContentMarginLeft = 18,
                ContentMarginRight = 18,
            };
            style.SetCornerRadiusAll(28);
            _levelsButton.AddThemeStyleboxOverride(name, style);
        }
        _levelsButton.Pressed += () => LevelsPressed?.Invoke();
        _levelsButton.Visible = false;
        AddChild(_levelsButton);
    }

    public void SetLevelsAvailable(bool on) => _levelsButton.Visible = on;

    public void ApplyPalette(Palette palette)
    {
        _ribbon.Color = palette.Surface.Lerp(Colors.White, 0.6f);
        _ribbonEdge.Color = palette.Surface.Lerp(Colors.White, 0.9f);
        _movesColor = palette.Ink;
        TintMoves();
        PaletteStyle.Text(_movesCaption, palette.Ink);
        PaletteStyle.Labels(this, palette.Ink, _movesValue, _movesCaption, _messageLabel, _infoWord, _infoTranslation, _infoMarkLabel, _levelLabel, _titleLabel, _progressLabel);
        var onSky = palette.Surface.Lightened(0.35f);
        PaletteStyle.Text(_levelLabel, onSky);
        PaletteStyle.Text(_titleLabel, onSky);
        PaletteStyle.Text(_progressLabel, onSky);
        PaletteStyle.Text(_infoWord, onSky);
        PaletteStyle.Text(_infoTranslation, palette.Highlight);
        var gold = new Color(0.98f, 0.8f, 0.42f);
        var goldDeep = new Color(0.9f, 0.64f, 0.24f);
        var night = palette.Ink.Darkened(0.12f);
        PaintFrame(_messageMaterial, night, gold, goldDeep);
        PaletteStyle.Text(_messageLabel, palette.Surface.Lerp(Colors.White, 0.7f));
        PaintFrame(_bannerMaterial, palette.Surface.Lerp(Colors.White, 0.7f), gold, goldDeep);
        PaintFrame(_infoMaterial, night, gold, goldDeep);
        SyncFrames();
        PaletteStyle.Box(_infoMark, "panel", gold);
        ((StyleBoxFlat)_infoMark.GetThemeStylebox("panel")).BorderColor = goldDeep;
        PaletteStyle.Text(_infoMarkLabel, night);
        PaletteStyle.QuietButton(_levelsButton, palette.Surface.Lerp(Colors.White, 0.72f), palette.Ink);
        foreach (var button in new[] { _inspectButton, _undoButton })
        {
            PaletteStyle.QuietButton(button, palette.Surface.Lerp(Colors.White, 0.6f), palette.Ink);
            foreach (var state in new StringName[] { "normal", "hover", "pressed" })
                ((StyleBoxFlat)button.GetThemeStylebox(state)).BorderColor = palette.Ink.Lerp(palette.Surface, 0.7f);
        }
    }

    public void SetDeck(string title, string level)
    {
        _titleLabel.Text = title;
        _levelLabel.Text = TextFormat.Apply(Tr("HUD_LEVEL"), level);
        HideInfo();
    }

    public void SetUndos(int left)
    {
        _undosLeft = left;
        PaintUses(_undoButton, _undoBadge, _undoCount, left);
    }

    public void SetInspects(int left)
    {
        _inspectsLeft = left;
        PaintUses(_inspectButton, _inspectBadge, _inspectCount, left);
    }

    public override void _Process(double delta)
    {
        if (!_inspectHeld)
            return;
        var mouse = GetGlobalMousePosition();
        if (!_inspectDragging && mouse.DistanceTo(_inspectOrigin) > InspectDragThreshold)
        {
            _inspectDragging = true;
            _inspectGhost.Visible = true;
        }
        if (_inspectDragging)
            _inspectGhost.GlobalPosition = mouse - _inspectGhost.Size * 0.5f;
        if (!Input.IsMouseButtonPressed(MouseButton.Left))
            FinishInspect(mouse);
    }

    private void OnInspectDown()
    {
        if (_inspectsLeft <= 0)
        {
            InspectPressed?.Invoke();
            return;
        }
        _inspectHeld = true;
        _inspectDragging = false;
        _inspectOrigin = GetGlobalMousePosition();
        SetProcess(true);
    }

    private void FinishInspect(Vector2 mouse)
    {
        _inspectHeld = false;
        SetProcess(false);
        _inspectGhost.Visible = false;
        if (_inspectDragging)
            InspectDropped?.Invoke(mouse);
        else
            InspectPressed?.Invoke();
    }

    private static void PaintUses(Button button, Panel badge, Label count, int left)
    {
        count.Text = left.ToString();
        button.Modulate = left > 0 ? Colors.White : new Color(1f, 1f, 1f, 0.45f);
        ((StyleBoxFlat)badge.GetThemeStylebox("panel")).BgColor = left > 0 ? new Color(0.93f, 0.3f, 0.4f) : new Color(0.55f, 0.5f, 0.62f);
    }

    public void SetProgress(int completed, int total) =>
        _progressLabel.Text = TextFormat.Apply(Tr("HUD_GROUPS"), completed, total);

    public void SetMoves(int movesLeft)
    {
        _movesValue.Text = movesLeft.ToString();
        _movesLow = movesLeft <= LowMovesThreshold;
        TintMoves();
        if (_movesTween != null && _movesTween.IsValid())
            _movesTween.Kill();
        _movesValue.PivotOffset = _movesValue.Size * 0.5f;
        _movesValue.Scale = new Vector2(1.18f, 1.18f);
        _movesTween = CreateTween();
        _movesTween.TweenProperty(_movesValue, "scale", Vector2.One, 0.25)
            .SetTrans(Tween.TransitionType.Back)
            .SetEase(Tween.EaseType.Out);
    }

    public void SetCombo(int combo) =>
        _movesCaption.Text = combo >= 2 ? TextFormat.Apply(Tr("HUD_COMBO"), combo) : Tr("HUD_MOVES");

    public void ShowCardInfo(string word, string translation)
    {
        _infoWord.AddThemeFontSizeOverride("font_size", 42);
        _infoWord.Text = word;
        _infoTranslation.Visible = true;
        _infoTranslation.Text = translation;
        if (_infoTween != null && _infoTween.IsValid())
            _infoTween.Kill();
        _info.Visible = true;
        _info.Modulate = Colors.White;
        _infoTween = CreateTween();
        _infoTween.TweenInterval(InfoDuration);
        _infoTween.TweenCallback(Callable.From(HideInfo));
    }

    public void HideCardInfo() => HideInfo();

    private void HideInfo()
    {
        if (_infoTween != null && _infoTween.IsValid())
            _infoTween.Kill();
        _info.Visible = false;
        SyncFrames();
    }

    public void ShowBanner(string title, string hint)
    {
        _bannerTitle.Text = title;
        _bannerHint.Text = hint;
        _bannerTween = ShowTransient(_banner, BannerDuration, _bannerTween);
        _banner.PivotOffset = _banner.Size * 0.5f;
        _banner.Scale = new Vector2(0.9f, 0.9f);
        SyncFrames();
        var pop = CreateTween();
        pop.TweenProperty(_banner, "scale", Vector2.One, 0.3)
            .SetTrans(Tween.TransitionType.Back)
            .SetEase(Tween.EaseType.Out);
        pop.Parallel().TweenProperty(_bannerFrame, "scale", Vector2.One, 0.3)
            .SetTrans(Tween.TransitionType.Back)
            .SetEase(Tween.EaseType.Out);
    }

    public void ShowMessage(string text)
    {
        _messageLabel.Text = text;
        _messageTween = ShowTransient(_message, MessageDuration, _messageTween);
    }

    private void TintMoves() =>
        _movesValue.AddThemeColorOverride("font_color", _movesLow ? AlertColor : _movesColor);

    private Tween ShowTransient(CanvasItem panel, float hold, Tween? running)
    {
        if (running != null && running.IsValid())
            running.Kill();
        var frame = FrameOf(panel);
        panel.Visible = true;
        frame.Visible = true;
        var tween = CreateTween();
        tween.TweenProperty(panel, "modulate:a", 1f, 0.18);
        tween.Parallel().TweenProperty(frame, "modulate:a", 1f, 0.18);
        tween.TweenInterval(hold);
        tween.TweenProperty(panel, "modulate:a", 0f, 0.35);
        tween.Parallel().TweenProperty(frame, "modulate:a", 0f, 0.35);
        tween.TweenCallback(Callable.From(() =>
        {
            panel.Hide();
            frame.Hide();
        }));
        SyncFrames();
        return tween;
    }

    private void SyncFrames()
    {
        FitFrame(_infoFrame, _info);
        FitFrame(_messageFrame, _message);
        FitFrame(_bannerFrame, _banner);
    }

    private static void FitFrame(ColorRect frame, Control panel)
    {
        frame.Visible = panel.Visible;
        frame.SetAnchorsPreset(Control.LayoutPreset.TopLeft);
        frame.Position = panel.Position;
        frame.Size = panel.Size;
        frame.PivotOffset = panel.PivotOffset;
        frame.Scale = panel.Scale;
        frame.Modulate = new Color(frame.Modulate, panel.Modulate.A);
        if (frame.Material is ShaderMaterial material)
            material.SetShaderParameter("rect_size", panel.Size);
    }

    private ColorRect FrameOf(CanvasItem panel) =>
        panel == _banner ? _bannerFrame : _messageFrame;

    private static void PaintFrame(ShaderMaterial material, Color fill, Color border, Color ledge)
    {
        material.SetShaderParameter("fill_color", fill);
        material.SetShaderParameter("highlight_color", fill.Lightened(0.1f));
        material.SetShaderParameter("border_color", border);
        material.SetShaderParameter("ledge_color", ledge);
    }

    private static ShaderMaterial OwnMaterial(ColorRect rect)
    {
        var material = (ShaderMaterial)rect.Material.Duplicate();
        rect.Material = material;
        return material;
    }
}
