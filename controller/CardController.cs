using Godot;
using Loom.Domain;
using Loom.Presentation;

namespace Loom;

public partial class CardController : Node2D
{
    public enum Motion { Idle, Pressed, Dragging, Following, Settling, Vanishing }
    public enum SettleStyle { Glide, Snap, BounceBack }

    public static readonly Vector2 Size = new(190f, 244f);
    private const int LiftZ = 100;
    private const int WordFontSize = 36;
    private const int WordFontSizeMin = 16;
    private const float WordMaxWidth = 164f;
    private const int CategoryBorder = 5;
    private const int FaceBorder = 3;
    private const int BackBorder = 12;
    private const float CornerRadius = 32f;
    private const int LedgeDepth = 4;
    private static readonly Color Gold = new(0.98f, 0.8f, 0.42f);
    private static readonly Color GoldDeep = new(0.9f, 0.64f, 0.24f);
    private static readonly Vector2 ShadowRestOffset = new(0f, 8f);
    private static readonly Vector2 ShadowLiftOffset = new(0f, 34f);
    private const float MaxSpringStep = 1f / 30f;

    public event Action<CardController>? Picked;
    public event Action<CardController>? LongPressed;
    public event Action<CardController>? DragStarted;
    public event Action<CardController, bool>? Released;

    [Export] public float DragThreshold { get; set; } = 16f;
    [Export] public float LongPressTime { get; set; } = 0.45f;
    [Export] public float SpringStiffness { get; set; } = 900f;
    [Export] public float SpringDamping { get; set; } = 38f;
    [Export] public float FollowerStiffness { get; set; } = 520f;
    [Export] public float FollowerDamping { get; set; } = 30f;
    [Export] public float TiltPerSpeed { get; set; } = 0.00035f;
    [Export] public float MaxTilt { get; set; } = 0.28f;
    [Export] public float TiltResponse { get; set; } = 12f;
    [Export] public float LiftScale { get; set; } = 1.08f;

    public Card Data { get; private set; } = null!;
    public bool FaceUp { get; private set; }
    public Motion State { get; private set; } = Motion.Idle;

    private Vector2 _restPosition = Vector2.Inf;
    private int _restZ;
    private float _restRotation;
    private Vector2 _pointer;
    private Vector2 _pressOrigin;
    private Vector2 _grabOffset;
    private float _pressTime;
    private bool _longPressFired;
    private bool _canDrag;
    private bool _dragDenied;
    private Vector2 _velocity;
    private CardController? _leader;
    private Vector2 _followOffset;
    private Vector2 _shadowOrigin;
    private bool _shadowEnabled = true;
    private StyleBoxFlat _pictureStyle = null!;
    private StyleBoxFlat _headerStyle = null!;
    private ShaderMaterial _faceFrame = null!;
    private ShaderMaterial _backFrame = null!;
    private ShaderMaterial _tabFrame = null!;
    private Color _paper = Colors.White;
    private Tween? _motionTween;
    private Tween? _liftTween;
    private Tween? _flipTween;
    private Tween? _glowTween;
    private Tween? _shadowTween;
    private Tween? _paperTween;
    private Tween? _fxTween;

    private ColorRect _shadow = null!;
    private ColorRect _glow = null!;
    private Node2D _visual = null!;
    private Panel _face = null!;
    private Panel _back = null!;
    private Label _word = null!;
    private Label _sideWord = null!;
    private ColorRect _divider = null!;
    private Polygon2D _crown = null!;
    private Label _progress = null!;
    private Panel _picture = null!;
    private Panel _header = null!;
    private Label _kind = null!;
    private bool _hasTab;
    private bool _badgeShown;
    private bool _showPicture;
    private bool _wasteBack;
    private Panel _tab = null!;
    private Label _tabLabel = null!;
    private Polygon2D _bodyCrown = null!;
    private TextureRect _art = null!;
    private Polygon2D _sun = null!;
    private Polygon2D _hill = null!;
    private TextureRect _crownArt = null!;
    private TextureRect _bodyCrownArt = null!;

    public override void _Ready()
    {
        _shadow = GetNode<ColorRect>("Shadow");
        _glow = GetNode<ColorRect>("Glow");
        _visual = GetNode<Node2D>("Visual");
        _face = GetNode<Panel>("Visual/Face");
        _back = GetNode<Panel>("Visual/Back");
        _word = GetNode<Label>("Visual/Face/Word");
        _sideWord = GetNode<Label>("Visual/Face/SideWord");
        _divider = GetNode<ColorRect>("Visual/Face/Divider");
        _crown = GetNode<Polygon2D>("Visual/Face/Crown");
        _progress = GetNode<Label>("Visual/Face/Progress");
        _picture = GetNode<Panel>("Visual/Face/Picture");
        _header = GetNode<Panel>("Visual/Face/Header");
        _kind = GetNode<Label>("Visual/Face/Kind");
        _kind.Text = Tr("LABEL_CATEGORY").ToUpperInvariant();
        _tab = GetNode<Panel>("Visual/Tab");
        _tabLabel = GetNode<Label>("Visual/Tab/TabLabel");
        _bodyCrown = GetNode<Polygon2D>("Visual/Face/BodyCrown");
        _art = GetNode<TextureRect>("Visual/Face/Picture/Art");
        _sun = GetNode<Polygon2D>("Visual/Face/Picture/Sun");
        _hill = GetNode<Polygon2D>("Visual/Face/Picture/Hill");
        _crownArt = GetNode<TextureRect>("Visual/Face/CrownArt");
        _bodyCrownArt = GetNode<TextureRect>("Visual/Face/BodyCrownArt");
        _shadowOrigin = _shadow.Position - ShadowRestOffset;
        _glow.Modulate = new Color(_glow.Modulate, 0f);
        _pictureStyle = OwnStyle(_picture);
        _headerStyle = OwnStyle(_header);
        _faceFrame = OwnMaterial(GetNode<ColorRect>("Visual/Face/Pixel"));
        _backFrame = OwnMaterial(GetNode<ColorRect>("Visual/Back/Pixel"));
        _tabFrame = OwnMaterial(GetNode<ColorRect>("Visual/Tab/Pixel"));
        LoadCrown();
        SetProcess(false);
        ApplyFace();
    }

    public void Setup(Card card, string text, string categoryTitle)
    {
        Data = card;
        _restRotation = 0f;
        Rotation = 0f;
        _word.Text = text;
        _sideWord.Text = text;
        _tabLabel.Text = categoryTitle;
        _showPicture = card.IsWord && card.ShowsImage;
        _bodyCrown.Visible = false;
        _bodyCrownArt.Visible = false;
        _badgeShown = false;
        _wasteBack = false;
        _kind.Visible = false;
        _hasTab = false;
        _word.Visible = card.IsCategory || card.ShowsWord || card.ShowsImage;
        _sideWord.Visible = false;
        _divider.Visible = false;
        _picture.Visible = _showPicture;
        ShowArt(card.Id);
        ApplyFrame();
        ApplyBadge();
        ApplyFace();
    }

    public bool ContainsPoint(Vector2 point)
    {
        if (new Rect2(Position - Size * 0.5f, Size).HasPoint(point))
            return true;
        if (!_tab.Visible)
            return false;
        var tabOrigin = Position + new Vector2(_tab.OffsetLeft, _tab.OffsetTop);
        var tabSize = new Vector2(_tab.OffsetRight - _tab.OffsetLeft, _tab.OffsetBottom - _tab.OffsetTop);
        return new Rect2(tabOrigin, tabSize).HasPoint(point);
    }

    public bool IsRestingAt(Vector2 target, int z)
    {
        var settled = State is Motion.Idle or Motion.Settling;
        return settled && _restZ == z && _restPosition.IsEqualApprox(target);
    }

    public void SetFaceUp(bool value, bool animate = false, float delay = 0f)
    {
        if (FaceUp == value)
            return;
        FaceUp = value;
        Kill(_flipTween);
        if (!animate)
        {
            _visual.Scale = Vector2.One;
            ApplyFace();
            return;
        }
        _flipTween = CreateTween();
        if (delay > 0f)
            _flipTween.TweenInterval(delay);
        _flipTween.TweenProperty(_visual, "scale:x", 0f, 0.11)
            .SetTrans(Tween.TransitionType.Sine).SetEase(Tween.EaseType.In);
        _flipTween.TweenCallback(Callable.From(ApplyFace));
        _flipTween.TweenProperty(_visual, "scale:x", 1f, 0.18)
            .SetTrans(Tween.TransitionType.Back).SetEase(Tween.EaseType.Out);
    }

    /// <summary>Mostra o texto na vertical na borda direita quando a carta está atrás no monte de descarte.</summary>
    public void SetWasteBack(bool value)
    {
        if (_wasteBack == value)
            return;
        _wasteBack = value;
        ApplyCardLayout();
    }

    /// <summary>O contador (0/x) e a coroinha só aparecem quando a categoria está numa base.</summary>
    public void SetBadgeVisible(bool value)
    {
        if (_badgeShown == value)
            return;
        _badgeShown = value;
        ApplyBadge();
        ApplyFace();
    }

    private void ApplyBadge()
    {
        var show = Data != null && _badgeShown;
        var showCrown = show && Data!.IsCategory;
        var crownReady = _crownArt.Texture != null;
        _kind.Visible = false;
        _header.Visible = false;
        _progress.Visible = show;
        _crownArt.Visible = showCrown && crownReady;
        _crown.Visible = showCrown && !crownReady;
        ApplyCardLayout();
        if (!show)
            return;
        _crownArt.OffsetLeft = 20f;
        _crownArt.OffsetTop = 18f;
        _crownArt.OffsetRight = 62f;
        _crownArt.OffsetBottom = 50f;
        _crown.Position = new Vector2(24f, 24f);
        _progress.OffsetLeft = 92f;
        _progress.OffsetTop = 16f;
        _progress.OffsetRight = 170f;
        _progress.OffsetBottom = 52f;
        _progress.HorizontalAlignment = HorizontalAlignment.Right;
        _progress.AddThemeFontSizeOverride("font_size", 24);
    }

    public void SetProgress(int current, int total) => _progress.Text = $"{current}/{total}";

    public void ApplyPalette(Palette palette, Color paper)
    {
        Kill(_paperTween);
        _paper = paper;
        var category = Data != null && Data.IsCategory;
        _faceFrame.SetShaderParameter("fill_color", paper);
        _faceFrame.SetShaderParameter("highlight_color", paper.Lightened(0.3f));
        var categoryBorder = new Color("#5d4d71");
        _faceFrame.SetShaderParameter("border_color", category ? categoryBorder : palette.Ink.Lerp(paper, 0.78f));
        _faceFrame.SetShaderParameter("ledge_color", category ? categoryBorder.Darkened(0.18f) : palette.Ink.Lerp(paper, 0.58f));
        _headerStyle.BgColor = palette.Surface.Lerp(Colors.White, 0.6f);
        _headerStyle.BorderColor = palette.Ink.Lerp(palette.Surface, 0.68f);
        var tabFill = palette.Accent.Lerp(palette.Ink, 0.45f);
        _tabFrame.SetShaderParameter("fill_color", tabFill);
        _tabFrame.SetShaderParameter("highlight_color", tabFill.Lightened(0.18f));
        _tabFrame.SetShaderParameter("border_color", tabFill.Darkened(0.2f));
        _tabFrame.SetShaderParameter("ledge_color", tabFill.Darkened(0.2f));
        _tabLabel.AddThemeColorOverride("font_color", palette.Surface.Lerp(Colors.White, 0.75f));
        _kind.AddThemeColorOverride("font_color", new Color(palette.Ink, 0.62f));
        if (_crownArt.Material is ShaderMaterial crownTint)
            crownTint.SetShaderParameter("tint", new Color(0.99f, 0.76f, 0.22f));
        _crown.Color = new Color(0.99f, 0.76f, 0.22f);
        _bodyCrown.Color = Gold;
        var backEdge = palette.Surface.Lerp(Colors.White, 0.55f);
        _backFrame.SetShaderParameter("fill_color", backEdge);
        _backFrame.SetShaderParameter("border_color", backEdge);
        _backFrame.SetShaderParameter("ledge_color", backEdge);
        _pictureStyle.BgColor = new Color(palette.Card, 0f);
        ApplyFrame();
        _word.AddThemeColorOverride("font_color", palette.Ink);
        _sideWord.AddThemeColorOverride("font_color", palette.Ink);
        _progress.AddThemeColorOverride("font_color", new Color("#4d375c"));
        _divider.Color = new Color(palette.Ink, _divider.Color.A);
        _shadow.Color = new Color(palette.Ink, _shadow.Color.A);
    }

    public void SetPaper(Color paper)
    {
        Kill(_paperTween);
        _paperTween = CreateTween();
        var from = _paper;
        _paper = paper;
        _paperTween.TweenMethod(Callable.From<Color>(SetFill), from, paper, 0.3);
    }

    public void SetHighlight(bool active)
    {
        Kill(_glowTween);
        _glowTween = CreateTween();
        _glowTween.TweenProperty(_glow, "modulate:a", active ? 1f : 0f, 0.14);
    }

    public void SetShadowEnabled(bool enabled)
    {
        if (_shadowEnabled == enabled)
            return;
        _shadowEnabled = enabled;
        Kill(_shadowTween);
        _shadowTween = CreateTween();
        _shadowTween.TweenProperty(_shadow, "modulate:a", enabled ? 1f : 0f, 0.16);
    }

    public void RaiseForFlight(int order = 0) => ZIndex = LiftZ + order;

    public void Press(Vector2 pointer, bool canDrag)
    {
        State = Motion.Pressed;
        _pointer = pointer;
        _pressOrigin = pointer;
        _pressTime = 0f;
        _longPressFired = false;
        _canDrag = canDrag;
        _dragDenied = false;
        TweenLift(0.96f, ShadowRestOffset, 0.08f);
        SetProcess(true);
        Picked?.Invoke(this);
    }

    public void PointerMoved(Vector2 pointer)
    {
        _pointer = pointer;
        if (State != Motion.Pressed || _dragDenied)
            return;
        if (pointer.DistanceTo(_pressOrigin) < DragThreshold)
            return;
        if (_canDrag)
            BeginDrag();
        else
        {
            _dragDenied = true;
            Shake();
        }
    }

    public void Release()
    {
        switch (State)
        {
            case Motion.Pressed:
                State = Motion.Idle;
                SetProcess(false);
                TweenLift(1f, ShadowRestOffset, 0.2f);
                Released?.Invoke(this, false);
                break;
            case Motion.Dragging:
                Released?.Invoke(this, true);
                if (State == Motion.Dragging)
                    Settle(_restPosition, _restZ, SettleStyle.Glide);
                break;
        }
    }

    public void Follow(CardController leader, Vector2 offset, int order)
    {
        Kill(_motionTween);
        _leader = leader;
        _followOffset = offset;
        _velocity = Vector2.Zero;
        State = Motion.Following;
        RaiseForFlight(order);
        TweenLift(LiftScale, ShadowLiftOffset, 0.14f);
        SetProcess(true);
    }

    public void Settle(Vector2 target, int z, SettleStyle style, float delay = 0f)
    {
        _restPosition = target;
        _restZ = z;
        _leader = null;
        Kill(_motionTween);
        State = Motion.Settling;
        SetProcess(false);
        if (ZIndex < LiftZ)
            ZIndex = z;

        var moveTime = 0.28f;
        var transition = Tween.TransitionType.Cubic;
        switch (style)
        {
            case SettleStyle.Snap:
                moveTime = 0.24f;
                transition = Tween.TransitionType.Back;
                break;
            case SettleStyle.BounceBack:
                moveTime = 0.6f;
                transition = Tween.TransitionType.Elastic;
                break;
        }

        _motionTween = CreateTween().SetParallel(true);
        _motionTween.TweenProperty(this, "position", target, moveTime)
            .SetTrans(transition).SetEase(Tween.EaseType.Out).SetDelay(delay);
        _motionTween.TweenProperty(this, "rotation", _restRotation, moveTime)
            .SetTrans(transition).SetEase(Tween.EaseType.Out).SetDelay(delay);
        _motionTween.Chain().TweenCallback(Callable.From(OnSettled));
        TweenLift(1f, ShadowRestOffset, 0.3f, delay);
    }

    public void Vanish(Vector2 gatherAt, float delay)
    {
        State = Motion.Vanishing;
        SetProcess(false);
        Kill(_fxTween);
        _fxTween = CreateTween();
        _fxTween.TweenInterval(delay);
        _fxTween.TweenCallback(Callable.From(StartVanish));
        _fxTween.TweenProperty(this, "position", gatherAt, 0.22)
            .SetTrans(Tween.TransitionType.Cubic).SetEase(Tween.EaseType.Out);
        _fxTween.Parallel().TweenProperty(this, "rotation", 0f, 0.22);
        _fxTween.TweenProperty(this, "scale", new Vector2(1.14f, 1.14f), 0.2)
            .SetTrans(Tween.TransitionType.Back).SetEase(Tween.EaseType.Out);
        _fxTween.TweenInterval(0.35);
        _fxTween.TweenProperty(this, "scale", Vector2.Zero, 0.3)
            .SetTrans(Tween.TransitionType.Back).SetEase(Tween.EaseType.In);
        _fxTween.Parallel().TweenProperty(this, "rotation", 0.35f, 0.3);
        _fxTween.Parallel().TweenProperty(this, "modulate:a", 0f, 0.3);
        _fxTween.TweenCallback(Callable.From(QueueFree));
    }

    public override void _Process(double delta)
    {
        var step = (float)delta;
        switch (State)
        {
            case Motion.Pressed:
                _pressTime += step;
                if (!_longPressFired && _pressTime >= LongPressTime)
                {
                    _longPressFired = true;
                    Pulse();
                    LongPressed?.Invoke(this);
                }
                break;
            case Motion.Dragging:
                SpringToward(_pointer + _grabOffset, SpringStiffness, SpringDamping, step);
                break;
            case Motion.Following:
                if (IsInstanceValid(_leader))
                {
                    var target = _leader!.Position + _followOffset.Rotated(_leader.Rotation);
                    SpringToward(target, FollowerStiffness, FollowerDamping, step);
                }
                break;
        }
    }

    private void BeginDrag()
    {
        Kill(_motionTween);
        State = Motion.Dragging;
        _grabOffset = Position - _pressOrigin;
        _velocity = Vector2.Zero;
        RaiseForFlight();
        SetShadowEnabled(true);
        TweenLift(LiftScale, ShadowLiftOffset, 0.14f);
        DragStarted?.Invoke(this);
    }

    private void SpringToward(Vector2 target, float stiffness, float damping, float delta)
    {
        var step = Mathf.Min(delta, MaxSpringStep);
        _velocity += (target - Position) * stiffness * step;
        _velocity *= Mathf.Exp(-damping * step);
        Position += _velocity * step;
        var tilt = Mathf.Clamp(_velocity.X * TiltPerSpeed, -MaxTilt, MaxTilt);
        Rotation = Mathf.LerpAngle(Rotation, tilt, 1f - Mathf.Exp(-TiltResponse * step));
    }

    private void OnSettled()
    {
        if (State == Motion.Settling)
            State = Motion.Idle;
        if (State is Motion.Idle or Motion.Pressed)
            ZIndex = _restZ;
    }

    private void StartVanish()
    {
        RaiseForFlight(50);
        SetHighlight(true);
    }

    private void TweenLift(float targetScale, Vector2 shadowOffset, float duration, float delay = 0f)
    {
        Kill(_liftTween);
        _liftTween = CreateTween().SetParallel(true);
        _liftTween.TweenProperty(this, "scale", new Vector2(targetScale, targetScale), duration)
            .SetTrans(Tween.TransitionType.Back).SetEase(Tween.EaseType.Out).SetDelay(delay);
        _liftTween.TweenProperty(_shadow, "position", _shadowOrigin + shadowOffset, duration)
            .SetTrans(Tween.TransitionType.Cubic).SetEase(Tween.EaseType.Out).SetDelay(delay);
    }

    private void Pulse()
    {
        Kill(_fxTween);
        _fxTween = CreateTween();
        _fxTween.TweenProperty(_visual, "scale", new Vector2(1.06f, 1.06f), 0.1);
        _fxTween.TweenProperty(_visual, "scale", Vector2.One, 0.25)
            .SetTrans(Tween.TransitionType.Back).SetEase(Tween.EaseType.Out);
    }

    private void Shake()
    {
        Kill(_fxTween);
        _fxTween = CreateTween();
        _fxTween.TweenProperty(this, "rotation", _restRotation + 0.07f, 0.05);
        _fxTween.TweenProperty(this, "rotation", _restRotation - 0.06f, 0.08);
        _fxTween.TweenProperty(this, "rotation", _restRotation, 0.3)
            .SetTrans(Tween.TransitionType.Elastic).SetEase(Tween.EaseType.Out);
    }

    private void ApplyFace()
    {
        _face.Visible = FaceUp;
        _back.Visible = !FaceUp;
        _tab.Visible = Data != null && Data.IsWord && _badgeShown && FaceUp;
    }

    private static StyleBoxFlat OwnStyle(Panel panel)
    {
        var style = (StyleBoxFlat)panel.GetThemeStylebox("panel").Duplicate();
        panel.AddThemeStyleboxOverride("panel", style);
        return style;
    }

    private void ShowArt(string cardId)
    {
        var path = $"res://art/cards/{cardId.Replace('.', '_')}.png";
        var texture = ResourceLoader.Exists(path) ? GD.Load<Texture2D>(path) : null;
        _art.Texture = texture;
        _art.Visible = texture != null;
        _sun.Visible = texture == null;
        _hill.Visible = texture == null;
    }

    private void LoadCrown()
    {
        const string path = "res://art/crown_badge.png";
        if (!ResourceLoader.Exists(path))
            return;
        var texture = GD.Load<Texture2D>(path);
        _crownArt.Material = null;
        _crownArt.Texture = texture;
        _bodyCrownArt.Texture = texture;
    }

    private void SetFill(Color paper)
    {
        _faceFrame.SetShaderParameter("fill_color", paper);
        _faceFrame.SetShaderParameter("highlight_color", paper.Lightened(0.3f));
    }

    private void ApplyFrame()
    {
        var border = Data != null && Data.IsCategory ? CategoryBorder : FaceBorder;
        _faceFrame.SetShaderParameter("border_width", (float)border);
        _faceFrame.SetShaderParameter("ledge_width", (float)LedgeDepth);
        _faceFrame.SetShaderParameter("corner_radius", CornerRadius);
        _pictureStyle.SetCornerRadiusAll(12);
        _pictureStyle.CornerDetail = 6;
        _backFrame.SetShaderParameter("border_width", (float)BackBorder);
        _backFrame.SetShaderParameter("ledge_width", (float)LedgeDepth);
        _backFrame.SetShaderParameter("corner_radius", CornerRadius);
    }

    private static ShaderMaterial OwnMaterial(ColorRect rect)
    {
        var material = (ShaderMaterial)rect.Material.Duplicate();
        rect.Material = material;
        return material;
    }

    private void ApplyCardLayout()
    {
        if (Data == null)
            return;
        if (Data.IsWord && _badgeShown)
            FitTab();
        if (_wasteBack)
        {
            _word.Visible = false;
            _picture.Visible = false;
            _sideWord.Visible = true;
            FitSideWord();
            return;
        }
        _sideWord.Visible = false;
        _word.Visible = Data.IsCategory || Data.ShowsWord || Data.ShowsImage;
        _picture.Visible = _showPicture;
        if (Data.IsCategory)
        {
            _word.OffsetLeft = 8f;
            _word.OffsetRight = 182f;
            _word.OffsetTop = _badgeShown ? 76f : 78f;
            _word.OffsetBottom = _badgeShown ? 186f : 166f;
            _word.HorizontalAlignment = HorizontalAlignment.Center;
            _word.VerticalAlignment = VerticalAlignment.Center;
            FitWord(38);
            return;
        }
        if (_badgeShown)
        {
            _word.OffsetTop = _showPicture ? 64f : 72f;
            _word.OffsetBottom = _showPicture ? 112f : 212f;
            if (_showPicture)
            {
                _picture.OffsetTop = 116f;
                _picture.OffsetBottom = 228f;
                _art.OffsetBottom = 112f;
            }
        }
        else
        {
            _word.OffsetTop = _showPicture ? 16f : 12f;
            _word.OffsetBottom = _showPicture ? 72f : 232f;
            if (_showPicture)
            {
                _picture.OffsetTop = 78f;
                _picture.OffsetBottom = 228f;
                _art.OffsetBottom = 148f;
            }
        }
        FitWord(WordFontSize);
    }

    private void FitSideWord()
    {
        var font = _sideWord.GetThemeFont("font");
        var fontSize = 26;
        const int minSize = 14;
        const float maxWidth = 200f;
        while (fontSize > minSize && TextWidth(font, _sideWord.Text, fontSize) > maxWidth)
            fontSize -= 1;
        _sideWord.AddThemeFontSizeOverride("font_size", fontSize);
    }

    private void FitTab()
    {
        var font = _tabLabel.GetThemeFont("font");
        var fontSize = 16;
        const int minSize = 10;
        const float maxWidth = 132f;
        while (fontSize > minSize && TextWidth(font, _tabLabel.Text, fontSize) > maxWidth)
            fontSize -= 1;
        _tabLabel.AddThemeFontSizeOverride("font_size", fontSize);
    }

    private void FitWord(int startSize)
    {
        var font = _word.GetThemeFont("font");
        var text = _word.Text;
        var fontSize = startSize;
        var widest = text.Contains(' ') ? LongestWord(text) : text;
        while (fontSize > WordFontSizeMin && TextWidth(font, widest, fontSize) > WordMaxWidth)
            fontSize -= 1;
        _word.AddThemeFontSizeOverride("font_size", fontSize);
    }

    private static float TextWidth(Font font, string text, int fontSize) =>
        font.GetStringSize(text, HorizontalAlignment.Left, -1, fontSize).X;

    private static string LongestWord(string text)
    {
        var longest = "";
        foreach (var part in text.Split(' ', StringSplitOptions.RemoveEmptyEntries))
        {
            if (part.Length > longest.Length)
                longest = part;
        }
        return longest;
    }

    private static void Kill(Tween? tween)
    {
        if (tween != null && tween.IsValid())
            tween.Kill();
    }
}
