using Godot;

namespace Loom.Presentation;

/// <summary>Cores-base da tela e as variações calculadas a partir delas.</summary>
public sealed class Palette
{
    public static readonly string[] Roles =
    {
        "background", "card", "category", "accent", "surface", "ink", "highlight",
    };

    private static readonly Dictionary<string, float> LevelHues = new()
    {
        ["A1"] = 0f, ["A2"] = 0.06f, ["B1"] = -0.05f, ["B2"] = -0.105f,
    };

    private static readonly float[] CategoryHues = { 0f, -0.03f, 0.025f, -0.045f, 0.035f, -0.02f };
    private const float LightAccent = 0.78f;

    public Color Background { get; set; } = new(0.58f, 0.42f, 0.74f);
    public Color Card { get; set; } = new(0.99f, 0.97f, 1f);
    public Color Category { get; set; } = new(0.82f, 0.74f, 0.92f);
    public Color Accent { get; set; } = new(0.48f, 0.36f, 0.68f);
    public Color Surface { get; set; } = new(0.95f, 0.92f, 0.99f);
    public Color Ink { get; set; } = new(0.26f, 0.16f, 0.4f);
    public Color Highlight { get; set; } = new(0.98f, 0.86f, 0.96f);

    /// <summary>Lilás médio, entre a carta de categoria e o roxo de destaque.</summary>
    public Color Crown => Category.Lerp(Accent, 0.35f);

    public Color ColorOf(string role) => role switch
    {
        "background" => Background,
        "card" => Card,
        "category" => Category,
        "accent" => Accent,
        "surface" => Surface,
        "ink" => Ink,
        "highlight" => Highlight,
        _ => default,
    };

    public void SetColor(string role, Color value)
    {
        var opaque = new Color(value, 1f);
        switch (role)
        {
            case "background": Background = opaque; break;
            case "card": Card = opaque; break;
            case "category": Category = opaque; break;
            case "accent": Accent = opaque; break;
            case "surface": Surface = opaque; break;
            case "ink": Ink = opaque; break;
            case "highlight": Highlight = opaque; break;
        }
    }

    public void Reset()
    {
        var defaults = new Palette();
        foreach (var role in Roles)
            SetColor(role, defaults.ColorOf(role));
    }

    public bool IsDefault(string role) =>
        ColorOf(role).ToHtml(false) == new Palette().ColorOf(role).ToHtml(false);

    public Dictionary<string, string> ToHex()
    {
        var hex = new Dictionary<string, string>();
        foreach (var role in Roles)
            hex[role] = ColorOf(role).ToHtml(false);
        return hex;
    }

    public Color LevelBackground(string level) =>
        Shifted(Background, LevelHues.GetValueOrDefault(level));

    public Color VictoryBackground() => Shifted(Background, 0.17f, 0.85f, 1.04f);

    public Color OutOfMovesBackground() => Shifted(Background, 0f, 0.85f, 0.88f);

    public Color CategoryColor(int index) => Shifted(Category, CategoryHues[index % CategoryHues.Length]);

    public Color Vignette() => Shifted(Background, 0f, 1.4f, 0.915f);

    public Color AccentPressed() => Accent.Darkened(0.1f);

    public Color OnAccent() => Accent.Luminance > LightAccent ? Ink : Colors.White;

    public string ToText()
    {
        var lines = new List<string>();
        foreach (var role in Roles)
            lines.Add($"{role} #{ColorOf(role).ToHtml(false).ToUpperInvariant()}");
        return string.Join("\n", lines);
    }

    private static Color Shifted(Color color, float hue, float saturation = 1f, float value = 1f) =>
        Color.FromHsv(
            Mathf.PosMod(color.H + hue, 1f),
            Mathf.Clamp(color.S * saturation, 0f, 1f),
            Mathf.Clamp(color.V * value, 0f, 1f));
}
