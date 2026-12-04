;; ============================================================
;; Module 02 — case expressions
;; Run: metta-py 02-functions-and-rules\case-expressions.metta
;; ============================================================

;; case matches a value against a list of (pattern result) branches.

!(case (ok 7) (
   ((ok $n) (got $n))
   ((err $e) (bad $e))
   ($x unknown)
))
;; Expected: (got 7)

!(case (err timeout) (
   ((ok $n) (got $n))
   ((err $e) (bad $e))
   ($x unknown)
))
;; Expected: (bad timeout)

!(case hello (
   ((ok $n) (got $n))
   ((err $e) (bad $e))
   ($x unknown)
))
;; Expected: unknown

;; Traffic-light style with case:
!(case Yellow (
   (Red Stop)
   (Yellow Wait)
   (Green Go)
   ($other UnknownLight)
))
;; Expected: Wait

;; How this works:
;; case tries patterns from top to bottom style matching.
;; First successful pattern binding produces the branch result.
;; Good for structured "switch" style reasoning without many equalities.

;; Exercises:
;; 1. Easy: case on Green and expect Go.
;; 2. Medium: handle (status active) / (status blocked).
;; 3. Challenge: write a grade case for A/B/C/other.
