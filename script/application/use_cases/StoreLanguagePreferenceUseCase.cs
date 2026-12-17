using Loom.Domain;

namespace Loom.Application;

/// <summary>Grava o par se os dois idiomas forem diferentes. Devolve false sem gravar quando não forem.</summary>
public sealed class StoreLanguagePreferenceUseCase
{
    private readonly PlayerRepository _player;

    public StoreLanguagePreferenceUseCase(PlayerRepository player) => _player = player;

    public bool Execute(string known, string learning)
    {
        if (!LanguagePreference.IsValidPair(known, learning))
            return false;
        _player.SaveLanguage(known, learning);
        return true;
    }
}
