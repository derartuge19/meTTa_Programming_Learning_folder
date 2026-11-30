# Project 4 — Simple Recommendation System

## Goal

Recommend learning resources from user interests and item tags.

## How it works

1. Store `(Interest user tag)` facts
2. Store `(Item id tag level)` facts
3. Rule `recommend` joins interest tags to item tags

## Run

```bat
metta-py 07-practical-projects\simple-recommendation-system\recommendation.metta
```

## Exercises

1. Easy: add interest `math` for Hana and a math item.
2. Medium: filter recommendations by level (beginner/advanced).
3. Challenge: explain why this is symbolic matching, not ML ranking.
