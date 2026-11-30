;; ============================================================
;; Module 04 — Unification
;; Run: metta-py 04-logic-and-reasoning\unification.metta
;; ============================================================

;; Unification means making two patterns compatible by binding variables.

;; unify takes: pattern1, pattern2, success-result, failure-result
!(unify (A B) (A $x) $x fail)
;; Expected: B

!(unify (A B) (C $x) $x fail)
;; Expected: fail

!(unify (Pair $x red) (Pair 1 $y) (Pair $x $y) fail)
;; Expected: (Pair 1 red)

;; Equality-rule matching is also unification under the hood:
(= (describe (Animal $name $kind)) ($name is-a $kind))
!(describe (Animal Luna Cat))
;; Expected: (Luna is-a Cat)

;; match uses unification against atoms in a space:
(Link A B)
(Link A C)
!(match &self (Link A $x) $x)
;; Expected: B, C

;; How this works:
;; Variables can be filled so both sides represent the same structure.
;; If no consistent binding exists, unify returns the failure expression.

;; Exercises:
;; 1. Easy: unify (X 1) with (X $n) and return $n.
;; 2. Medium: unify nested (Node (Leaf $a) (Leaf $b)).
;; 3. Challenge: explain how unify differs from == .
