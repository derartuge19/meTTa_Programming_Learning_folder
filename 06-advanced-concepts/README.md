# Module 06 — Advanced Concepts

## Purpose

Introduce nondeterminism, multiple spaces, evaluation failures, Python integration, and MeTTa’s place in symbolic AI — without inventing unsupported features.

## What is native vs external

| Topic | Status in Hyperon 0.2.10 learning setup |
|------|------------------------------------------|
| Nondeterministic multiple results | Native language/runtime behavior |
| `collapse`, `superpose` | Available grounded helpers |
| Spaces (`&self`, `new-space`) | Native Hyperon feature |
| Error/exception system like Python | Limited; unmatched expressions often stay unreduced |
| Python API (`MeTTa().run`) | Native Hyperon Python package |
| Full cognitive architecture (OpenPsi, etc.) | Broader research stack; not automatic from one `.metta` file |

## Files

| File / folder | Topic |
|---------------|-------|
| `nondeterminism.metta` | Multiple results |
| `spaces-and-contexts.metta` | Separate spaces |
| `error-handling.metta` | Failures and unreduced terms |
| `python-integration/` | Calling MeTTa from Python |

## Symbolic AI note

MeTTa is useful for symbolic knowledge and reasoning components. Cognitive architectures may combine MeTTa with memory systems, attention, learning modules, and grounded tools. This module only shows the language pieces you can run locally.
