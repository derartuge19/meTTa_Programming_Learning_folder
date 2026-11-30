;; ============================================================
;; Module 03 — Relationships
;; Run: metta-py 03-knowledge-representation\relationships.metta
;; ============================================================

;; Relationships are usually expressions with a relation symbol first.

(WorksAt Alice iCog)
(WorksAt Bob University)
(StudiesAt Carol University)
(FriendOf Alice Carol)
(FriendOf Carol Dave)

;; Who works at University?
!(match &self (WorksAt $person University) $person)
;; Expected: Bob

;; Who is friends with Carol? (either argument position)
!(match &self (FriendOf $a Carol) $a)
;; Expected: Alice

!(match &self (FriendOf Carol $b) $b)
;; Expected: Dave

;; Derived relationship via a rule (not only stored facts):
(= (colleague $x $y)
   (match &self (WorksAt $x $org)
          (match &self (WorksAt $y $org)
                 (if (== $x $y) (empty) (Pair $x $y)))))

!(colleague Alice Bob)
;; Expected: empty-ish / no colleague pair, different orgs

!(colleague Alice Alice)
;; Expected: empty because same person filtered

;; Simpler derived example: student-at-same-place style query
(= (campus-person $p)
   (match &self (WorksAt $p University) $p))

(= (campus-person $p)
   (match &self (StudiesAt $p University) $p))

!(campus-person $who)
;; Expected: Bob, Carol

;; How this works:
;; Stored relations are facts.
;; Equality rules can derive new relations from those facts.

;; Exercises:
;; 1. Easy: add (WorksAt Eve iCog) and query iCog workers.
;; 2. Medium: add MentorOf relations and query them.
;; 3. Challenge: define a rule for (knows $a $b) from FriendOf.
