"""Rebuild the offline experiment from the model and the book record."""
from html import escape
import json

from models import ROOT, generate


def render(book, grid):
    git = book["repository"]
    date = str(book["year"])
    if book["status"] == "Forthcoming":
        date = "Forthcoming " + (book["due"] or date)
    substitutions = {
        "TOPIC": book["topic"],
        "QUESTION": book["question"],
        "NAME": book["name"],
        "PUB": book["publisher"],
        "NUM": book["lab_id"],
        "DATE": date,
        "GIT": git,
        "URL": book["url"],
        "CREDIT": " · ".join([book["role"], *book["people"]]),
        "DESC": book["description"],
        "STUDY": book["study"],
        "EXERCISES": git + "/blob/master/EXERCISES.md",
        "SRC": git + "/blob/master/lab.py",
        "ISBN": book["isbn"],
        "SLUG": book["slug"],
    }
    page = (ROOT / "tools" / "page.tpl").read_text(encoding="utf-8")
    for key, value in substitutions.items():
        page = page.replace(f"@@{key}@@", escape(value))
    data = json.dumps(grid, ensure_ascii=False, separators=(",", ":"), allow_nan=False)
    page = page.replace("@@DATA@@", data.replace("<", r"\u003c"))
    if "@@" in page:
        raise ValueError("Unresolved field in the page template")
    return page


if __name__ == "__main__":
    book = json.loads((ROOT / "book.json").read_text(encoding="utf-8"))
    grid = generate()
    (ROOT / "index.html").write_text(render(book, grid), encoding="utf-8")
    print(f"Built index.html from {len(grid['table'])} settings.")
