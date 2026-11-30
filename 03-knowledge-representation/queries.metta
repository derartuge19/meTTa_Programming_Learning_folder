;; ============================================================
;; Module 03 — Queries with match
;; Run: metta-py 03-knowledge-representation\queries.metta
;; ============================================================

(Parent Tom Bob)
(Parent Tom Liz)
(Parent Pam Bob)
(Parent Bob Ann)
(Parent Bob Pat)

;; Children of Tom:
!(match &self (Parent Tom $child) $child)
;; Expected: Bob, Liz

;; Parents of Bob:
!(match &self (Parent $parent Bob) $parent)
;; Expected: Tom, Pam

;; Output can be a structured expression:
!(match &self (Parent Tom $child) (ChildOfTom $child))
;; Expected: (ChildOfTom Bob), (ChildOfTom Liz)

;; Query with a partially filled pattern:
!(match &self (Parent $p Ann) (ParentOfAnn $p))
;; Expected: (ParentOfAnn Bob)

;; How this works:
;; match scans the space for atoms unifying with the query pattern.
;; Each successful binding instantiates the output pattern.

;; Common mistakes:
;; - Using evaluation rules when you meant stored-fact queries
;; - Forgetting variables need $

;; Exercises:
;; 1. Easy: find children of Bob.
;; 2. Medium: return (FamilyLink $p $c) for every Parent fact.
;; 3. Challenge: query all parents (unique names may need collapse/careful design).
