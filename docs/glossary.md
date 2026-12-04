# Glossary

## MeTTa
Meta Type Talk — a multi-paradigm language for symbolic knowledge representation and transformation, used in the OpenCog Hyperon ecosystem.

## Hyperon
The runtime / platform that executes MeTTa and manages spaces of atoms. This project uses the Python package `hyperon` (0.2.10).

## Atom
The basic unit of MeTTa. Symbols, numbers, variables, and expressions are all atoms.

## AtomSpace
The conceptual knowledge store for atoms in OpenCog/Hyperon. In day-to-day MeTTa coding you mostly interact with **Spaces** such as `&self`.

## Expression
A parenthesized tree of atoms, for example `(Parent Tom Bob)` or `(+ 5 3)`.

## Symbol
A named atom such as `Tom`, `Parent`, or `True`.

## Variable
A placeholder atom starting with `$`, such as `$x`. Used in patterns and rules.

## Grounded atom
An atom connected to host behavior (often implemented in Rust/Python), for example `+`, `match`, or `collapse`.

## Pattern matching
Finding atoms or call forms that fit a template containing constants and variables.

## Unification
Making two patterns compatible by binding variables so both sides represent the same structure.

## Reduction / Evaluation
Replacing an expression with another according to equality rules or grounded operations. Triggered by `!` in scripts.

## Inference
Deriving new conclusions from existing facts and rules. In this repo, inference is implemented with MeTTa rules and `match`, not a separate hidden engine.

## Nondeterminism
A single expression may reduce to multiple results when several rules match.

## Knowledge representation
Choosing structures for information so a system can store, query, and reason over it.

## Symbolic AI
AI approaches that manipulate explicit symbols and relations (rules, graphs, logic), as opposed to purely numerical/statistical models.

## Space
A container of atoms (`&self`, or a space from `new-space`). Used to separate knowledge contexts.

## Equality rule
A definition of the form `(= pattern body)` meaning the pattern can reduce to the body.

## Recursion
A rule that refers to itself. In this repo, numeric recursion uses `if` guards; list recursion walks `Cons`/`Nil`; knowledge recursion walks relations like `Parent` for `ancestor`.

## let / chain
Helpers for temporary bindings while evaluating an expression. `let` binds a value into a body; `chain` evaluates an expression first, then binds the result.

## case
A branching form that matches a value against several patterns and returns the matching branch result.
