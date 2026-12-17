using Loom.Domain;

namespace Loom.Application;

public sealed class LoadDeckResult
{
    public Deck? Deck { get; }
    public IReadOnlyList<string> Problems { get; }

    public LoadDeckResult(Deck? deck, IReadOnlyList<string> problems)
    {
        Deck = deck;
        Problems = problems;
    }
}

/// <summary>Carrega um baralho e recusa o que estiver com texto faltando.</summary>
public sealed class LoadDeckUseCase
{
    private readonly DeckRepository _decks;
    private readonly LanguageRepository _languages;

    public LoadDeckUseCase(DeckRepository decks, LanguageRepository languages)
    {
        _decks = decks;
        _languages = languages;
    }

    public LoadDeckResult Execute(string deckId)
    {
        var deck = _decks.Find(deckId);
        if (deck == null)
            return new LoadDeckResult(null, new[] { "baralho não encontrado no banco." });

        var problems = new List<string>();
        Validate(deck, _languages.ListCodes(), problems);
        return problems.Count == 0
            ? new LoadDeckResult(deck, problems)
            : new LoadDeckResult(null, problems);
    }

    private static void Validate(Deck deck, IReadOnlyList<string> languages, List<string> problems)
    {
        var learnable = languages.ToList();
        var understandable = languages.ToList();
        if (deck.LearningLanguage.Length > 0)
        {
            learnable = new List<string> { deck.LearningLanguage };
            understandable = languages.Where(code => code != deck.LearningLanguage).ToList();
        }

        Require(deck.Title, learnable, "título do baralho", problems);
        if (deck.Categories.Count == 0)
            problems.Add("o baralho não tem categorias.");
        foreach (var category in deck.Categories)
        {
            var where = $"categoria '{category.Id}'";
            Require(category.Title, learnable, $"{where}: título", problems);
            Require(category.Hint, understandable, $"{where}: dica", problems);
            if (category.Cards.Count == 0)
                problems.Add($"{where}: não tem cartas.");
            foreach (var card in category.Cards)
                Require(card.Word, languages, $"carta '{card.Id}': palavra", problems);
        }
    }

    private static void Require(LocalizedText text, IReadOnlyList<string> languages, string what, List<string> problems)
    {
        var missing = text.MissingIn(languages);
        if (missing.Count > 0)
            problems.Add($"{what} sem texto em: {string.Join(", ", missing)}.");
    }
}
