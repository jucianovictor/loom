namespace Loom.Domain;

public sealed class InterfaceText
{
    public string Key { get; set; } = "";
    public string LanguageCode { get; set; } = "";
    public string Value { get; set; } = "";
}

public interface LanguageRepository
{
    IReadOnlyList<Language> List();
    IReadOnlyList<string> ListCodes();
    IReadOnlyList<InterfaceText> ListInterfaceTexts();
}
