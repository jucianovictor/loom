using Godot;
using Loom.Presentation;

namespace Loom;

public partial class LevelSelectController : Control
{
    public readonly record struct Entry(int Index, string Level, string Title);

    public event Action<int>? DeckChosen;
    public event Action? Closed;

    private static readonly string[] LevelOrder = { "A1", "A2", "B1", "B2" };

    private ColorRect _backdrop = null!;
    private PanelContainer _card = null!;
    private ScrollContainer _scroll = null!;
    private BoxContainer _list = null!;
    private Button _back = null!;
    private Button _rowTemplate = null!;
    private Tween? _tween;
    private Palette? _palette;
    private readonly List<Button> _rows = new();

    public override void _Ready()
    {
        _backdrop = GetNode<ColorRect>("%Backdrop");
        _card = GetNode<PanelContainer>("%Card");
        _scroll = GetNode<ScrollContainer>("%Scroll");
        _list = GetNode<BoxContainer>("%List");
        _back = GetNode<Button>("%BackButton");
        _rowTemplate = GetNode<Button>("%RowTemplate");
        Visible = false;
        _rowTemplate.Visible = false;
        _back.Pressed += () => Closed?.Invoke();
    }

    public void ApplyPalette(Palette palette)
    {
        _palette = palette;
        _backdrop.Color = new Color(palette.Surface, _backdrop.Color.A);
        PaletteStyle.Box(_card, "panel", palette.Surface);
        PaintScroll(palette);
        PaletteStyle.Labels(_card, palette.Ink);
        PaletteStyle.PrimaryButton(_back, palette);
        var rows = new List<Button> { _rowTemplate };
        rows.AddRange(_rows);
        foreach (var row in rows)
            PaintRow(row, palette);
    }

    public void Present(IReadOnlyList<Entry> decks, bool canClose, int currentIndex)
    {
        Build(decks, currentIndex);
        _back.Visible = canClose;
        KillTween();
        Visible = true;
        _backdrop.Modulate = new Color(_backdrop.Modulate, 0f);
        _card.Modulate = new Color(_card.Modulate, 0f);
        _tween = CreateTween().SetParallel(true);
        _tween.TweenProperty(_backdrop, "modulate:a", 1f, 0.3);
        _tween.TweenProperty(_card, "modulate:a", 1f, 0.3);
    }

    public void Dismiss()
    {
        KillTween();
        _tween = CreateTween().SetParallel(true);
        _tween.TweenProperty(_backdrop, "modulate:a", 0f, 0.25);
        _tween.TweenProperty(_card, "modulate:a", 0f, 0.2);
        _tween.Chain().TweenCallback(Callable.From(Hide));
    }

    private void Build(IReadOnlyList<Entry> decks, int currentIndex)
    {
        while (_list.GetChildCount() > 0)
        {
            var child = _list.GetChild(0);
            _list.RemoveChild(child);
            child.Free();
        }
        _rows.Clear();
        foreach (var level in LevelOrder)
        {
            var group = decks.Where(entry => entry.Level == level).ToList();
            if (group.Count == 0)
                continue;
            var header = new Label
            {
                Text = level,
                HorizontalAlignment = HorizontalAlignment.Left,
            };
            header.AddThemeFontSizeOverride("font_size", 28);
            header.AddThemeFontOverride("font", _rowTemplate.GetThemeFont("font"));
            _list.AddChild(header);
            var number = 1;
            foreach (var entry in group)
            {
                var button = (Button)_rowTemplate.Duplicate();
                button.Text = $"{number:00}    {entry.Title}";
                number++;
                button.Visible = true;
                var index = entry.Index;
                var current = index == currentIndex;
                button.SetPressedNoSignal(current);
                button.Pressed += () => DeckChosen?.Invoke(index);
                _list.AddChild(button);
                _rows.Add(button);
                if (_palette != null)
                    PaintRow(button, _palette);
            }
        }
        if (_palette != null)
            PaletteStyle.Labels(_card, _palette.Ink);
    }

    private void PaintScroll(Palette palette)
    {
        var bar = _scroll.GetVScrollBar();
        bar.AddThemeStyleboxOverride("scroll", BarStyle(palette.Category.Lerp(palette.Surface, 0.35f)));
        bar.AddThemeStyleboxOverride("grabber", BarStyle(palette.Accent));
        bar.AddThemeStyleboxOverride("grabber_highlight", BarStyle(palette.Accent.Lightened(0.08f)));
        bar.AddThemeStyleboxOverride("grabber_pressed", BarStyle(palette.AccentPressed()));
    }

    private static StyleBoxFlat BarStyle(Color color)
    {
        var style = new StyleBoxFlat
        {
            BgColor = color,
            ContentMarginLeft = 7,
            ContentMarginRight = 7,
            ContentMarginTop = 8,
            ContentMarginBottom = 8,
        };
        style.SetCornerRadiusAll(10);
        return style;
    }

    private static void PaintRow(Button row, Palette palette)
    {
        PaletteStyle.Box(row, "normal", palette.Ink);
        PaletteStyle.Box(row, "hover", palette.Ink);
        PaletteStyle.Box(row, "disabled", palette.Ink);
        PaletteStyle.Box(row, "pressed", palette.Accent);
        PaletteStyle.Box(row, "hover_pressed", palette.Accent);
        PaletteStyle.Text(row, palette.Ink, "font_color", "font_hover_color", "font_disabled_color");
        PaletteStyle.Text(row, palette.OnAccent(), "font_pressed_color", "font_hover_pressed_color");
    }

    private void KillTween()
    {
        if (_tween != null && _tween.IsValid())
            _tween.Kill();
        _tween = null;
    }
}
