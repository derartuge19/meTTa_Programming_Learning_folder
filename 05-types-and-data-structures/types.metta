;; ============================================================
;; Module 05 — Types
;; Run: metta-py 05-types-and-data-structures\types.metta
;; ============================================================

;; Declare a type and typed symbols:
(: Person Type)
(: Alice Person)
(: Bob Person)

!(get-type Alice)
;; Expected: Person

!(get-type Bob)
;; Expected: Person

;; Function type: from Person to an Atom result
(: greet (-> Person Atom))
(= (greet $p) (Hello $p))

!(get-type greet)
;; Expected: (-> Person Atom)

!(greet Alice)
;; Expected: (Hello Alice)

;; Built-in grounded op types:
!(get-type +)
;; Expected: (-> Number Number Number)

!(get-type 10)
;; Expected: Number

;; How this works:
;; (: term type) stores typing information.
;; get-type retrieves it.
;; Types document contracts; matching/evaluation still drive most beginner programs.

;; Exercises:
;; 1. Easy: declare (: Carol Person) and get-type.
;; 2. Medium: declare (: age (-> Person Number)).
;; 3. Challenge: explain why types are useful in larger symbolic systems.
