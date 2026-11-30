# Project 3 — Rule-Based Expert System

## Goal

Classify study advice from simple student facts using logical rules.

## Domain

Inputs per student:

- hours studied
- sleep hours
- has pending assignment

Outputs:

- `BurnoutRisk`
- `OnTrack`
- `NeedsFocus`
- `RestFirst`

## Run

```bat
metta-py 07-practical-projects\rule-based-expert-system\expert-system.metta
```

## Inference process (example: S1)

1. Read facts for S1
2. Apply priority rules in `advice`
3. Return one advice symbol

## Exercises

1. Easy: change S2 sleep and predict new advice.
2. Medium: add a caffeine fact and a new rule.
3. Challenge: write the step-by-step trace for S3.
