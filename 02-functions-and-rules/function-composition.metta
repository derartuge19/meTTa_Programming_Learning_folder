;; ============================================================
;; Module 02 — Function composition
;; Run: metta-py 02-functions-and-rules\function-composition.metta
;; ============================================================

(= (double $x) (* $x 2))
(= (increment $x) (+ $x 1))
(= (square $x) (* $x $x))

;; Compose by nesting calls:
(= (double-then-increment $x) (increment (double $x)))
(= (square-of-double $x) (square (double $x)))

!(double-then-increment 5)
;; Expected: 11
;; double 5 -> 10; increment 10 -> 11

!(square-of-double 3)
;; Expected: 36
;; double 3 -> 6; square 6 -> 36

;; Composition with let for clarity:
(= (pipeline $x)
   (let $a (double $x)
        (let $b (increment $a)
             (square $b))))

!(pipeline 4)
;; Expected: 81
;; 4 -> 8 -> 9 -> 81

;; How this works:
;; Inner expressions evaluate first (as needed), then outer rules apply.
;; Composition builds larger behavior from small rules.

;; Exercises:
;; 1. Easy: compose increment then double.
;; 2. Medium: write (add-then-square $a $b).
;; 3. Challenge: rewrite pipeline using chain instead of nested let.
