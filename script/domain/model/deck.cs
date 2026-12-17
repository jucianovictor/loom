namespace Loom.Domain;

/// <summary>Baralho já montado a partir do banco. A validação dos textos fica no caso de uso.</summary>
public sealed class Deck
{
    public string Id { get; set; } = "";
    public LocalizedText Title { get; set; } = new();
    public string Level { get; set; } = "";
    public int MaxMoves { get; set; }
    /// <summary>Vazio quando o baralho serve para qualquer idioma de aprendizado.</summary>
    public string LearningLanguage { get; set; } = "";
    public List<Category> Categories { get; } = new();

    public Category? FindCategory(string categoryId)
    {
        foreach (var category in Categories)
        {
            if (category.Id == categoryId)
                return category;
        }
        return null;
    }

    public List<Card> WordCards()
    {
        var result = new List<Card>();
        foreach (var category in Categories)
            result.AddRange(category.Cards);
        return result;
    }

    public List<Card> BaseCards()
    {
        var result = new List<Card>();
        foreach (var category in Categories)
            result.Add(category.BaseCard);
        return result;
    }
}
