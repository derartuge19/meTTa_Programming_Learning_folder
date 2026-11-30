;; ============================================================
;; Module 01 — Evaluation and Reduction
;; Run: metta-py 01-fundamentals\evaluation.metta
;; ============================================================

;; EVALUATION means: try to reduce an expression to a result.
;; REDUCTION means: replace an expression using rules or grounded ops.

;; Rule: without "!", a top-level expression is added to the space.
;; With "!", MeTTa evaluates it and returns results.

(= (double $x) (* $x 2))

;; This stores the equality rule. It does not print a result by itself.
;; The "!" lines below trigger evaluation.

!(double 4)
;; Expected: 8
;; Reduction steps:
;;   (double 4)
;; -> (* 4 2)     using the equality
;; -> 8           using grounded multiplication

;; If no rule matches, the expression stays as itself.
!(unknown-function 1)
;; Expected: (unknown-function 1)

;; Order matters for understanding, not for storing rules:
;; Equalities can be used after they are defined in the program.
(= (answer) 42)
!(answer)
;; Expected: 42

;; let binds a temporary variable during evaluation.
!(let $x 5 (+ $x 3))
;; Expected: 8

;; chain evaluates the first argument, binds the result, then
;; evaluates the body.
!(chain (+ 2 3) $y (* $y 4))
;; Expected: 20

;; How this works:
;; MeTTa looks for equality patterns that match the current
;; expression. When one matches, variables are substituted into
;; the right-hand side, and evaluation continues.

;; Common mistakes:
;; 1. Expecting side-effect statements like print-by-default.
;; 2. Forgetting that unmatched calls remain unchanged.
;; 3. Assuming Python-style assignment. "=" defines a reduction rule.

;; Exercises:
;; 1. Define (triple $x) and evaluate it.
;; 2. Use let to compute (+ $a $a) for some $a.
;; 3. Explain why (unknown-function 1) did not become an error.
