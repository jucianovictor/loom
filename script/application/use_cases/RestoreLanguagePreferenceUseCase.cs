using Loom.Domain;

namespace Loom.Application;

/// <summary>Último par de idiomas ainda válido entre os idiomas disponíveis.</summary>
public sealed class RestoreLanguagePreferenceUseCase
{
    private readonly PlayerRepository _player;

    public RestoreLanguagePreferenceUseCase(PlayerRepository player) => _player = player;

    public LanguagePreference Execute(IReadOnlyList<string> available) => _player.LoadLanguage(available);
}
