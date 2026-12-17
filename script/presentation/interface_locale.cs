using Godot;
using Loom.Application;

namespace Loom.Presentation;

/// <summary>Registra os textos da interface no TranslationServer e troca o locale.</summary>
public static class InterfaceLocale
{
    private static bool _registered;

    public static void Apply(LanguageCatalog catalog)
    {
        if (_registered)
            return;
        var translations = new Dictionary<string, Translation>();
        foreach (var text in catalog.Texts)
        {
            if (!translations.TryGetValue(text.LanguageCode, out var translation))
            {
                translation = new Translation { Locale = ToLocale(text.LanguageCode) };
                translations[text.LanguageCode] = translation;
            }
            translation.AddMessage(text.Key, text.Value);
        }
        foreach (var translation in translations.Values)
            TranslationServer.AddTranslation(translation);
        _registered = true;
    }

    public static void Set(string code)
    {
        if (code.Length > 0)
            TranslationServer.SetLocale(ToLocale(code));
    }

    public static string ToLocale(string code)
    {
        var parts = code.Split('_');
        return parts.Length < 2 ? code : $"{parts[0]}_{parts[1].ToUpperInvariant()}";
    }
}
