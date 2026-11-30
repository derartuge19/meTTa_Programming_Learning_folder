;; ============================================================
;; Module 04 — Inference from facts + rules
;; Run: metta-py 04-logic-and-reasoning\inference.metta
;; ============================================================

;; Facts:
(Parent Nora Sam)
(Parent Nora Mia)
(Parent Sam Leo)

;; Rule: grandparent inference (backward style: ask a question, rule searches)
(= (grandparent $g $c)
   (match &self (Parent $g $p)
          (match &self (Parent $p $c)
                 (Grandparent $g $c))))

!(grandparent Nora $x)
;; Expected: (Grandparent Nora Leo)

!(grandparent Nora Leo)
;; Expected: (Grandparent Nora Leo)

;; Another inference: sibling via shared parent
(= (sibling $a $b)
   (match &self (Parent $p $a)
          (match &self (Parent $p $b)
                 (if (== $a $b) (empty) (Sibling $a $b)))))

!(sibling Sam Mia)
;; Expected: (Sibling Sam Mia)

!(sibling Sam Sam)
;; Expected: empty

;; How this works:
;; Inference here means: evaluate a rule that queries existing facts
;; and returns a derived conclusion.
;; This is not a separate built-in "inference engine mode".

;; Forward vs backward (conceptual):
;; - Backward: start from a query like (grandparent Nora $x).
;; - Forward: repeatedly apply rules to all facts to assert new facts
;;   (possible with add-atom loops in larger programs / Python control).

;; Exercises:
;; 1. Easy: add (Parent Mia Ava) and infer grandparents of Ava.
;; 2. Medium: infer (aunt/uncle) style relation with one more rule.
;; 3. Challenge: write notes distinguishing stored vs inferred atoms.
