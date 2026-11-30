# Module 05 — Types and Data Structures

## Purpose

Learn how MeTTa can declare types, and how to represent lists, pairs/tuples, and custom structures with expressions.

## What types mean here

MeTTa can attach type information with `:`:

```metta
(: Alice Person)
(: greet (-> Person Atom))
```

Types help document intent and can participate in type checking. They are useful, but many beginner programs work without rich type declarations.

## Lists and tuples in practice

Hyperon does not require Python-style list literals for learning. A clear beginner approach:

- Use custom constructors such as `Cons` / `Nil`
- Use `Pair` for 2-tuples
- Use nested expressions for records

Some list helpers may exist depending on stdlib loading; this module uses explicit constructors so behavior is clear and testable.

## Files

| File | Topic |
|------|-------|
| `types.metta` | `:` declarations and `get-type` |
| `lists.metta` | Cons/Nil lists and helpers |
| `tuples.metta` | Pair/tuple style data |
| `custom-structures.metta` | Domain records |

## Common mistakes

1. Assuming Python list methods exist
2. Forgetting that structure is just atoms/expressions
3. Overusing types before understanding matching
