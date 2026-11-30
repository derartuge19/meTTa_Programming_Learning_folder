;; ============================================================
;; Module 04 — Tiny reasoning system
;; Run: metta-py 04-logic-and-reasoning\reasoning-system.metta
;; ============================================================

;; Domain: library borrowing policy

(Member Asha active)
(Member Beau suspended)
(Member Cara active)

(BookCount Asha 2)
(BookCount Beau 0)
(BookCount Cara 5)

(MaxBooks 4)

(= (may-borrow $person)
   (match &self (Member $person $status)
          (match &self (BookCount $person $n)
                 (match &self (MaxBooks $max)
                        (decide $status $n $max)))))

(= (decide $status $n $max)
   (if (== $status suspended)
       (Denied SuspendedMember)
       (if (< $n $max)
           (Allowed Remaining (- $max $n))
           (Denied LimitReached))))

!(may-borrow Asha)
;; Expected: (Allowed Remaining 2)

!(may-borrow Beau)
;; Expected: (Denied SuspendedMember)

!(may-borrow Cara)
;; Expected: (Denied LimitReached)

;; How this works:
;; Facts describe membership and current loans.
;; Rules combine those facts into a policy decision.
;; This demonstrates knowledge + logic + query in one small system.

;; Exercises:
;; 1. Easy: set Cara BookCount to 3 and re-run.
;; 2. Medium: add a rule denying borrow when status is inactive.
;; 3. Challenge: document the inference chain for Asha.
