namespace Loom.Domain;

/// <summary>Pilha do tabuleiro. O topo é o último elemento.</summary>
public sealed class Pile
{
    public enum Kind { Stock, Waste, Foundation, Column }

    public Kind Type { get; }
    public int Index { get; }
    public List<Card> Cards { get; set; } = new();
    public int FaceDownCount { get; set; }

    public Pile(Kind type, int index = 0)
    {
        Type = type;
        Index = index;
    }

    public bool IsEmpty => Cards.Count == 0;

    public Card? Top => Cards.Count == 0 ? null : Cards[^1];

    public bool IsFaceUp(int cardIndex) => Type switch
    {
        Kind.Stock => false,
        Kind.Column => cardIndex >= FaceDownCount,
        _ => true,
    };
}
