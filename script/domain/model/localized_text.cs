namespace Loom.Domain;

/// <summary>O mesmo texto em vários idiomas: código -&gt; texto.</summary>
public sealed class LocalizedText
{
    private readonly Dictionary<string, string> _texts = new();

    public void Set(string language, string text)
    {
        if (text.Length > 0)
            _texts[language] = text;
    }

    public bool Has(string language) => _texts.ContainsKey(language);

    public string In(string language) => _texts.TryGetValue(language, out var text) ? text : "";

    public IReadOnlyList<string> MissingIn(IReadOnlyList<string> languages)
    {
        var missing = new List<string>();
        foreach (var language in languages)
        {
            if (!_texts.ContainsKey(language))
                missing.Add(language);
        }
        return missing;
    }
}
