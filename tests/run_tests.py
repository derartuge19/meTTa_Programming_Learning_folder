"""
Simple test runner for the MeTTa learning repository.

Run from repo root (venv active):
  python tests\\run_tests.py
"""

from __future__ import annotations

import subprocess
import sys
from pathlib import Path

from hyperon import MeTTa

ROOT = Path(__file__).resolve().parents[1]


def run_metta_file(rel_path: str) -> tuple[bool, str]:
    path = ROOT / rel_path
    if not path.exists():
        return False, f"missing file: {rel_path}"
    try:
        proc = subprocess.run(
            [sys.executable, "-m", "hyperon", str(path)],
            capture_output=True,
            text=True,
            timeout=30,
            cwd=str(ROOT),
        )
        # Prefer metta-py if available via PATH scripts
    except Exception:
        proc = None

    # Use MeTTa().run on file text for reliable Windows testing
    code = path.read_text(encoding="utf-8")
    try:
        metta = MeTTa()
        result = metta.run(code)
        return True, f"ok results={len(result)}"
    except Exception as exc:  # noqa: BLE001 - show any runtime failure
        return False, f"error: {exc}"


def check_snippet(name: str, code: str, pred) -> tuple[bool, str]:
    try:
        metta = MeTTa()
        result = metta.run(code)
        if pred(result):
            return True, f"{name}: {result}"
        return False, f"{name}: unexpected {result}"
    except Exception as exc:  # noqa: BLE001
        return False, f"{name}: error {exc}"


def main() -> int:
    print("MeTTa Learning Repository — Test Runner")
    print(f"Root: {ROOT}")
    print("-" * 60)

    results: list[tuple[str, bool, str]] = []

    # Core semantic checks (verified expectations)
    semantic_tests = [
        (
            "arithmetic",
            "!(+ 5 3)",
            lambda r: r == [[8]] or (r and r[0] and str(r[0][0]) == "8"),
        ),
        (
            "square-rule",
            "(= (square $x) (* $x $x))\n!(square 3)",
            lambda r: r and str(r[0][0]) == "9",
        ),
        (
            "fact-recursion",
            "(= (fact $n) (if (> $n 0) (* $n (fact (- $n 1))) 1))\n!(fact 5)",
            lambda r: r and str(r[0][0]) == "120",
        ),
        (
            "match-query",
            "(Parent Tom Bob)\n(Parent Tom Liz)\n!(match &self (Parent Tom $x) $x)",
            lambda r: r and {str(x) for x in r[0]} == {"Bob", "Liz"},
        ),
        (
            "boolean-and",
            "!(and True False)",
            lambda r: r and str(r[0][0]) == "False",
        ),
        (
            "collapse-coin",
            "(= (coin) Heads)\n(= (coin) Tails)\n!(collapse (coin))",
            lambda r: r and set(str(r[0][0]).strip("()").split()) == {"Heads", "Tails"},
        ),
        (
            "fib-recursion",
            "(= (fib $n) (if (< $n 2) $n (+ (fib (- $n 1)) (fib (- $n 2)))))\n!(fib 6)",
            lambda r: r and str(r[0][0]) == "8",
        ),
        (
            "list-sum",
            """(= (head (Cons $h $t)) $h)
(= (tail (Cons $h $t)) $t)
(= (sum-list $xs) (if (== $xs Nil) 0 (+ (head $xs) (sum-list (tail $xs)))))
!(sum-list (Cons 1 (Cons 2 (Cons 3 Nil))))""",
            lambda r: r and str(r[0][0]) == "6",
        ),
        (
            "ancestor-query",
            """(Parent A B)
(Parent B C)
(= (ancestor $a $d) (match &self (Parent $a $d) True))
(= (ancestor $a $d) (match &self (Parent $a $m) (if (ancestor $m $d) True (empty))))
!(ancestor A C)""",
            lambda r: r and str(r[0][0]) == "True",
        ),
    ]

    for name, code, pred in semantic_tests:
        ok, detail = check_snippet(name, code, pred)
        results.append((name, ok, detail))

    # File smoke tests
    files = [
        "01-fundamentals/arithmetic.metta",
        "02-functions-and-rules/recursion.metta",
        "02-functions-and-rules/list-recursion.metta",
        "02-functions-and-rules/let-and-chain.metta",
        "02-functions-and-rules/case-expressions.metta",
        "03-knowledge-representation/recursive-queries.metta",
        "03-knowledge-representation/university-knowledge-base.metta",
        "04-logic-and-reasoning/reasoning-system.metta",
        "05-types-and-data-structures/lists.metta",
        "06-advanced-concepts/nondeterminism.metta",
        "07-practical-projects/family-knowledge-system/family.metta",
        "07-practical-projects/university-reasoning-system/university.metta",
        "07-practical-projects/rule-based-expert-system/expert-system.metta",
        "07-practical-projects/simple-recommendation-system/recommendation.metta",
    ]

    for rel in files:
        ok, detail = run_metta_file(rel)
        results.append((rel, ok, detail))

    # Python integration smoke tests
    for rel in [
        "06-advanced-concepts/python-integration/run_metta_from_python.py",
        "06-advanced-concepts/python-integration/practical_integration.py",
    ]:
        path = ROOT / rel
        try:
            proc = subprocess.run(
                [sys.executable, str(path)],
                capture_output=True,
                text=True,
                timeout=30,
                cwd=str(ROOT),
            )
            ok = proc.returncode == 0
            detail = (proc.stdout.strip() or proc.stderr.strip())[:200]
            results.append((rel, ok, detail if ok else f"exit={proc.returncode} {detail}"))
        except Exception as exc:  # noqa: BLE001
            results.append((rel, False, str(exc)))

    passed = 0
    failed = 0
    for name, ok, detail in results:
        status = "PASS" if ok else "FAIL"
        print(f"[{status}] {name}")
        print(f"       {detail}")
        if ok:
            passed += 1
        else:
            failed += 1

    print("-" * 60)
    print(f"Passed: {passed}  Failed: {failed}  Total: {passed + failed}")
    return 0 if failed == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main())
