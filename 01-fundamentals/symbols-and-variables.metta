;; ============================================================
;; Module 01 — Symbols and Variables
;; Run: metta-py 01-fundamentals\symbols-and-variables.metta
;; ============================================================

;; SYMBOLS
;; A symbol is a named atom. It does not need declaration first.
;; Think of it as a label used in knowledge and rules.

(City AddisAbaba)
(City Nairobi)

;; VARIABLES
;; Variables start with $. They are placeholders for matching.
;; $x can stand for different atoms in different matches.

;; This equality says: greet $name reduces to (Hello $name)
(= (greet $name) (Hello $name))

!(greet Alice)
;; Expected: (Hello Alice)

!(greet Bob)
;; Expected: (Hello Bob)

;; The same variable used twice must match the same value.
(= (same-twice ($x $x)) matched)

!(same-twice (A A))
;; Expected: matched

!(same-twice (A B))
;; Expected: (same-twice (A B))
;; Not reduced, because A and B are different.

;; How this works:
;; - Alice and Bob are concrete symbols.
;; - $name is filled in during pattern matching when greet is called.
;; - Repeated $x forces equality of both positions.

;; Common mistake:
;; Writing name instead of $name when you meant a variable.

;; Exercises:
;; 1. Call (greet YourName).
;; 2. Write (= (box $x) (Item $x)) and test it.
;; 3. Why does (same-twice (A B)) stay unchanged?
