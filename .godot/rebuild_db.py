import sqlite3
from pathlib import Path

root = Path(r"C:\Users\jucia\Documents\projects-local\loom\data")
build = root / "loom.build.db"
target = root / "loom.db"
if build.exists():
    build.unlink()

connection = sqlite3.connect(build)
connection.execute("PRAGMA foreign_keys = ON")
for path in sorted((root / "sql").glob("*.sql")):
    current = ""
    for raw in path.read_text(encoding="utf-8").splitlines():
        content = raw.strip()
        if not content or content.startswith("--"):
            continue
        current += content + "\n"
        if content.endswith(";"):
            connection.execute(current)
            current = ""
    if current.strip():
        raise SystemExit(f"instrução sem ';' em {path.name}")
    print("ok", path.name)

row = connection.execute(
    """
    SELECT
        (SELECT COUNT(*) FROM decks),
        (SELECT COUNT(DISTINCT deck_id) FROM categories WHERE media IN ('image', 'icon'))
    """
).fetchone()
share = row[1] / row[0]
print(f"catalogo {row[1]} ilustrados de {row[0]} ({share * 100:.1f}%)")
if not (0.20 <= share <= 0.30):
    raise SystemExit("fora da faixa 20-30%")
connection.commit()
connection.close()
if target.exists():
    target.unlink()
build.replace(target)
print("banco", target)
