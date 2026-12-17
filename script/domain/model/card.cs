namespace Loom.Domain;

/// <summary>Carta imutável. Pilha e face vivem no tabuleiro; o idioma da tela fica com quem desenha.</summary>
public sealed class Card
{
    public enum Kind { Word, Category }

    public string Id { get; }
    public Kind Type { get; }
    public string CategoryId { get; }
    public LocalizedText Word { get; }
    public bool ShowsImage { get; }
    public bool ShowsWord { get; }

    private Card(Kind type, string id, string categoryId, LocalizedText word, bool showsImage, bool showsWord)
    {
        Type = type;
        Id = id;
        CategoryId = categoryId;
        Word = word;
        ShowsImage = showsImage;
        ShowsWord = type == Kind.Category || showsWord;
    }

    public static Card CreateWord(string id, string categoryId, LocalizedText text, bool showsImage = false, bool showsWord = true) =>
        new(Kind.Word, id, categoryId, text, showsImage, showsWord);

    public static Card CreateCategory(string categoryId, LocalizedText title, bool showsImage = false) =>
        new(Kind.Category, $"category:{categoryId}", categoryId, title, showsImage, true);

    public bool IsCategory => Type == Kind.Category;
    public bool IsWord => Type == Kind.Word;
}
