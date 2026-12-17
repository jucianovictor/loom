using Godot;

namespace Loom;

public partial class BackgroundController : ColorRect
{
    [Export] public float TransitionTime { get; set; } = 1.4f;
    [Export] public Vector2 DriftRadius { get; set; } = new(110f, 160f);
    [Export] public float DriftSpeed { get; set; } = 0.03f;
    [Export(PropertyHint.Range, "0,1")] public float BlobOpacity { get; set; } = 0.55f;
    [Export] public Vector2[] BlobAnchors { get; set; } = { new(0.16f, 0.2f), new(0.88f, 0.5f), new(0.28f, 0.9f) };

    private readonly List<ColorRect> _blobs = new();
    private TextureRect? _sky;
    private Godot.Color _skyBase;
    private Color _themeColor;
    private float _time;
    private Tween? _colorTween;

    public override void _Ready()
    {
        foreach (var child in GetChildren())
        {
            if (child is ColorRect rect)
            {
                rect.Visible = false;
                _blobs.Add(rect);
            }
            else if (child is TextureRect sky)
            {
                _sky = sky;
            }
        }
        _skyBase = Color;
        _themeColor = Color;
        ApplyColor(Color);
    }

    public override void _Process(double delta)
    {
        _time += (float)delta * DriftSpeed;
        for (var i = 0; i < _blobs.Count; i++)
        {
            var blob = _blobs[i];
            var anchor = BlobAnchors[i % BlobAnchors.Length];
            var phase = i * 2.1f;
            var drift = new Vector2(Mathf.Sin(_time * Mathf.Tau + phase), Mathf.Cos(_time * Mathf.Tau * 0.7f + phase)) * DriftRadius;
            blob.Position = Size * anchor - blob.Size * 0.5f + drift;
        }
    }

    public void TransitionTo(Godot.Color target, float duration = -1f)
    {
        _themeColor = target;
        RestartTween();
        _colorTween!.TweenMethod(Callable.From<Godot.Color>(ApplyColor), Color, target, duration < 0f ? TransitionTime : duration)
            .SetTrans(Tween.TransitionType.Sine)
            .SetEase(Tween.EaseType.InOut);
    }

    public void ShowColor(Godot.Color target)
    {
        _themeColor = target;
        if (_colorTween != null && _colorTween.IsValid())
            _colorTween.Kill();
        ApplyColor(target);
    }

    public void Pulse(float strength = 0.3f)
    {
        RestartTween();
        _colorTween!.TweenMethod(Callable.From<Godot.Color>(ApplyColor), Color, _themeColor.Lightened(strength), 0.2);
        _colorTween.TweenMethod(Callable.From<Godot.Color>(ApplyColor), _themeColor.Lightened(strength), _themeColor, 0.9)
            .SetTrans(Tween.TransitionType.Sine)
            .SetEase(Tween.EaseType.Out);
    }

    private void RestartTween()
    {
        if (_colorTween != null && _colorTween.IsValid())
            _colorTween.Kill();
        _colorTween = CreateTween();
    }

    private void ApplyColor(Godot.Color value)
    {
        Color = value;
        if (_sky != null)
        {
            _sky.Modulate = new Godot.Color(
                value.R / Mathf.Max(_skyBase.R, 0.01f),
                value.G / Mathf.Max(_skyBase.G, 0.01f),
                value.B / Mathf.Max(_skyBase.B, 0.01f));
        }
        for (var i = 0; i < _blobs.Count; i++)
        {
            var hue = Mathf.PosMod(value.H + 0.05f * (i + 1), 1f);
            var tint = Godot.Color.FromHsv(hue, value.S * 0.75f, Mathf.Min(value.V * 1.08f, 1f));
            tint.A = BlobOpacity;
            _blobs[i].Color = tint;
        }
    }
}
