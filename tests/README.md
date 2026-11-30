# Testing Procedure

## Goal

Verify that executable examples run on the installed Hyperon runtime.

## Quick command

```bat
.venv\Scripts\activate
python tests\run_tests.py
```

## What the runner does

1. Loads selected `.metta` files and Python demos
2. Executes them with Hyperon / Python
3. Prints PASS/FAIL with a short note
4. Exits with non-zero status if any test fails

## Manual testing template

For any file you study:

| Field | Example |
|-------|---------|
| File name | `01-fundamentals\arithmetic.metta` |
| Command | `metta-py 01-fundamentals\arithmetic.metta` |
| Expected output | includes `8` for `!(+ 5 3)` |
| Actual result | (paste) |
| Passed? | Yes / No |

## Policy

- Do not mark an example complete if it fails
- Investigate and fix failing examples
- Document known limitations in the final summary / learning notes
