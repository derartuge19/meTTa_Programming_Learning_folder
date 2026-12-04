;; ============================================================
;; Module 03 — Recursive queries (ancestor-style)
;; Run: metta-py 03-knowledge-representation\recursive-queries.metta
;; ============================================================

;; Direct facts:
(Parent A B)
(Parent B C)
(Parent C D)
(Parent A X)

;; Base rule: direct parent counts as ancestor
(= (ancestor $a $d)
   (match &self (Parent $a $d) True))

;; Recursive rule: parent of someone who is already an ancestor
(= (ancestor $a $d)
   (match &self (Parent $a $m)
          (if (ancestor $m $d) True (empty))))

!(ancestor A B)
;; Expected: True

!(ancestor A C)
;; Expected: True

!(ancestor A D)
;; Expected: True

!(ancestor B D)
;; Expected: True

!(ancestor D A)
;; Expected: empty / no True

;; Collect ancestor chain style answers with a reporting rule:
(= (ancestor-of $a $d)
   (if (ancestor $a $d) (Ancestor $a $d) (empty)))

!(ancestor-of A D)
;; Expected: (Ancestor A D)

!(ancestor-of A X)
;; Expected: (Ancestor A X)

;; How this works:
;; Recursive queries combine match with a recursive predicate.
;; This is a core symbolic-AI pattern: walk a relation transitively.

;; Common mistakes:
;; 1. Forgetting the base case (only recursive rule).
;; 2. Creating cycles in Parent facts without care (can loop).

;; Exercises:
;; 1. Easy: add (Parent D E) and test (ancestor A E).
;; 2. Medium: write (descendant $d $a) using ancestor.
;; 3. Challenge: explain base vs recursive ancestor rules to your mentor.
