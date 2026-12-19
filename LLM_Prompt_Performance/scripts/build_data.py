"""Parse SQL Server scripts in the repo into dashboard/data.json and dashboard/data.js."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = ROOT / "dashboard"


def split_sql_values(raw: str) -> list[object]:
    """Split a single SQL tuple body into Python primitives."""
    values: list[object] = []
    i = 0
    n = len(raw)
    while i < n:
        while i < n and raw[i] in " \t\r\n,":
            i += 1
        if i >= n:
            break
        if raw[i] == "'":
            i += 1
            chars: list[str] = []
            while i < n:
                if raw[i] == "'" and i + 1 < n and raw[i + 1] == "'":
                    chars.append("'")
                    i += 2
                elif raw[i] == "'":
                    i += 1
                    break
                else:
                    chars.append(raw[i])
                    i += 1
            values.append("".join(chars))
        else:
            start = i
            while i < n and raw[i] != ",":
                i += 1
            token = raw[start:i].strip()
            if token.upper() == "NULL":
                values.append(None)
            elif re.fullmatch(r"-?\d+", token):
                values.append(int(token))
            elif re.fullmatch(r"-?\d+\.\d+", token):
                values.append(float(token))
            else:
                values.append(token)
    return values


def parse_inserts(sql_text: str) -> dict[str, list[dict[str, object]]]:
    tables: dict[str, list[dict[str, object]]] = {}
    insert_re = re.compile(
        r"INSERT\s+INTO\s+(\w+)\s*\(([^)]+)\)\s*VALUES\s*(.*?);",
        re.IGNORECASE | re.DOTALL,
    )
    tuple_re = re.compile(r"\(([^()]*(?:'[^']*(?:''[^']*)*'[^()]*)*)\)")

    for match in insert_re.finditer(sql_text):
        table = match.group(1)
        cols = [c.strip() for c in match.group(2).split(",")]
        body = match.group(3)
        rows = tables.setdefault(table, [])
        for tmatch in tuple_re.finditer(body):
            vals = split_sql_values(tmatch.group(1))
            if len(vals) != len(cols):
                raise ValueError(f"Column mismatch in {table}: {cols} vs {vals}")
            rows.append(dict(zip(cols, vals)))
    return tables


def parse_views(sql_text: str) -> list[dict[str, str]]:
    views = []
    pattern = re.compile(
        r"--\s*View\s*\d+\s*[–-]\s*([^\r\n]+)\s*CREATE\s+VIEW\s+(\w+)\s+AS\s*(.*?)(?=--\s*Verify the View)",
        re.IGNORECASE | re.DOTALL,
    )
    for m in pattern.finditer(sql_text):
        views.append(
            {
                "title": m.group(1).strip(),
                "name": m.group(2).strip(),
                "sql": m.group(3).strip(),
            }
        )
    return views


def parse_objects(sql_text: str, kind: str) -> list[dict[str, str]]:
    items = []
    delimiter = r";" if "INDEX" in kind.upper() else r"\bGO\b"
    pattern = re.compile(
        rf"CREATE\s+{kind}\s+(\w+)(.*?)(?={delimiter}|\Z)",
        re.IGNORECASE | re.DOTALL,
    )
    for m in pattern.finditer(sql_text):
        name = m.group(1).strip()
        suffix = ";" if "INDEX" in kind.upper() else ""
        sql_body = f"CREATE {kind} {name}{m.group(2)}{suffix}".strip()
        # Extract short comment preceding CREATE if available
        prefix = sql_text[max(0, m.start() - 400) : m.start()]
        desc_match = re.findall(r"--\s*(.+)", prefix)
        desc = ""
        for line in reversed(desc_match):
            clean = line.strip(" -=*")
            if clean and not clean.lower().startswith(("example", "test", "verify")):
                desc = clean
                break
        items.append({"name": name, "description": desc, "sql": sql_body})
    return items


def parse_queries(sql_text: str) -> list[dict[str, object]]:
    queries = []
    pattern = re.compile(
        r"--\s*(\d{2})\.\s*([^\r\n]+)\s*(.*?)(?=--\s*={10,}|--\s*\d{2}\.|\Z)",
        re.DOTALL,
    )
    for m in pattern.finditer(sql_text):
        num = int(m.group(1))
        title = m.group(2).strip().rstrip(".")
        body = m.group(3).strip()
        if not body:
            continue
        queries.append({"id": num, "title": title, "sql": body})
    return queries


def main() -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    inserts_sql = (ROOT / "02_Values_Insertion.sql").read_text(encoding="utf-8")
    tables = parse_inserts(inserts_sql)

    views = parse_views((ROOT / "04_Views.sql").read_text(encoding="utf-8"))
    procedures = parse_objects(
        (ROOT / "05_Stored_Procedure.sql").read_text(encoding="utf-8"), "PROCEDURE"
    )
    functions = parse_objects(
        (ROOT / "06_Functions.sql").read_text(encoding="utf-8"), "FUNCTION"
    )
    triggers = parse_objects(
        (ROOT / "07_Triggers.sql").read_text(encoding="utf-8"), "TRIGGER"
    )
    indexes = parse_objects(
        (ROOT / "08_Indexes.sql").read_text(encoding="utf-8"), "NONCLUSTERED INDEX"
    )
    queries = parse_queries((ROOT / "09_Analytical_Queries.sql").read_text(encoding="utf-8"))

    schema = [
        {"table": "Users", "pk": "UserID", "fks": [], "columns": ["UserID", "UserName", "Email", "UserRole", "JoinDate"]},
        {"table": "AI_Models", "pk": "ModelID", "fks": [], "columns": ["ModelID", "ModelName", "Provider", "CostPer1KTokens", "MaxContextTokens"]},
        {"table": "Prompt_Categories", "pk": "CategoryID", "fks": [], "columns": ["CategoryID", "CategoryName"]},
        {"table": "Sessions", "pk": "SessionID", "fks": ["Users.UserID"], "columns": ["SessionID", "UserID", "SessionStart", "SessionEnd", "DeviceType"]},
        {"table": "Prompts", "pk": "PromptID", "fks": ["Sessions.SessionID", "Users.UserID", "AI_Models.ModelID", "Prompt_Categories.CategoryID"], "columns": ["PromptID", "SessionID", "UserID", "ModelID", "CategoryID", "PromptText", "CreatedAt"]},
        {"table": "Responses", "pk": "ResponseID", "fks": ["Prompts.PromptID"], "columns": ["ResponseID", "PromptID", "ResponseText", "GeneratedAt"]},
        {"table": "Performance_Metrics", "pk": "MetricID", "fks": ["Responses.ResponseID"], "columns": ["MetricID", "ResponseID", "LatencyMs", "InputTokens", "OutputTokens", "TotalTokens", "EstimatedCost", "ProcessingTimeSec"]},
        {"table": "Ratings", "pk": "RatingID", "fks": ["Responses.ResponseID", "Users.UserID"], "columns": ["RatingID", "ResponseID", "UserID", "RatingValue", "Feedback", "RatedAt"]},
        {"table": "Tags", "pk": "TagID", "fks": [], "columns": ["TagID", "TagName"]},
        {"table": "Prompt_Tags", "pk": "PromptID, TagID", "fks": ["Prompts.PromptID", "Tags.TagID"], "columns": ["PromptID", "TagID"]},
    ]

    payload = {
        "meta": {
            "project": "LLM Prompt Performance Analytics",
            "author": "Sweta Das",
            "credential": "MCA Graduate",
            "engine": "Microsoft SQL Server 2022 (T-SQL)",
            "database": "LLM_Prompt_Performance_Analytics",
            "sourceFiles": [
                "01_Database_and_Table_Creation.sql",
                "02_Values_Insertion.sql",
                "03_DML_Operations.sql",
                "04_Views.sql",
                "05_Stored_Procedure.sql",
                "06_Functions.sql",
                "07_Triggers.sql",
                "08_Indexes.sql",
                "09_Analytical_Queries.sql",
            ],
        },
        "tables": tables,
        "schema": schema,
        "objects": {
            "views": views,
            "procedures": procedures,
            "functions": functions,
            "triggers": triggers,
            "indexes": indexes,
            "queries": queries,
        },
    }

    json_text = json.dumps(payload, indent=2, ensure_ascii=False)
    (OUT_DIR / "data.json").write_text(json_text, encoding="utf-8")
    (OUT_DIR / "data.js").write_text(f"window.LLM_DATA = {json_text};\n", encoding="utf-8")

    print("Parsed tables:")
    for k, v in tables.items():
        print(f"  {k}: {len(v)} rows")
    print("Parsed SQL objects:")
    for k, v in payload["objects"].items():
        print(f"  {k}: {len(v)}")


if __name__ == "__main__":
    main()
