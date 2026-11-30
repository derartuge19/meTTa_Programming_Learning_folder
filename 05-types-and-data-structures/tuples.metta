;; ============================================================
;; Module 05 — Tuples / pairs
;; Run: metta-py 05-types-and-data-structures\tuples.metta
;; ============================================================

;; A simple 2-tuple constructor:
(= (fst (Pair $a $b)) $a)
(= (snd (Pair $a $b)) $b)
(= (swap (Pair $a $b)) (Pair $b $a))

!(fst (Pair 10 20))
;; Expected: 10

!(snd (Pair 10 20))
;; Expected: 20

!(swap (Pair Alice Bob))
;; Expected: (Pair Bob Alice)

;; 3-field tuple-like structure:
(= (triple-x (Triple $x $y $z)) $x)
(= (triple-y (Triple $x $y $z)) $y)
(= (triple-z (Triple $x $y $z)) $z)

!(triple-y (Triple 1 2 3))
;; Expected: 2

;; Nested tuples:
!(fst (Pair (Pair a b) c))
;; Expected: (Pair a b)

;; How this works:
;; Tuple is not a special machine type here; it is a naming convention
;; for structured expressions plus matcher functions.

;; Exercises:
;; 1. Easy: make (Pair True 1) and extract snd.
;; 2. Medium: write (sum-pair (Pair $a $b)) -> (+ $a $b).
;; 3. Challenge: represent a point (x,y) and a function midpoint.
