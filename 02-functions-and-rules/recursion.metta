;; ============================================================
;; Module 02 — Recursion (safe style for Hyperon 0.2.x)
;; Run: metta-py 02-functions-and-rules\recursion.metta
;; ============================================================

;; IMPORTANT:
;; Avoid overlapping base-case patterns like:
;;   (= (fact 0) 1)
;;   (= (fact $n) (* $n (fact (- $n 1))))
;; In Hyperon 0.2.x this can recurse forever because (fact 0)
;; also matches (fact $n).
;;
;; Prefer a single rule with a guard using built-in if.

;; ---- 1) Factorial ----
(= (fact $n)
   (if (> $n 0)
       (* $n (fact (- $n 1)))
       1))

!(fact 0)
;; Expected: 1

!(fact 5)
;; Expected: 120

;; ---- 2) Sum 1..n ----
(= (sum-to $n)
   (if (> $n 0)
       (+ $n (sum-to (- $n 1)))
       0))

!(sum-to 4)
;; Expected: 10

;; ---- 3) Power of two: 2^n ----
(= (pow2 $n)
   (if (> $n 0)
       (* 2 (pow2 (- $n 1)))
       1))

!(pow2 0)
;; Expected: 1

!(pow2 5)
;; Expected: 32

;; ---- 4) Fibonacci ----
(= (fib $n)
   (if (< $n 2)
       $n
       (+ (fib (- $n 1)) (fib (- $n 2)))))

!(fib 0)
;; Expected: 0

!(fib 1)
;; Expected: 1

!(fib 6)
;; Expected: 8   ; 0 1 1 2 3 5 8

;; How this works:
;; Each recursive call moves closer to a base case.
;; if chooses the recursive branch or the base value.

;; Common mistakes:
;; 1. Overlapping patterns without guards (can hang).
;; 2. Missing a decreasing / shrinking argument.
;; 3. Forgetting the base case.

;; Exercises:
;; 1. Easy: predict (fact 4), then run it.
;; 2. Medium: write (pow3 $n) for 3^n.
;; 3. Challenge: write (sum-even $n) that sums even numbers from 0 to $n.
