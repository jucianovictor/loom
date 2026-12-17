using Godot;
using Loom.Presentation;

namespace Loom;

public partial class DeckSlotController : Node2D
{
    private const float HitMargin = 12f;
    private Tween? _glowTween;
    private ColorRect _glow = null!;
    private Panel _outline = null!;
    private ShaderMaterial _dash = null!;
    private Label _hint = null!;
    private PanelContainer _countBadge = null!;
    private Label _count = null!;

    public override void _Ready()
    {
        _glow = GetNode<ColorRect>("Glow");
        _outline = GetNode<Panel>("Outline");
        var dash = GetNode<ColorRect>("Outline/Dash");
        _dash = (ShaderMaterial)dash.Material.Duplicate();
        dash.Material = _dash;
        _hint = GetNode<Label>("Outline/Hint");
        _countBadge = GetNode<PanelContainer>("CountBadge");
        _count = GetNode<Label>("CountBadge/Count");
        _glow.Modulate = new Color(_glow.Modulate, 0f);
    }

    public void ApplyPalette(Palette palette)
    {
        PaletteStyle.Text(_hint, palette.Ink);
        PaletteStyle.Text(_count, palette.Ink);
        PaletteStyle.Box(_countBadge, "panel", palette.Surface.Lerp(Colors.White, 0.6f));
        var badge = (StyleBoxFlat)_countBadge.GetThemeStylebox("panel");
        badge.BorderColor = palette.Ink;
        badge.BorderColor = palette.Ink.Lerp(palette.Surface, 0.7f);
        _dash.SetShaderParameter("line_color", new Color(palette.Surface.Lerp(Colors.White, 0.4f), 0.6f));
        var crown = GetNode<TextureRect>("Outline/Crown");
        crown.Material = (ShaderMaterial)crown.Material.Duplicate();
        ((ShaderMaterial)crown.Material).SetShaderParameter("tint", palette.Crown);
        _dash.SetShaderParameter("fill_color", new Color(palette.Surface, 0.07f));
    }

    public void SetCrownVisible(bool visible) => GetNode<TextureRect>("Outline/Crown").Visible = visible;

    public void SetHintText(string text) => _hint.Text = text;

    public void SetCountText(string text)
    {
        _count.Text = text;
        _countBadge.Visible = text.Length > 0;
    }

    public void SetOutlineVisible(bool enabled) => _outline.Visible = enabled;

    public void SetHighlight(bool active)
    {
        if (_glowTween != null && _glowTween.IsValid())
            _glowTween.Kill();
        _glowTween = CreateTween();
        _glowTween.TweenProperty(_glow, "modulate:a", active ? 1f : 0f, 0.14);
    }

    public bool ContainsPoint(Vector2 point)
    {
        var size = CardController.Size + new Vector2(HitMargin, HitMargin) * 2f;
        return new Rect2(Position - size * 0.5f, size).HasPoint(point);
    }
}
