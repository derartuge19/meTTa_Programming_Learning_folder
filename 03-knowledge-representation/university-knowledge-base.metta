;; ============================================================
;; Module 03 — University knowledge base
;; Run: metta-py 03-knowledge-representation\university-knowledge-base.metta
;; ============================================================

;; Departments
(Department ComputerScience)
(Department Mathematics)
(Department Physics)

;; Lecturers
(Lecturer DrAbebe ComputerScience)
(Lecturer DrSara Mathematics)
(Lecturer DrJohn Physics)

;; Courses
(Course CS101 ComputerScience)
(Course CS201 ComputerScience)
(Course MATH101 Mathematics)
(Course PHY101 Physics)

;; Course titles / credits as related facts
(CourseInfo CS101 IntroProgramming 3)
(CourseInfo CS201 DataStructures 4)
(CourseInfo MATH101 CalculusI 3)
(CourseInfo PHY101 Mechanics 3)

;; Students
(Student Hana)
(Student Elias)
(Student Meron)
(Student Yonas)

;; Enrollments
(Enrolled Hana CS101)
(Enrolled Hana MATH101)
(Enrolled Elias CS101)
(Enrolled Elias CS201)
(Enrolled Meron PHY101)
(Enrolled Yonas CS101)
(Enrolled Yonas CS201)
(Enrolled Yonas MATH101)

;; Teaches relation
(Teaches DrAbebe CS101)
(Teaches DrAbebe CS201)
(Teaches DrSara MATH101)
(Teaches DrJohn PHY101)

;; ---- Queries ----

!(match &self (Student $s) $s)
;; Expected: Hana, Elias, Meron, Yonas

!(match &self (Course $c ComputerScience) $c)
;; Expected: CS101, CS201

!(match &self (Enrolled Hana $course) $course)
;; Expected: CS101, MATH101

!(match &self (Teaches DrAbebe $course) $course)
;; Expected: CS101, CS201

!(match &self (Enrolled $student CS101) $student)
;; Expected: Hana, Elias, Yonas

;; Structured output:
!(match &self (Lecturer $lec $dept)
        (Faculty $lec in $dept))
;; Expected: (Faculty DrAbebe in ComputerScience), ...

;; Join-like reasoning with a rule:
(= (student-department $student $dept)
   (match &self (Enrolled $student $course)
          (match &self (Course $course $dept)
                 (DeptOf $student $dept))))

!(student-department Hana $d)
;; Expected: (DeptOf Hana ComputerScience), (DeptOf Hana Mathematics)

(= (students-of $lecturer $student)
   (match &self (Teaches $lecturer $course)
          (match &self (Enrolled $student $course)
                 $student)))

!(students-of DrAbebe $s)
;; Expected: Hana, Elias, Yonas (and possibly duplicates across courses)

;; How this works:
;; Facts describe the university domain.
;; match retrieves direct facts.
;; Nested match inside rules combines related facts.

;; Exercises:
;; 1. Easy: list all Mathematics courses.
;; 2. Medium: find all courses Meron is enrolled in.
;; 3. Challenge: write a rule for (course-mates $a $b) sharing a course.
