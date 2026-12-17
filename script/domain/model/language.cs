namespace Loom.Domain;

/// <summary>Idioma disponível no jogo. O código é o do banco, por exemplo "pt_br".</summary>
public sealed class Language
{
    public string Code { get; set; } = "";
    public string NativeName { get; set; } = "";
}

/// <summary>Par escolhido pelo jogador. Os dois códigos precisam ser diferentes.</summary>
public sealed class LanguagePreference
{
    public string Known { get; set; } = "";
    public string Learning { get; set; } = "";

    public static bool IsValidPair(string known, string learning) =>
        known.Length > 0 && learning.Length > 0 && known != learning;
}
