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

(= (fact $n)
   (if (> $n 0)
       (* $n (fact (- $n 1)))
       1))

!(fact 0)
;; Expected: 1

!(fact 5)
;; Expected: 120

(= (sum-to $n)
   (if (> $n 0)
       (+ $n (sum-to (- $n 1)))
       0))

!(sum-to 4)
;; Expected: 10   ; 4+3+2+1+0

;; How this works:
;; fact checks whether $n > 0.
;; If yes, multiply $n by fact of ($n - 1).
;; If no, return 1 (base case).

;; Common mistakes:
;; 1. Overlapping patterns without guards.
;; 2. Missing a decreasing argument (infinite recursion).
;; 3. Forgetting that recursion is still symbolic reduction.

;; Exercises:
;; 1. Easy: compute (fact 3) on paper, then run it.
;; 2. Medium: write (pow2 $n) = 2^n using recursion and *.
;; 3. Challenge: write (countdown-sum $n) and test with 5.
