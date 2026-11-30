;; ============================================================
;; Module 01 — Atoms
;; Purpose: See the basic unit of MeTTa: the atom.
;;
;; Run:
;;   metta-py 01-fundamentals\atoms.metta
;; ============================================================

;; An atom is the smallest meaningful unit in MeTTa.
;; Examples of atoms:
;;   - symbols: Alice, Parent, True
;;   - numbers: 3, 42
;;   - expressions: (Parent Alice Bob)

;; Without "!", expressions are added to the program space.
;; They are knowledge, not immediate console results.
(Person Alice)
(Person Bob)
(Likes Alice Music)

;; With "!", MeTTa evaluates (reduces) the expression and
;; returns the result of that evaluation.

;; Quote keeps an expression from being reduced further.
;; Useful when you want to look at structure, not compute it.
!(quote Alice)
;; Expected (metta-py): [(quote Alice)]

!(quote (Person Alice))
;; Expected (metta-py): [(quote (Person Alice))]

;; get-type asks Hyperon what type an atom has.
!(get-type Alice)
;; Expected: %Undefined%  (no type declared for Alice in this file)

!(get-type 42)
;; Expected: Number

;; How this works:
;; 1. (Person Alice) stores a fact-like expression in &self.
;; 2. !(quote ...) returns the atom without evaluating inside.
;; 3. Numbers are grounded atoms with type Number.

;; Exercises:
;; 1. Add (Person Carol) and quote it.
;; 2. Ask get-type for True.
;; 3. Write one sentence: "An atom is ..."
