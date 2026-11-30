# Project 1 — Family Knowledge System

## Goal

Represent family members and derive sibling/grandparent relationships.

## What you will practice

- Storing `Parent` facts
- Querying with `match`
- Inferring new relations with rules

## Run

```bat
metta-py 07-practical-projects\family-knowledge-system\family.metta
```

## How the inference works

1. Direct facts give parent-child links.
2. `sibling` finds two children of the same parent and filters self-pairs.
3. `grandparent` chains two `Parent` facts.

## Exercises

1. Easy: add another child of Bob and query siblings.
2. Medium: add a rule for `(child $c $p)`.
3. Challenge: write a short mentor note explaining derived vs stored relations.
