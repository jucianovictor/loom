namespace Loom.Presentation;

/// <summary>Substitui %s e %d na ordem, como o operador % do GDScript.</summary>
public static class TextFormat
{
    public static string Apply(string template, params object[] args)
    {
        var result = template;
        foreach (var arg in args)
        {
            var text = result.IndexOf("%s", StringComparison.Ordinal);
            var number = result.IndexOf("%d", StringComparison.Ordinal);
            var at = text < 0 ? number : number < 0 ? text : Math.Min(text, number);
            if (at < 0)
                break;
            result = string.Concat(result.AsSpan(0, at), arg.ToString(), result.AsSpan(at + 2));
        }
        return result;
    }
}
