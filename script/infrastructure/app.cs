using Loom.Application;
using Loom.Domain;

namespace Loom.Infrastructure;

/// <summary>Monta os casos de uso em cima dos repositórios SQLite. É a raiz da composição.</summary>
public sealed class App
{
    public LoadDeckUseCase LoadDeck { get; }
    public ListDecksUseCase ListDecks { get; }
    public LoadLanguagesUseCase LoadLanguages { get; }
    public GuessLanguageUseCase GuessLanguage { get; }
    public RestoreLanguagePreferenceUseCase RestoreLanguage { get; }
    public StoreLanguagePreferenceUseCase StoreLanguage { get; }
    public RestorePaletteUseCase RestorePalette { get; }
    public StorePaletteUseCase StorePalette { get; }

    private App(
        LoadDeckUseCase loadDeck,
        ListDecksUseCase listDecks,
        LoadLanguagesUseCase loadLanguages,
        GuessLanguageUseCase guessLanguage,
        RestoreLanguagePreferenceUseCase restoreLanguage,
        StoreLanguagePreferenceUseCase storeLanguage,
        RestorePaletteUseCase restorePalette,
        StorePaletteUseCase storePalette)
    {
        LoadDeck = loadDeck;
        ListDecks = listDecks;
        LoadLanguages = loadLanguages;
        GuessLanguage = guessLanguage;
        RestoreLanguage = restoreLanguage;
        StoreLanguage = storeLanguage;
        RestorePalette = restorePalette;
        StorePalette = storePalette;
    }

    public static App? Open()
    {
        var content = SqliteDatabase.OpenContent();
        if (content == null)
            return null;
        var decks = new SqliteDeckRepository(content);
        var languages = new SqliteLanguageRepository(content);
        var player = new SqlitePlayerRepository(SqliteDatabase.OpenUser());
        return new App(
            new LoadDeckUseCase(decks, languages),
            new ListDecksUseCase(decks),
            new LoadLanguagesUseCase(languages),
            new GuessLanguageUseCase(),
            new RestoreLanguagePreferenceUseCase(player),
            new StoreLanguagePreferenceUseCase(player),
            new RestorePaletteUseCase(player),
            new StorePaletteUseCase(player));
    }
}
