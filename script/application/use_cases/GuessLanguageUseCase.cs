namespace Loom.Application;

/// <summary>Idioma disponível mais próximo do locale do sistema.</summary>
public sealed class GuessLanguageUseCase
{
    public string Execute(string systemLocale, IReadOnlyList<string> codes)
    {
        if (codes.Count == 0)
            return "";
        var system = systemLocale.ToLowerInvariant();
        if (codes.Contains(system))
            return system;
        var slash = system.IndexOf('_');
        var localeBase = slash < 0 ? system : system[..slash];
        foreach (var code in codes)
        {
            var codeBase = code.Split('_')[0];
            if (codeBase == localeBase)
                return code;
        }
        return codes[0];
    }
}
