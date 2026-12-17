namespace Loom.Domain;

public interface DeckRepository
{
    IReadOnlyList<string> ListIds(string learningLanguage);
    Deck? Find(string deckId);
    (int Total, int Illustrated) CountCatalog();
}
