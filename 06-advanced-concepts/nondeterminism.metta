;; ============================================================
;; Module 06 — Nondeterminism
;; Run: metta-py 06-advanced-concepts\nondeterminism.metta
;; ============================================================

;; Multiple equality rules can produce multiple results.

(= (color) red)
(= (color) green)
(= (color) blue)

!(color)
;; Expected: red, green, blue (order may vary)

!(collapse (color))
;; Expected: one expression containing the collected colors

;; superpose explicitly creates nondeterministic alternatives:
!(superpose (1 2 3))
;; Expected: 1, 2, 3

!(collapse (superpose (1 2 3)))
;; Expected: (1 2 3)

;; Nondeterminism is useful for search-like reasoning:
(= (move) left)
(= (move) right)
(= (path $m) (Took $m))

!(path (move))
;; Expected: (Took left), (Took right)

;; How this works:
;; Instead of returning only the first match, MeTTa can keep all matches.
;; collapse gathers them into a single expression for inspection.

;; Exercises:
;; 1. Easy: add color yellow and re-run collapse.
;; 2. Medium: define (coin) Heads/Tails and collapse it.
;; 3. Challenge: explain one AI search scenario for nondeterminism.
