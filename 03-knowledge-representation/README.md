# Module 03 — Knowledge Representation

## Purpose

Learn how to store facts in MeTTa, understand AtomSpace/Spaces, and query knowledge with `match`.

## What is knowledge representation?

Knowledge representation means choosing a structure for information so a program can store it, retrieve it, and reason with it.

In MeTTa, knowledge is typically represented as **atoms** in a **Space**.

## What is AtomSpace?

In OpenCog terminology, **AtomSpace** is the knowledge store for atoms.

In Hyperon/MeTTa practice you usually work with **Spaces**. The default program space is `&self`.

Important distinction:

- **Concept:** AtomSpace as the Hyperon knowledge container idea
- **Syntax you use day to day:** `&self`, `match`, `add-atom`, `get-atoms`, `new-space`

## Important syntax

```metta
(Parent Tom Bob)                      ; store a fact
!(match &self (Parent Tom $x) $x)     ; query
!(add-atom &self (Parent Pam Bob))    ; add dynamically
!(get-atoms &self)                    ; list atoms in space
```

`match` arguments:

1. space (often `&self`)
2. query pattern
3. output pattern

## Files

| File | Topic |
|------|-------|
| `facts.metta` | Storing simple facts |
| `atomspace.metta` | Spaces and atom operations |
| `queries.metta` | Query patterns |
| `relationships.metta` | Multi-argument relations |
| `recursive-queries.metta` | Transitive / ancestor-style recursion |
| `university-knowledge-base.metta` | Small university KB |

## Common mistakes

1. Forgetting `&self` in `match`
2. Putting `!` on facts you only wanted to store
3. Expecting SQL-like joins as built-ins — combine matches with rules instead
