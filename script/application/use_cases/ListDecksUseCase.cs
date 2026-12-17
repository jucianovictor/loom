using Loom.Domain;

namespace Loom.Application;

/// <summary>Ids dos baralhos jogáveis para o idioma que o jogador está aprendendo.</summary>
public sealed class ListDecksUseCase
{
    private readonly DeckRepository _decks;

    public ListDecksUseCase(DeckRepository decks) => _decks = decks;

    public IReadOnlyList<string> Execute(string learningLanguage) => _decks.ListIds(learningLanguage);
}
