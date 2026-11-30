# Python Integration with Hyperon

## Why integrate Python and MeTTa?

- Use Python for I/O, files, APIs, and tooling
- Use MeTTa for symbolic knowledge and rule-based reasoning
- Build hybrid systems where each language does what it does best

## Core API (Hyperon 0.2.10)

```python
from hyperon import MeTTa

metta = MeTTa()
result = metta.run("!(+ 5 3)")
print(result)  # [[8]]
```

Notes:

- `MeTTa()` creates a runner with its own space
- `run(code)` executes MeTTa code and returns results of `!` expressions
- Each `!` result is itself a list (nondeterminism)
- State persists across multiple `run` calls on the same instance

## Files

| File | Purpose |
|------|---------|
| `run_metta_from_python.py` | Basic run + knowledge query |
| `practical_integration.py` | Tiny hybrid demo |

## How to run

```bat
.venv\Scripts\activate
python 06-advanced-concepts\python-integration\run_metta_from_python.py
python 06-advanced-concepts\python-integration\practical_integration.py
```
