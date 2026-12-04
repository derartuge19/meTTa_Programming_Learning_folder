# Learning Roadmap

Study in this order. Do not skip foundations.

## Week-by-week path (flexible)

### Stage 0 — Setup (Day 1)

1. Create and activate `.venv`
2. Install Hyperon
3. Run `metta-py 01-fundamentals\arithmetic.metta`
4. Skim `docs/glossary.md`

**Goal:** confirm the runtime works on your machine.

---

### Stage 1 — Fundamentals (Module 01)

Read `01-fundamentals/README.md`, then study files in this order:

1. `atoms.metta`
2. `symbols-and-variables.metta`
3. `expressions.metta`
4. `evaluation.metta`
5. `arithmetic.metta`

**Goal:** understand atoms, `!` evaluation, and prefix arithmetic.

**Checkpoint:** explain what `!(+ 5 3)` does and why MeTTa uses prefix notation.

---

### Stage 2 — Functions and Rules (Module 02)

1. `basic-functions.metta`
2. `pattern-matching.metta`
3. `multiple-rules.metta`
4. `recursion.metta`
5. `list-recursion.metta`
6. `let-and-chain.metta`
7. `case-expressions.metta`
8. `function-composition.metta`

**Goal:** write equality rules and safe recursive functions (`fact`, list recursion) using `if`.

**Checkpoint:** write `(= (double $x) (* $x 2))` and run `(fact 5)`.

---

### Stage 3 — Knowledge Representation (Module 03)

1. `facts.metta`
2. `atomspace.metta`
3. `queries.metta`
4. `relationships.metta`
5. `recursive-queries.metta`
6. `university-knowledge-base.metta`

**Goal:** store facts, retrieve them with `match`, and write transitive recursive queries.

**Checkpoint:** explain how `ancestor` uses a base case + recursive case.

---

### Stage 4 — Logic and Reasoning (Module 04)

1. `boolean-logic.metta`
2. `unification.metta`
3. `inference.metta`
4. `rule-based-reasoning.metta`
5. `reasoning-system.metta`

**Goal:** derive new conclusions from facts + rules.

**Checkpoint:** explain the difference between stored facts and inferred results.

---

### Stage 5 — Types and Structures (Module 05)

1. `types.metta`
2. `lists.metta`
3. `tuples.metta`
4. `custom-structures.metta`

**Goal:** represent structured data with custom constructors.

---

### Stage 6 — Advanced Concepts (Module 06)

1. `nondeterminism.metta`
2. `spaces-and-contexts.metta`
3. `error-handling.metta`
4. `python-integration/`

**Goal:** understand multiple results, separate spaces, and Python embedding.

---

### Stage 7 — Practical Projects (Module 07)

Complete in this order:

1. Family Knowledge System
2. University Reasoning System
3. Rule-Based Expert System
4. Simple Recommendation System

**Goal:** combine representation + rules into small systems you can demo.

---

## Daily practice habit

1. Read one short README section
2. Run one `.metta` file
3. Change one value and predict the new output
4. Write one exercise solution
5. Add 2–3 notes to `docs/learning-notes.md`

## How to know you are ready for mentoring review

- You can run examples without help
- You can explain atoms, `=`, `match`, and `if`
- You can describe at least one project end-to-end
- You have notes in `docs/learning-notes.md`
