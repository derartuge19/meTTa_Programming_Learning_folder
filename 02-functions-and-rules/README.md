# Module 02 — Functions and Rules

## Purpose

Learn how MeTTa defines behavior with equality rules (`=`), matches patterns, handles multiple rules, and writes recursion safely.

## The meaning of `=`

In MeTTa, `=` does **not** mean Python assignment.

```metta
(= (double $x) (* $x 2))
```

Read it as:

> `(double $x)` **can be reduced to** `(* $x 2)`

Left side = pattern to recognize.  
Right side = replacement body.

## Important syntax

| Syntax | Meaning |
|--------|---------|
| `(= (f $x) body)` | Define a reduction rule |
| `$x` | Variable in a pattern |
| `(if cond then else)` | Built-in conditional |
| Multiple `(= (f ...) ...)` | Several possible reductions |

## Files

| File | Topic |
|------|-------|
| `basic-functions.metta` | Simple equality rules |
| `pattern-matching.metta` | Structured patterns |
| `multiple-rules.metta` | Several rules for one name |
| `recursion.metta` | Numeric recursion (`fact`, `pow2`, `fib`) |
| `list-recursion.metta` | Recursion over Cons/Nil lists |
| `let-and-chain.metta` | Temporary bindings with `let` / `chain` |
| `case-expressions.metta` | Branching with `case` |
| `function-composition.metta` | Combining functions |

## Common mistakes

1. Using overlapping base and recursive patterns like `(= (fact 0) 1)` and `(= (fact $n) ...)` without a guard — this can loop forever in Hyperon 0.2.x.
2. Prefer `(= (fact $n) (if (> $n 0) ... 1))` for numeric recursion.
3. Expecting only one result when several rules match (nondeterminism).

## Exercises overview

Each `.metta` file ends with easy → medium → challenge exercises.
