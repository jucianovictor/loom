using Godot;
using Loom.Application;

namespace Loom.Infrastructure;

/// <summary>Gera data/loom.db a partir de data/sql, em ordem alfabética. Só no editor.</summary>
public static class DatabaseBuilder
{
    private const string SqlDir = "res://data/sql";
    private const string BuildPath = "res://data/loom.build.db";

    public static void RebuildIfStale()
    {
        var sources = SqlFiles();
        if (sources.Count == 0)
            return;
        if (Godot.FileAccess.FileExists(SqliteDatabase.ContentPath))
        {
            var builtAt = Godot.FileAccess.GetModifiedTime(SqliteDatabase.ContentPath);
            var stale = false;
            foreach (var path in sources)
            {
                if (Godot.FileAccess.GetModifiedTime(path) > builtAt)
                    stale = true;
            }
            if (!stale)
                return;
        }
        Build();
    }

    public static bool Build()
    {
        Remove(BuildPath);
        var database = SqliteDatabase.Open(BuildPath, false);
        if (database == null)
            return false;
        var built = RunSources(database);
        database.Close();
        if (!built)
        {
            Remove(BuildPath);
            GD.PushError("DatabaseBuilder: banco não atualizado; corrija o SQL acima.");
            return false;
        }

        Remove(SqliteDatabase.ContentPath);
        var error = DirAccess.RenameAbsolute(
            ProjectSettings.GlobalizePath(BuildPath),
            ProjectSettings.GlobalizePath(SqliteDatabase.ContentPath));
        if (error != Error.Ok)
        {
            GD.PushError($"DatabaseBuilder: não foi possível gravar {SqliteDatabase.ContentPath} (erro {error}).");
            return false;
        }
        GD.Print($"DatabaseBuilder: {SqliteDatabase.ContentPath} gerado a partir de {SqlDir}.");
        return true;
    }

    private static bool RunSources(SqliteDatabase database)
    {
        if (!database.Execute("BEGIN"))
            return false;
        foreach (var path in SqlFiles())
        {
            foreach (var statement in Statements(Godot.FileAccess.GetFileAsString(path)))
            {
                if (database.Execute(statement))
                    continue;
                GD.PushError($"DatabaseBuilder: erro em {path}.");
                return false;
            }
        }
        var problems = new CheckCatalogUseCase(new SqliteDeckRepository(database)).Execute();
        foreach (var problem in problems)
            GD.PushError($"DatabaseBuilder: {problem}");
        if (problems.Count > 0)
            return false;
        return database.Execute("COMMIT");
    }

    private static List<string> SqlFiles()
    {
        var files = new List<string>();
        foreach (var fileName in DirAccess.GetFilesAt(SqlDir))
        {
            if (fileName.GetExtension() == "sql")
                files.Add(SqlDir.PathJoin(fileName));
        }
        files.Sort(StringComparer.Ordinal);
        return files;
    }

    private static List<string> Statements(string sql)
    {
        var statements = new List<string>();
        var current = "";
        foreach (var line in sql.Split('\n'))
        {
            var content = line.StripEdges();
            if (content.Length == 0 || content.StartsWith("--"))
                continue;
            current += content + "\n";
            if (!content.EndsWith(";"))
                continue;
            statements.Add(current);
            current = "";
        }
        if (current.Length > 0)
            statements.Add(current);
        return statements;
    }

    private static void Remove(string path)
    {
        if (Godot.FileAccess.FileExists(path))
            DirAccess.RemoveAbsolute(ProjectSettings.GlobalizePath(path));
    }
}
