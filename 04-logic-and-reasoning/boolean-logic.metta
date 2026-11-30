;; ============================================================
;; Module 04 — Boolean logic
;; Run: metta-py 04-logic-and-reasoning\boolean-logic.metta
;; ============================================================

;; Built-in boolean operations (verified on Hyperon 0.2.10):

!(and True True)
;; Expected: True

!(and True False)
;; Expected: False

!(or False True)
;; Expected: True

!(or False False)
;; Expected: False

!(not False)
;; Expected: True

!(not True)
;; Expected: False

!(if True yes no)
;; Expected: yes

!(if False yes no)
;; Expected: no

;; Combining comparisons:
!(and (> 5 2) (< 1 4))
;; Expected: True

!(or (== 1 2) (== 3 3))
;; Expected: True

;; Simple decision rule:
(= (can-enroll $has-prereq $has-seat)
   (if (and $has-prereq $has-seat) Allowed Denied))

!(can-enroll True True)
;; Expected: Allowed

!(can-enroll True False)
;; Expected: Denied

;; How this works:
;; True/False are symbols used by grounded boolean ops.
;; if chooses a branch after the condition reduces.

;; Exercises:
;; 1. Easy: evaluate (not (and True False)).
;; 2. Medium: write (weekend? $day) for Saturday/Sunday using or/==.
;; 3. Challenge: encode a 3-condition checklist with nested and.
