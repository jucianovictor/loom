using Loom.Domain;

namespace Loom.Application;

public sealed class LanguageCatalog
{
    public required IReadOnlyList<Language> Languages { get; init; }
    public required IReadOnlyList<InterfaceText> Texts { get; init; }
}

/// <summary>Lê os idiomas do jogo e os textos da interface.</summary>
public sealed class LoadLanguagesUseCase
{
    private readonly LanguageRepository _languages;

    public LoadLanguagesUseCase(LanguageRepository languages) => _languages = languages;

    public LanguageCatalog Execute() => new()
    {
        Languages = _languages.List(),
        Texts = _languages.ListInterfaceTexts(),
    };
}
