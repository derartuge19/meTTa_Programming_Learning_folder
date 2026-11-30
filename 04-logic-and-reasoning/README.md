# Module 04 — Logic and Reasoning

## Purpose

Connect logical ideas (AND/OR/NOT, inference) to what MeTTa actually does with pattern matching and equality rules.

## Important distinction

| General logic idea | In MeTTa / Hyperon |
|--------------------|--------------------|
| Proposition True/False | Symbols `True` / `False`, boolean grounded ops |
| AND / OR / NOT | Built-ins `and`, `or`, `not` |
| Unification | Matching variables to atoms; also `unify` |
| Inference | Mostly **you implement** with rules + `match` |
| Forward/backward chaining engines | Not a single built-in expert-system mode; patterns can emulate styles |

MeTTa is excellent for representing knowledge and transforming it. A full theorem prover or production-rule engine is something you build on top, not something assumed as one command.

## Files

| File | Topic |
|------|-------|
| `boolean-logic.metta` | `and`, `or`, `not`, `if` |
| `unification.metta` | Matching / `unify` |
| `inference.metta` | Deriving new info from facts |
| `rule-based-reasoning.metta` | Classification rules |
| `reasoning-system.metta` | Tiny end-to-end reasoner |

## Common mistakes

1. Claiming MeTTa "automatically proves" anything without rules
2. Confusing stored facts with evaluated boolean expressions
3. Forgetting nondeterministic multiple answers during inference
