namespace Loom.Domain;

/// <summary>
/// Grupo semântico: a carta-base e as palavras. O tipo vale para o conjunto inteiro.
/// Um baralho mistura conjuntos; um conjunto não mistura os tipos.
/// </summary>
public sealed class Category
{
    public enum Media
    {
        Word,
        Image,
        Icon,
    }

    public string Id { get; set; } = "";
    public Media Kind { get; set; } = Media.Word;
    public LocalizedText Title { get; set; } = new();
    public LocalizedText Hint { get; set; } = new();
    public Card BaseCard { get; set; } = null!;
    public List<Card> Cards { get; } = new();

    /// <summary>Palavra e imagem, ou só a imagem.</summary>
    public bool UsesImages => Kind is Media.Image or Media.Icon;

    /// <summary>A palavra aparece na carta. Com imagem, ela fica em cima e o desenho embaixo.</summary>
    public bool ShowsWord => true;
}
