;; ============================================================
;; Module 02 — Basic functions (equality rules)
;; Run: metta-py 02-functions-and-rules\basic-functions.metta
;; ============================================================

;; A "function" in MeTTa is usually one or more equality rules.

(= (double $x) (* $x 2))
(= (increment $x) (+ $x 1))
(= (full-name $first $last) (Name $first $last))

!(double 7)
;; Expected: 14

!(increment 10)
;; Expected: 11

!(full-name Ada Lovelace)
;; Expected: (Name Ada Lovelace)

;; Nullary function (no arguments):
(= (greeting) Hello)
!(greeting)
;; Expected: Hello

;; How this works:
;; When MeTTa evaluates (double 7), it matches (= (double $x) (* $x 2))
;; with $x = 7, then evaluates (* 7 2).

;; Exercises:
;; 1. Easy: write (triple $x).
;; 2. Medium: write (add3 $a $b $c).
;; 3. Challenge: write (introduce $name) -> (Welcome $name to MeTTa)
