;; ============================================================
;; Project: Family Knowledge System
;; Run: metta-py 07-practical-projects\family-knowledge-system\family.metta
;; ============================================================

(Person Tom)
(Person Pam)
(Person Bob)
(Person Liz)
(Person Ann)
(Person Pat)
(Person Nora)

(Parent Tom Bob)
(Parent Pam Bob)
(Parent Tom Liz)
(Parent Bob Ann)
(Parent Bob Pat)
(Parent Liz Nora)

;; Direct queries
!(match &self (Parent Tom $c) $c)
;; Expected: Bob, Liz

!(match &self (Parent $p Ann) $p)
;; Expected: Bob

;; Sibling rule
(= (sibling $a $b)
   (match &self (Parent $p $a)
          (match &self (Parent $p $b)
                 (if (== $a $b) (empty) (Sibling $a $b)))))

!(sibling Ann Pat)
;; Expected: (Sibling Ann Pat)

!(sibling Bob Liz)
;; Expected: (Sibling Bob Liz)

;; Grandparent rule
(= (grandparent $g $c)
   (match &self (Parent $g $p)
          (match &self (Parent $p $c)
                 (Grandparent $g $c))))

!(grandparent Tom $x)
;; Expected: (Grandparent Tom Ann), (Grandparent Tom Pat)

!(grandparent Pam Ann)
;; Expected: (Grandparent Pam Ann)

!(grandparent Tom Nora)
;; Expected: (Grandparent Tom Nora)
