;; ============================================================
;; Module 02 — Multiple rules
;; Run: metta-py 02-functions-and-rules\multiple-rules.metta
;; ============================================================

;; One name can have several equality rules.
;; Specific patterns are useful for discrete cases.

(= (traffic-light Red) Stop)
(= (traffic-light Yellow) Wait)
(= (traffic-light Green) Go)

!(traffic-light Red)
;; Expected: Stop

!(traffic-light Green)
;; Expected: Go

!(traffic-light Blue)
;; Expected: (traffic-light Blue)
;; No matching rule, so no reduction.

;; Nondeterministic multiple answers:
(= (coin) Heads)
(= (coin) Tails)

!(coin)
;; Expected: both Heads and Tails (order may vary)

!(collapse (coin))
;; Expected: (Heads Tails) or (Tails Heads) collected into one expression

;; How this works:
;; MeTTa may explore every matching rule.
;; collapse gathers nondeterministic results into one expression.

;; Common mistake:
;; Assuming rules are "if-else exclusive" like imperative switch.
;; They are not exclusive unless you design them that way.

;; Exercises:
;; 1. Easy: add traffic-light for Orange -> Caution.
;; 2. Medium: define (day-type Saturday) Weekend and (day-type Sunday) Weekend.
;; 3. Challenge: explain when multiple results are useful in AI search.
