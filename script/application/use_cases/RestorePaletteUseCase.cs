using Loom.Domain;

namespace Loom.Application;

/// <summary>Cores que o jogador alterou, no formato html sem cerquilha.</summary>
public sealed class RestorePaletteUseCase
{
    private readonly PlayerRepository _player;

    public RestorePaletteUseCase(PlayerRepository player) => _player = player;

    public IReadOnlyDictionary<string, string> Execute() => _player.LoadPalette();
}
