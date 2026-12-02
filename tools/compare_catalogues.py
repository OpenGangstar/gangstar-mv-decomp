"""Attach committed catalogue status to an existing ARM comparison report."""

import argparse
import ast
import csv
import io
import json
import subprocess
from collections import Counter, defaultdict
from pathlib import Path

from .project import digest


def git(repo, *args):
    return subprocess.run(
        ["git", "-C", str(repo), *args], capture_output=True, check=True,
    ).stdout


def snapshot(repo, revision, layout, sha256):
    commit = git(repo, "rev-parse", "--verify", "--end-of-options",
                 f"{revision}^{{commit}}").decode("ascii").strip()
    if layout == "span":
        config = json.loads(git(repo, "show", f"{commit}:config/android-arm.json"))
        pinned = config["retail_sha256"]
    else:
        # The legacy project pins its retail hash in Python. Read the
        # literal from the committed blob without importing its tools.
        tree = ast.parse(git(repo, "show", f"{commit}:tools/project.py"))
        pins = [node.value for node in tree.body if isinstance(node, ast.Assign)
                and any(isinstance(t, ast.Name) and t.id == "BASE_LIB_SHA256"
                        for t in node.targets)]
        if len(pins) != 1 or not isinstance(pins[0], ast.Constant):
            raise ValueError("expected one literal legacy retail SHA-256")
        pinned = pins[0].value
    if pinned != sha256:
        raise ValueError(f"{repo}: report binary does not match {commit}'s retail pin")
    blob = git(repo, "show", f"{commit}:config/functions.tsv")
    rows = csv.DictReader((line for line in io.StringIO(blob.decode("utf-8"))
                           if not line.startswith("#")), delimiter="\t")
    return {"commit": commit, "catalogue_sha256": digest(blob), "layout": layout}, rows


def join(functions, rows, layout):
    index = defaultdict(set)
    for row in rows:
        address, size = int(row["address"], 0), int(row["size"], 0)
        if layout == "span":
            key = int(row["section_index"]), address, size, row["isa"]
            path = row["source_path"]
        else:
            key = address, size, row["symbol"]
            path = row["source_file"]
        index[key].add((row["origin"], row["status"], path))

    for function in functions:
        address, size = function["address"], function["size"]
        if layout == "span":
            key = function["section"], address & ~1, size, function["isa"]
            evidence = index.get(key, set())
        else:
            evidence = set().union(*(index.get((address, size, symbol), set())
                                     for symbol in function["symbols"]))
        # Keep conflicting aliases visible and never pick a winning status.
        statuses = {item[1] for item in evidence}
        status = next(iter(statuses)) if len(statuses) == 1 else None
        yield {
            "catalogue_status": status,
            "evidence": [{"origin": origin, "status": label, "path": path or None}
                         for origin, label, path in sorted(evidence)],
        }


def counts(entries):
    return dict(Counter(row["catalogue_status"] or
                        ("conflicting" if row["evidence"] else "absent") for row in entries))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    for side in ("source", "target"):
        parser.add_argument(f"--{side}-repo", type=Path, required=True)
        parser.add_argument(f"--{side}-layout", choices=("span", "legacy"), required=True)
        parser.add_argument(f"--{side}-revision", default="HEAD")
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    try:
        blob = args.report.read_bytes()
        report = json.loads(blob)
        if report.get("schema_version") not in (1, 2):
            raise ValueError("unsupported ARM comparison report version")
        output = {"schema_version": 1, "comparison_sha256": digest(blob)}
        for side in ("source", "target"):
            meta, rows = snapshot(
                getattr(args, f"{side}_repo"), getattr(args, f"{side}_revision"),
                getattr(args, f"{side}_layout"), report[side]["sha256"],
            )
            entries = list(join(report[f"{side}_functions"], rows, meta["layout"]))
            output[side] = {**meta, "summary": counts(entries), "functions": entries}
        args.output.parent.mkdir(parents=True, exist_ok=True)
        with args.output.open("x", encoding="utf-8", newline="\n") as handle:
            json.dump(output, handle, separators=(",", ":"))
            handle.write("\n")
    except (KeyError, ValueError, OSError, SyntaxError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"error: {error}\n")
    for side in ("source", "target"):
        print(f"{side}: {output[side]['summary']}")


if __name__ == "__main__":
    main()
