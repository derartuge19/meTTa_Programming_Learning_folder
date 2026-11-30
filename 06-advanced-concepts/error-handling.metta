;; ============================================================
;; Module 06 — Error handling notes
;; Run: metta-py 06-advanced-concepts\error-handling.metta
;; ============================================================

;; IMPORTANT (Hyperon 0.2.x behavior):
;; Many "failures" are not Python exceptions.
;; An expression with no matching rule often remains unchanged.

!(missing-function 123)
;; Expected: (missing-function 123)

;; unify can represent failure explicitly:
!(unify (A) (B) ok fail)
;; Expected: fail

;; empty produces no results (useful as a filtered-out branch):
!(empty)
;; Expected: no result / empty list of results

;; Guarded handling pattern:
(= (safe-div $a $b)
   (if (== $b 0)
       DivisionByZero
       (/ $a $b)))

!(safe-div 10 2)
;; Expected: 5

!(safe-div 10 0)
;; Expected: DivisionByZero

;; assertEqual returns unit when equal (useful in tests):
!(assertEqual (+ 2 2) 4)
;; Expected: ()

;; How this works:
;; Prefer explicit failure symbols and guards over expecting exceptions.
;; For robust applications, Python can catch host-level errors around MeTTa.run.

;; What is NOT claimed here:
;; A full try/catch syntax identical to Python is not assumed.

;; Exercises:
;; 1. Easy: call an undefined function and observe the unreduced form.
;; 2. Medium: write safe-mod that rejects divisor 0.
;; 3. Challenge: document one failure style for your mentor notes.
