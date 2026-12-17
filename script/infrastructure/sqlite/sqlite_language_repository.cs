using Loom.Domain;

namespace Loom.Infrastructure;

public sealed class SqliteLanguageRepository : LanguageRepository
{
    private readonly SqliteDatabase _database;

    public SqliteLanguageRepository(SqliteDatabase database) => _database = database;

    public IReadOnlyList<Language> List()
    {
        var languages = new List<Language>();
        foreach (var row in _database.Select("SELECT code, native_name FROM languages ORDER BY sort_order, code"))
        {
            languages.Add(new Language
            {
                Code = SqliteDatabase.Text(row["code"]),
                NativeName = SqliteDatabase.Text(row["native_name"]),
            });
        }
        return languages;
    }

    public IReadOnlyList<string> ListCodes()
    {
        var codes = new List<string>();
        foreach (var row in _database.Select("SELECT code FROM languages ORDER BY sort_order, code"))
            codes.Add(SqliteDatabase.Text(row["code"]));
        return codes;
    }

    public IReadOnlyList<InterfaceText> ListInterfaceTexts()
    {
        var texts = new List<InterfaceText>();
        foreach (var row in _database.Select("SELECT text_key, language_code, value FROM ui_texts"))
        {
            texts.Add(new InterfaceText
            {
                Key = SqliteDatabase.Text(row["text_key"]),
                LanguageCode = SqliteDatabase.Text(row["language_code"]),
                Value = SqliteDatabase.Text(row["value"]),
            });
        }
        return texts;
    }
}
