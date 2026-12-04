# MeTTa Programming Learning Repository

A beginner-to-intermediate learning portfolio for the **MeTTa** language, built while studying with the OpenPsi team at iCog Labs.

This repository focuses on clear explanations, small working examples, and practical knowledge-representation projects. Examples are written for **Hyperon 0.2.10** on Windows with Python 3.12.

---

## Project Overview

MeTTa (Meta Type Talk) is a multi-paradigm language designed for symbolic AI and knowledge representation. It sits at the heart of the OpenCog Hyperon cognitive architecture.

This project helps you:

- Learn MeTTa syntax and core ideas from scratch
- Practice atoms, rules, pattern matching, and recursion
- Represent and query knowledge in AtomSpace
- Build small reasoning prototypes
- See how Python and MeTTa work together through Hyperon

---

## Learning Objectives

By working through this repository you should be able to:

1. Read and write MeTTa expressions
2. Understand atoms, symbols, variables, and grounded atoms
3. Explain evaluation and reduction
4. Define functions and rules with `=`
5. Use pattern matching and unification
6. Write recursive MeTTa functions safely
7. Represent knowledge in AtomSpace and query it
8. Build simple logical inference examples
9. Use types and custom structures carefully
10. Connect MeTTa ideas to symbolic AI and cognitive architectures
11. Run MeTTa from Python using the Hyperon API

---

## Technologies and Tools

| Tool | Version / Notes |
|------|-----------------|
| Operating System | Windows |
| Editor | Visual Studio Code |
| Language | MeTTa |
| Runtime | Hyperon |
| Hyperon | 0.2.10 |
| Python | 3.12 |
| Virtual environment | `.venv` |
| Version control | GitHub (manual push after review) |

---

## Prerequisites

- Python 3.12 installed
- Ability to create and activate a virtual environment
- Basic programming experience (any language is enough)
- Curiosity about symbolic AI

---

## Installation (Windows)

Open **Command Prompt** or **PowerShell** in this project folder.

```bat
python -m venv .venv
```

Activate the virtual environment:

```bat
.venv\Scripts\activate
```

Install Hyperon:

```bat
python -m pip install hyperon
```

Always activate `.venv` before running MeTTa commands.

Check that Hyperon works:

```bat
python -c "import hyperon; print(hyperon.__version__)"
```

Expected output:

```text
0.2.10
```

---

## How to Execute MeTTa Files

With the virtual environment activated:

```bat
metta-py path\to\file.metta
```

Examples:

```bat
metta-py 01-fundamentals\arithmetic.metta
metta-py 03-knowledge-representation\university-knowledge-base.metta
metta-py 07-practical-projects\family-knowledge-system\family.metta
```

You can also run MeTTa code from Python:

```bat
python 06-advanced-concepts\python-integration\run_metta_from_python.py
```

Run the simple test suite:

```bat
python tests\run_tests.py
```

---

## Repository Structure

```text
metta-programming-learning/
├── README.md
├── .gitignore
├── 01-fundamentals/
├── 02-functions-and-rules/
├── 03-knowledge-representation/
├── 04-logic-and-reasoning/
├── 05-types-and-data-structures/
├── 06-advanced-concepts/
│   └── python-integration/
├── 07-practical-projects/
│   ├── family-knowledge-system/
│   ├── university-reasoning-system/
│   ├── rule-based-expert-system/
│   └── simple-recommendation-system/
├── docs/
└── tests/
```

---

## Modules

### 01 — Fundamentals

Atoms, symbols, variables, expressions, evaluation, and arithmetic.

### 02 — Functions and Rules

Equality rules, pattern matching, multiple rules, numeric/list recursion, `let`/`chain`, `case`, and composition.

### 03 — Knowledge Representation

Facts, AtomSpace, queries, relationships, recursive/transitive queries, and a small university knowledge base.

### 04 — Logic and Reasoning

Boolean logic, unification, inference patterns, and a small reasoning system.

### 05 — Types and Data Structures

Types, lists, tuples/pairs, and custom structures.

### 06 — Advanced Concepts

Nondeterminism, spaces/contexts, error handling notes, and Python integration.

### 07 — Practical Projects

Four educational prototypes: family knowledge, university reasoning, expert system, and recommendations.

---

## Practical Projects

1. **Family Knowledge System** — parents, siblings, grandparents
2. **University Reasoning System** — students, courses, enrollment, prerequisites
3. **Rule-Based Expert System** — classify situations from facts and rules
4. **Simple Recommendation System** — match user interests to items

---

## Official References

- [MeTTa Language](https://metta-lang.dev/)
- [Hyperon Experimental Docs](https://trueagi-io.github.io/hyperon-experimental/)
- [hyperon-experimental on GitHub](https://github.com/trueagi-io/hyperon-experimental)

Also see `docs/references.md`.

---

## Current Learning Progress

| Area | Status |
|------|--------|
| Environment setup | Done (Hyperon 0.2.10) |
| Module 01 Fundamentals | Ready to study |
| Module 02 Functions and Rules | Ready to study |
| Module 03 Knowledge Representation | Ready to study |
| Module 04 Logic and Reasoning | Ready to study |
| Module 05 Types and Data Structures | Ready to study |
| Module 06 Advanced Concepts | Ready to study |
| Module 07 Practical Projects | Ready to study |
| Mentoring review | Pending |

---

## Suggested Study Order

Follow `docs/learning-roadmap.md`. Study one module at a time. Run every example. Complete the exercises before moving on.

---

## Notes for Mentors

This repository is a learning portfolio. It favors clarity over cleverness. Examples were checked against Hyperon 0.2.10 where feasible. Where a feature is conceptual rather than a built-in MeTTa operation, the notes say so clearly.
