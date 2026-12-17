using Loom.Domain;

namespace Loom.Application;

/// <summary>Grava só as cores diferentes do padrão.</summary>
public sealed class StorePaletteUseCase
{
    private readonly PlayerRepository _player;

    public StorePaletteUseCase(PlayerRepository player) => _player = player;

    public void Execute(IReadOnlyDictionary<string, string> current, IReadOnlyDictionary<string, string> defaults)
    {
        var changed = new Dictionary<string, string>();
        foreach (var (role, color) in current)
        {
            if (!defaults.TryGetValue(role, out var standard) || standard != color)
                changed[role] = color;
        }
        _player.SavePalette(changed);
    }
}
