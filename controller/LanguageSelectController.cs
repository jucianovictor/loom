using Godot;
using Loom.Domain;
using Loom.Presentation;

namespace Loom;

public partial class LanguageSelectController : Control
{
    public event Action<string, string>? LanguagesConfirmed;
    public event Action<string>? KnownLanguageChanged;

    private const string HintKey = "LANG_DIFFERENT";

    private string _known = "";
    private string _learning = "";
    private readonly Dictionary<string, Button> _knownButtons = new();
    private readonly Dictionary<string, Button> _learningButtons = new();
    private Tween? _tween;
    private ColorRect _backdrop = null!;
    private PanelContainer _card = null!;
    private BoxContainer _knownOptions = null!;
    private BoxContainer _learningOptions = null!;
    private Label _hint = null!;
    private Button _startButton = null!;
    private Button _optionTemplate = null!;

    public override void _Ready()
    {
        _backdrop = GetNode<ColorRect>("%Backdrop");
        _card = GetNode<PanelContainer>("%Card");
        _knownOptions = GetNode<BoxContainer>("%KnownOptions");
        _learningOptions = GetNode<BoxContainer>("%LearningOptions");
        _hint = GetNode<Label>("%Hint");
        _startButton = GetNode<Button>("%StartButton");
        _optionTemplate = GetNode<Button>("%OptionTemplate");
        Visible = false;
        _optionTemplate.Visible = false;
        _startButton.Pressed += OnStartPressed;
    }

    public void ApplyPalette(Palette palette)
    {
        _backdrop.Color = new Color(palette.Surface, _backdrop.Color.A);
        PaletteStyle.Box(_card, "panel", palette.Surface);
        PaletteStyle.Labels(_card, palette.Ink, _hint);
        PaletteStyle.Text(_hint, new Color(0.72f, 0.18f, 0.34f));
        PaletteStyle.PrimaryButton(_startButton, palette);
        var options = new List<Button> { _optionTemplate };
        options.AddRange(_knownButtons.Values);
        options.AddRange(_learningButtons.Values);
        foreach (var option in options)
        {
            PaletteStyle.Box(option, "normal", palette.Ink);
            PaletteStyle.Box(option, "hover", palette.Ink);
            PaletteStyle.Box(option, "disabled", palette.Ink);
            PaletteStyle.Box(option, "pressed", palette.Accent);
            PaletteStyle.Box(option, "hover_pressed", palette.Accent);
            PaletteStyle.Text(option, palette.Ink, "font_color", "font_hover_color", "font_disabled_color");
            PaletteStyle.Text(option, palette.OnAccent(), "font_pressed_color", "font_hover_pressed_color");
        }
    }

    public void Present(IReadOnlyList<Language> languages, string known, string learning)
    {
        BuildOptions(languages);
        _known = _knownButtons.ContainsKey(known) ? known : "";
        _learning = _learningButtons.ContainsKey(learning) && learning != _known ? learning : "";
        Refresh();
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

    public void ShowNotice(string textKey)
    {
        _hint.Text = textKey;
        _hint.Modulate = new Color(_hint.Modulate, 1f);
    }

    private void BuildOptions(IReadOnlyList<Language> languages)
    {
        foreach (var buttons in new[] { _knownButtons, _learningButtons })
        {
            foreach (var button in buttons.Values)
                button.QueueFree();
            buttons.Clear();
        }
        foreach (var language in languages)
        {
            _knownButtons[language.Code] = AddOption(_knownOptions, language, OnKnownPressed);
            _learningButtons[language.Code] = AddOption(_learningOptions, language, OnLearningPressed);
        }
    }

    private Button AddOption(BoxContainer container, Language language, Action<string> handler)
    {
        var button = (Button)_optionTemplate.Duplicate();
        button.Text = language.NativeName;
        button.Visible = true;
        var code = language.Code;
        button.Pressed += () => handler(code);
        container.AddChild(button);
        return button;
    }

    private void OnKnownPressed(string code)
    {
        _known = code;
        if (_learning == code)
            _learning = "";
        Refresh();
        KnownLanguageChanged?.Invoke(code);
    }

    private void OnLearningPressed(string code)
    {
        if (code != _known)
            _learning = code;
        Refresh();
    }

    private void Refresh()
    {
        foreach (var (code, button) in _knownButtons)
            button.SetPressedNoSignal(code == _known);
        foreach (var (code, button) in _learningButtons)
        {
            button.Disabled = code == _known;
            button.SetPressedNoSignal(code == _learning);
        }
        var valid = LanguagePreference.IsValidPair(_known, _learning);
        _startButton.Disabled = !valid;
        _hint.Text = HintKey;
        _hint.Modulate = new Color(_hint.Modulate, valid ? 0f : 1f);
    }

    private void OnStartPressed()
    {
        if (LanguagePreference.IsValidPair(_known, _learning))
            LanguagesConfirmed?.Invoke(_known, _learning);
    }

    private void KillTween()
    {
        if (_tween != null && _tween.IsValid())
            _tween.Kill();
    }
}
