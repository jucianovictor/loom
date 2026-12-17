using Godot;

namespace Loom.Infrastructure;

/// <summary>Único tipo que fala com a classe SQLite do godot-sqlite.</summary>
public sealed class SqliteDatabase
{
    public const string ContentPath = "res://data/loom.db";
    public const string UserPath = "user://loom_user.db";

    private GodotObject? _connection;

    public static SqliteDatabase? OpenContent() => Open(ContentPath, true);

    public static SqliteDatabase? OpenUser() => Open(UserPath, false);

    public static SqliteDatabase? Open(string path, bool readOnly)
    {
        var database = new SqliteDatabase();
        return database.TryOpen(path, readOnly) ? database : null;
    }

    public bool TryOpen(string path, bool readOnly)
    {
        Close();
        var created = ClassDB.Instantiate("SQLite");
        if (created.VariantType == Variant.Type.Nil)
        {
            GD.PushError("SqliteDatabase: a extensão godot-sqlite não está carregada.");
            return false;
        }
        _connection = created.AsGodotObject();
        _connection.Set("path", path);
        _connection.Set("read_only", readOnly);
        _connection.Set("foreign_keys", true);
        _connection.Set("verbosity_level", 0);
        if (!_connection.Call("open_db").AsBool())
        {
            GD.PushError($"SqliteDatabase: não foi possível abrir {path}: {_connection.Get("error_message").AsString()}");
            _connection = null;
            return false;
        }
        return true;
    }

    public void Close()
    {
        if (_connection == null)
            return;
        _connection.Call("close_db");
        _connection = null;
    }

    public List<Godot.Collections.Dictionary> Select(string sql, params Variant[] bindings)
    {
        var rows = new List<Godot.Collections.Dictionary>();
        if (!Run(sql, bindings))
            return rows;
        foreach (var row in _connection!.Get("query_result").AsGodotArray())
            rows.Add(row.AsGodotDictionary());
        return rows;
    }

    public bool Execute(string sql, params Variant[] bindings) => Run(sql, bindings);

    private bool Run(string sql, Variant[] bindings)
    {
        if (_connection == null)
        {
            GD.PushError("SqliteDatabase: consulta em um banco fechado.");
            return false;
        }
        var bound = new Godot.Collections.Array();
        foreach (var binding in bindings)
            bound.Add(binding);
        if (!_connection.Call("query_with_bindings", sql, bound).AsBool())
        {
            GD.PushError($"SqliteDatabase: {_connection.Get("error_message").AsString()}\n{sql}");
            return false;
        }
        return true;
    }

    public static string Text(Variant value) =>
        value.VariantType == Variant.Type.Nil ? "" : value.AsString();

    public static int Number(Variant value) =>
        value.VariantType == Variant.Type.Nil ? 0 : (int)value.AsInt64();
}
