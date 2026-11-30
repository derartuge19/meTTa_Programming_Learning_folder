;; ============================================================
;; Module 05 — Custom structures
;; Run: metta-py 05-types-and-data-structures\custom-structures.metta
;; ============================================================

;; Domain record style using nested expressions:

(= (student-id (Student $id $name $dept)) $id)
(= (student-name (Student $id $name $dept)) $name)
(= (student-dept (Student $id $name $dept)) $dept)

!(student-name (Student S01 Hana ComputerScience))
;; Expected: Hana

!(student-dept (Student S01 Hana ComputerScience))
;; Expected: ComputerScience

;; Course record:
(= (course-code (CourseRec $code $title $credits)) $code)
(= (course-title (CourseRec $code $title $credits)) $title)
(= (course-credits (CourseRec $code $title $credits)) $credits)

!(course-title (CourseRec CS101 IntroProgramming 3))
;; Expected: IntroProgramming

;; Transform a structure:
(= (promote-credits (CourseRec $code $title $credits))
   (CourseRec $code $title (+ $credits 1)))

!(promote-credits (CourseRec CS101 IntroProgramming 3))
;; Expected: (CourseRec CS101 IntroProgramming 4)

;; How this works:
;; Custom structures = constructor symbol + fields as arguments.
;; Accessors are equality rules that pattern-match the constructor.

;; Exercises:
;; 1. Easy: make a (Book ...) structure and extract title.
;; 2. Medium: write a rename-student function.
;; 3. Challenge: design (Enrollment student course grade) accessors.
