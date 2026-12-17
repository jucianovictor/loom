using Loom.Domain;

namespace Loom.Infrastructure;

public sealed class SqlitePlayerRepository : PlayerRepository
{
    private const string LanguageTable = """
        CREATE TABLE IF NOT EXISTS language_preferences (
            id INTEGER PRIMARY KEY CHECK (id = 1),
            known_language TEXT NOT NULL,
            learning_language TEXT NOT NULL,
            CHECK (known_language <> learning_language)
        )
        """;

    private const string PaletteTable = """
        CREATE TABLE IF NOT EXISTS palette_colors (
            role TEXT PRIMARY KEY,
            color TEXT NOT NULL
        )
        """;

    private readonly SqliteDatabase? _database;

    public SqlitePlayerRepository(SqliteDatabase? database)
    {
        if (database != null && (!database.Execute(LanguageTable) || !database.Execute(PaletteTable)))
        {
            database.Close();
            database = null;
        }
        _database = database;
    }

    public LanguagePreference LoadLanguage(IReadOnlyList<string> available)
    {
        var preference = new LanguagePreference();
        if (_database == null)
            return preference;
        var rows = _database.Select(
            "SELECT known_language, learning_language FROM language_preferences WHERE id = 1");
        if (rows.Count == 0)
            return preference;
        var known = SqliteDatabase.Text(rows[0]["known_language"]);
        var learning = SqliteDatabase.Text(rows[0]["learning_language"]);
        if (LanguagePreference.IsValidPair(known, learning) && available.Contains(known) && available.Contains(learning))
        {
            preference.Known = known;
            preference.Learning = learning;
        }
        return preference;
    }

    public bool SaveLanguage(string known, string learning)
    {
        if (_database == null)
            return false;
        return _database.Execute("""
            INSERT INTO language_preferences (id, known_language, learning_language) VALUES (1, ?, ?)
            ON CONFLICT (id) DO UPDATE SET
                known_language = excluded.known_language,
                learning_language = excluded.learning_language
            """, known, learning);
    }

    public IReadOnlyDictionary<string, string> LoadPalette()
    {
        var colors = new Dictionary<string, string>();
        if (_database == null)
            return colors;
        foreach (var row in _database.Select("SELECT role, color FROM palette_colors"))
            colors[SqliteDatabase.Text(row["role"])] = SqliteDatabase.Text(row["color"]);
        return colors;
    }

    public void SavePalette(IReadOnlyDictionary<string, string> colors)
    {
        if (_database == null)
            return;
        _database.Execute("BEGIN");
        _database.Execute("DELETE FROM palette_colors");
        foreach (var (role, color) in colors)
            _database.Execute("INSERT INTO palette_colors (role, color) VALUES (?, ?)", role, color);
        _database.Execute("COMMIT");
    }
}
