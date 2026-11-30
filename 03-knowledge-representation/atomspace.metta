;; ============================================================
;; Module 03 — Spaces (AtomSpace idea in practice)
;; Run: metta-py 03-knowledge-representation\atomspace.metta
;; ============================================================

;; &self is the default space for the current MeTTa program.

(Note one)
(Note two)

!(get-atoms &self)
;; Expected: includes (Note one), (Note two), and possibly other atoms

;; Dynamically add an atom:
!(add-atom &self (Note three))
;; Expected: ()  (successful grounded call often returns unit)

!(match &self (Note $n) $n)
;; Expected: one, two, three

;; Remove an atom:
!(remove-atom &self (Note two))
!(match &self (Note $n) $n)
;; Expected: one, three

;; Create a separate space:
!(bind! &notes (new-space))
!(add-atom &notes (Private secret))
!(match &notes (Private $x) $x)
;; Expected: secret

;; Matching &self should NOT see Private secret
!(match &self (Private $x) $x)
;; Expected: empty result

;; How this works:
;; Spaces isolate sets of atoms.
;; This is the practical Hyperon mechanism behind "AtomSpace" discussions.

;; Exercises:
;; 1. Easy: add two atoms with add-atom and match them.
;; 2. Medium: create &temp space and store (Temp 1).
;; 3. Challenge: explain when separate spaces help in larger systems.
