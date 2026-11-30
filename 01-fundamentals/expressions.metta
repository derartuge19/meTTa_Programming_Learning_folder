;; ============================================================
;; Module 01 — Expressions
;; Run: metta-py 01-fundamentals\expressions.metta
;; ============================================================

;; An expression is a parenthesized tree of atoms.
;; MeTTa uses PREFIX notation: the first atom is usually the
;; relation, constructor, or function name.

;; Simple expression (relation + arguments):
(Parent Tom Bob)

;; Nested expression (expression inside expression):
(Family (Parent Tom Bob) (Parent Tom Liz))

;; Expressions can describe structured knowledge:
(Course CS101 (Title IntroToProgramming) (Credits 3))

;; We can transform structured expressions with rules.
(= (title-of (Course $id (Title $t) (Credits $c))) $t)
(= (credits-of (Course $id (Title $t) (Credits $c))) $c)

!(title-of (Course CS101 (Title IntroToProgramming) (Credits 3)))
;; Expected: IntroToProgramming

!(credits-of (Course CS101 (Title IntroToProgramming) (Credits 3)))
;; Expected: 3

;; Prefix arithmetic is also an expression form:
!(quote (+ 10 (* 2 3)))
;; Expected: (quote (+ 10 (* 2 3)))
;; quote stops reduction so you can see the tree.

!(+ 10 (* 2 3))
;; Expected: 16
;; Evaluation reduces the inner (* 2 3) first, then (+ 10 6).

;; How this works:
;; Expressions are trees. Evaluation walks the tree and reduces
;; grounded ops and matching equality rules.

;; Exercises:
;; 1. Write a nested expression for (Book ...).
;; 2. Extract an author field with a rule like title-of.
;; 3. Draw the tree for (+ 10 (* 2 3)) on paper.
