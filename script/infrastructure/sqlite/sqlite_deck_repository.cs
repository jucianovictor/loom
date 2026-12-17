using Loom.Domain;

namespace Loom.Infrastructure;

public sealed class SqliteDeckRepository : DeckRepository
{
    private readonly SqliteDatabase _database;

    public SqliteDeckRepository(SqliteDatabase database) => _database = database;

    public IReadOnlyList<string> ListIds(string learningLanguage)
    {
        var ids = new List<string>();
        foreach (var row in _database.Select(
            "SELECT id FROM decks WHERE learning_language IS NULL OR learning_language = ? ORDER BY sort_order, id",
            learningLanguage))
        {
            ids.Add(SqliteDatabase.Text(row["id"]));
        }
        return ids;
    }

    public (int Total, int Illustrated) CountCatalog()
    {
        var rows = _database.Select("""
            SELECT
                (SELECT COUNT(*) FROM decks) AS total,
                (SELECT COUNT(DISTINCT deck_id) FROM categories WHERE media IN ('image', 'icon')) AS illustrated
            """);
        if (rows.Count == 0)
            return (-1, 0);
        return (SqliteDatabase.Number(rows[0]["total"]), SqliteDatabase.Number(rows[0]["illustrated"]));
    }

    public Deck? Find(string deckId)
    {
        var deckRows = _database.Select(
            "SELECT level, max_moves, learning_language FROM decks WHERE id = ?", deckId);
        if (deckRows.Count == 0)
            return null;

        var deck = new Deck
        {
            Id = deckId,
            Level = SqliteDatabase.Text(deckRows[0]["level"]),
            MaxMoves = SqliteDatabase.Number(deckRows[0]["max_moves"]),
            LearningLanguage = SqliteDatabase.Text(deckRows[0]["learning_language"]),
        };
        foreach (var row in _database.Select("SELECT language_code, title FROM deck_texts WHERE deck_id = ?", deckId))
            deck.Title.Set(SqliteDatabase.Text(row["language_code"]), SqliteDatabase.Text(row["title"]));

        var categories = new Dictionary<string, Category>();
        foreach (var row in _database.Select(
            "SELECT id, media FROM categories WHERE deck_id = ? ORDER BY sort_order, id", deckId))
        {
            var category = new Category
            {
                Id = SqliteDatabase.Text(row["id"]),
                Kind = SqliteDatabase.Text(row["media"]) switch
                {
                    "image" => Category.Media.Image,
                    "icon" => Category.Media.Icon,
                    _ => Category.Media.Word,
                },
            };
            category.BaseCard = Card.CreateCategory(category.Id, category.Title, category.UsesImages);
            categories[category.Id] = category;
            deck.Categories.Add(category);
        }

        foreach (var row in _database.Select("""
            SELECT t.category_id, t.language_code, t.title, t.hint
            FROM category_texts t JOIN categories c ON c.id = t.category_id
            WHERE c.deck_id = ?
            """, deckId))
        {
            var category = categories[SqliteDatabase.Text(row["category_id"])];
            category.Title.Set(SqliteDatabase.Text(row["language_code"]), SqliteDatabase.Text(row["title"]));
            category.Hint.Set(SqliteDatabase.Text(row["language_code"]), SqliteDatabase.Text(row["hint"]));
        }

        var cards = new Dictionary<string, Card>();
        foreach (var row in _database.Select("""
            SELECT k.id, k.category_id
            FROM cards k JOIN categories c ON c.id = k.category_id
            WHERE c.deck_id = ?
            ORDER BY c.sort_order, k.sort_order, k.id
            """, deckId))
        {
            var category = categories[SqliteDatabase.Text(row["category_id"])];
            var card = Card.CreateWord(
                SqliteDatabase.Text(row["id"]), category.Id, new LocalizedText(), category.UsesImages, category.ShowsWord);
            cards[card.Id] = card;
            category.Cards.Add(card);
        }

        foreach (var row in _database.Select("""
            SELECT t.card_id, t.language_code, t.word
            FROM card_texts t
            JOIN cards k ON k.id = t.card_id
            JOIN categories c ON c.id = k.category_id
            WHERE c.deck_id = ?
            """, deckId))
        {
            cards[SqliteDatabase.Text(row["card_id"])].Word
                .Set(SqliteDatabase.Text(row["language_code"]), SqliteDatabase.Text(row["word"]));
        }

        return deck;
    }
}
