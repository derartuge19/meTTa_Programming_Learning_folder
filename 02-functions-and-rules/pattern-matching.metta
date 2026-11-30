;; ============================================================
;; Module 02 — Pattern matching in equality rules
;; Run: metta-py 02-functions-and-rules\pattern-matching.metta
;; ============================================================

;; Patterns can match nested structure, not only flat arguments.

(= (first (Pair $a $b)) $a)
(= (second (Pair $a $b)) $b)
(= (swap (Pair $a $b)) (Pair $b $a))

!(first (Pair red blue))
;; Expected: red

!(second (Pair red blue))
;; Expected: blue

!(swap (Pair red blue))
;; Expected: (Pair blue red)

;; Patterns can require a repeated variable:
(= (diagonal (Pair $x $x)) yes)
(= (diagonal (Pair $x $y)) no)

!(diagonal (Pair A A))
;; Expected: yes  (and possibly also no, if both rules match)
;; Note: both rules can match when $x and $y are equal.
;; For exclusive behavior, prefer a guard with if/== in one rule.

;; Safer exclusive version:
(= (same-pair (Pair $x $y)) (if (== $x $y) yes no))
!(same-pair (Pair A A))
;; Expected: yes
!(same-pair (Pair A B))
;; Expected: no

;; How this works:
;; The left-hand pattern is matched against the call.
;; Successful matches bind variables used on the right-hand side.

;; Exercises:
;; 1. Easy: extract color from (Car $model $color).
;; 2. Medium: write (flip (Cons $h $t)) -> (Cons $t $h) for demo pairs.
;; 3. Challenge: match (Point $x $y) and return (Sum (+ $x $y)).
