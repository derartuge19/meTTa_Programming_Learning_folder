;; ============================================================
;; Module 02 — let and chain (temporary bindings)
;; Run: metta-py 02-functions-and-rules\let-and-chain.metta
;; ============================================================

;; let binds a name for one expression:
;; !(let $x value body)

!(let $x 5 (+ $x 3))
;; Expected: 8

!(let $w 4 (let $h 3 (* $w $h)))
;; Expected: 12

;; chain evaluates the first argument, binds the result, then runs body:
;; !(chain expr $var body)

!(chain (+ 2 3) $y (* $y 4))
;; Expected: 20

!(chain (* 6 7) $n (+ $n 1))
;; Expected: 43

;; Useful with user rules:
(= (double $x) (* $x 2))
(= (square $x) (* $x $x))

!(let $a (double 5) (square $a))
;; Expected: 100

!(chain (double 4) $b (square $b))
;; Expected: 64

;; How this works:
;; let / chain keep intermediate values readable.
;; They do not replace recursion; they help write clearer steps.

;; Exercises:
;; 1. Easy: use let to add 10 and 20.
;; 2. Medium: chain a double then an increment.
;; 3. Challenge: rewrite a nested expression using two lets.
