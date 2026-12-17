using Godot;

namespace Loom.Presentation;

/// <summary>Troca só a cor dos controles, preservando a opacidade definida na cena.</summary>
public static class PaletteStyle
{
    private static readonly StringName[] ButtonFontColors =
    {
        "font_color", "font_hover_color", "font_pressed_color", "font_hover_pressed_color",
    };

    public static void Text(Control control, Color color, params StringName[] names)
    {
        if (names.Length == 0)
            names = new StringName[] { "font_color" };
        foreach (var name in names)
        {
            var alpha = control.GetThemeColor(name).A;
            control.AddThemeColorOverride(name, new Color(color, alpha));
        }
    }

    public static void Labels(Node root, Color color, params Node[] skip)
    {
        foreach (var child in root.GetChildren())
        {
            if (child is Label label && !skip.Contains(child))
                Text(label, color);
            Labels(child, color, skip);
        }
    }

    public static void Box(Control control, StringName name, Color color)
    {
        if (!control.HasThemeStyleboxOverride(name))
            return;
        if (control.GetThemeStylebox(name) is not StyleBoxFlat style)
            return;
        var owned = new StringName($"palette_style_{name}");
        if (!control.HasMeta(owned))
        {
            style = (StyleBoxFlat)style.Duplicate();
            control.AddThemeStyleboxOverride(name, style);
            control.SetMeta(owned, true);
        }
        style.BgColor = new Color(color, style.BgColor.A);
    }

    public static void QuietButton(Button button, Color fill, Color ink)
    {
        foreach (var name in new StringName[] { "normal", "hover", "pressed", "disabled" })
            Box(button, name, fill);
        Text(button, ink, ButtonFontColors);
    }

    public static void PrimaryButton(Button button, Palette palette)
    {
        Box(button, "normal", palette.Accent);
        Box(button, "hover", palette.Accent);
        Box(button, "pressed", palette.AccentPressed());
        Box(button, "disabled", palette.Ink);
        Text(button, palette.OnAccent(), ButtonFontColors);
        Text(button, palette.Ink, "font_disabled_color");
    }
}
