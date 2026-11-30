;; ============================================================
;; Module 03 — Facts
;; Run: metta-py 03-knowledge-representation\facts.metta
;; ============================================================

;; A fact is an expression stored in the space.
;; No "!" means: add to knowledge, do not evaluate as a query result.

(Person Alice)
(Person Bob)
(Person Carol)
(Likes Alice Coffee)
(Likes Bob Tea)
(Likes Carol Coffee)

;; Query: who are the people?
!(match &self (Person $p) $p)
;; Expected: Alice, Bob, Carol (order may vary)

;; Query: who likes Coffee?
!(match &self (Likes $who Coffee) $who)
;; Expected: Alice, Carol

;; Query: what does Bob like?
!(match &self (Likes Bob $drink) $drink)
;; Expected: Tea

;; How this works:
;; Facts are atoms in &self.
;; match finds atoms that fit the query pattern and builds outputs.

;; Exercises:
;; 1. Easy: add (Person Dave) and query all persons.
;; 2. Medium: add (Likes Dave Coffee) and query Coffee fans.
;; 3. Challenge: write a query that returns (PersonLikes $p $d) pairs.
