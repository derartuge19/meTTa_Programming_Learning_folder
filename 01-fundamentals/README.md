# Module 01 — MeTTa Fundamentals

## What is MeTTa?

MeTTa (Meta Type Talk) is a programming language for **symbolic AI**. It is designed to represent knowledge as atoms and to transform that knowledge with rules.

MeTTa is part of the **OpenCog Hyperon** project. Hyperon is the runtime that executes MeTTa programs.

## Why MeTTa exists

Conventional languages (Python, Java, C#) focus on steps: assign variables, loop, call functions.

MeTTa focuses on:

- storing knowledge as structured atoms
- matching patterns
- reducing expressions with equality rules
- supporting nondeterministic results (more than one answer)

That style fits knowledge graphs, reasoning systems, and cognitive architectures.

## MeTTa vs conventional languages

| Idea | Conventional language | MeTTa |
|------|------------------------|-------|
| Basic unit | Value / object | Atom |
| Program style | Statements and control flow | Expressions and reductions |
| Function definition | `def f(x): ...` | `(= (f $x) ...)` |
| Knowledge store | Databases / dicts | AtomSpace / Spaces |
| Multiple answers | Usually one return value | Nondeterminism is normal |

## Purpose of this module

Learn the smallest building blocks before writing rules or knowledge bases.

## Important terminology

- **Atom** — the basic piece of MeTTa data/code
- **Symbol** — a named atom such as `Bob` or `Parent`
- **Variable** — a placeholder such as `$x`
- **Expression** — atoms grouped in parentheses: `(Parent Tom Bob)`
- **Grounded atom** — an atom linked to host-language behavior (for example arithmetic `+`)
- **Evaluation / reduction** — transforming an expression using rules
- **Prefix notation** — operator comes first: `(+ 5 3)`

## Files in this module

| File | Topic |
|------|-------|
| `atoms.metta` | What atoms are |
| `symbols-and-variables.metta` | Symbols and `$variables` |
| `expressions.metta` | Nested expressions |
| `evaluation.metta` | `!` and reduction |
| `arithmetic.metta` | Numeric grounded operations |

## How to run

```bat
.venv\Scripts\activate
metta-py 01-fundamentals\atoms.metta
metta-py 01-fundamentals\arithmetic.metta
```

## Common mistakes

1. Forgetting `!` — without `!`, an expression is usually only added to the space, not printed as a result.
2. Writing infix math — use `(+ 5 3)`, not `5 + 3`.
3. Confusing symbols and strings — `Bob` is a symbol atom, not a Python string.
4. Expecting statements — MeTTa is expression-oriented.

## Exercises

1. **Easy:** Change `!(+ 5 3)` to add three numbers.
2. **Medium:** Write an expression that subtracts, then multiplies.
3. **Challenge:** Explain in your own words why `(+ 5 3)` is an expression atom before evaluation and a number after evaluation.
