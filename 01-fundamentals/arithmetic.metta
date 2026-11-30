;; ============================================================
;; Module 01 — Arithmetic (grounded operations)
;; Run: metta-py 01-fundamentals\arithmetic.metta
;; ============================================================

;; +, -, *, / are grounded atoms provided by Hyperon.
;; They connect MeTTa expressions to numeric computation.

!(+ 5 3)
;; Expected: 8

!(- 10 4)
;; Expected: 6

!(* 6 7)
;; Expected: 42

!(/ 20 5)
;; Expected: 4

;; Nested arithmetic follows prefix trees:
!(+ (* 2 3) (- 10 4))
;; Expected: 12
;; (* 2 3) -> 6
;; (- 10 4) -> 6
;; (+ 6 6) -> 12

;; Comparisons also return boolean symbols:
!(> 5 2)
;; Expected: True

!(< 5 2)
;; Expected: False

!(== 4 4)
;; Expected: True

!(== 4 5)
;; Expected: False

;; Combining with a user rule:
(= (area-rectangle $w $h) (* $w $h))
!(area-rectangle 4 5)
;; Expected: 20

;; How this works:
;; Grounded atoms are implemented outside pure symbolic matching.
;; When MeTTa evaluates (+ 5 3), Hyperon computes 8 in the host.

;; Common mistakes:
;; - Writing 5 + 3 (infix) instead of (+ 5 3)
;; - Mixing symbols and numbers accidentally: (+ 5 Alice)

;; Exercises:
;; 1. Compute the average of 10 and 20 using + and /.
;; 2. Write (square $n) using *.
;; 3. Predict !(+ (* 3 3) (* 4 4)) before running it.
