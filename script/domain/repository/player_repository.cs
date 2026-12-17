namespace Loom.Domain;

public interface PlayerRepository
{
    LanguagePreference LoadLanguage(IReadOnlyList<string> available);
    bool SaveLanguage(string known, string learning);
    IReadOnlyDictionary<string, string> LoadPalette();
    void SavePalette(IReadOnlyDictionary<string, string> colors);
}
