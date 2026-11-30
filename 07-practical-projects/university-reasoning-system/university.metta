;; ============================================================
;; Project: University Reasoning System
;; Run: metta-py 07-practical-projects\university-reasoning-system\university.metta
;; ============================================================

(Department ComputerScience)
(Department Mathematics)

(Lecturer DrAbebe ComputerScience)
(Lecturer DrSara Mathematics)

(Course CS101 ComputerScience)
(Course CS201 ComputerScience)
(Course MATH101 Mathematics)

(Teaches DrAbebe CS101)
(Teaches DrAbebe CS201)
(Teaches DrSara MATH101)

(Student Hana)
(Student Elias)
(Student Yonas)

(Enrolled Hana CS101)
(Enrolled Hana MATH101)
(Enrolled Elias CS101)
(Enrolled Yonas CS101)
(Enrolled Yonas CS201)

;; Prerequisite: CS201 requires CS101
(Prerequisite CS201 CS101)

;; Students of a lecturer
(= (students-of $lecturer $student)
   (match &self (Teaches $lecturer $course)
          (match &self (Enrolled $student $course)
                 $student)))

!(students-of DrAbebe $s)
;; Expected: Hana, Elias, Yonas (duplicates possible across courses)

;; Completed prerequisite?
(= (has-prereq $student $course)
   (match &self (Prerequisite $course $need)
          (match &self (Enrolled $student $need)
                 True)))

!(has-prereq Yonas CS201)
;; Expected: True

!(has-prereq Hana CS201)
;; Expected: True   ; Hana enrolled in CS101

;; Can take advanced course if prerequisite satisfied
(= (can-take $student $course)
   (if (has-prereq $student $course)
       (Allowed $student $course)
       (Blocked $student $course missing-prereq)))

!(can-take Yonas CS201)
;; Expected: (Allowed Yonas CS201)

!(can-take Elias CS201)
;; Expected: (Allowed Elias CS201)

;; Department of a student via enrollment
(= (student-dept $student $dept)
   (match &self (Enrolled $student $course)
          (match &self (Course $course $dept)
                 (DeptOf $student $dept))))

!(student-dept Hana $d)
;; Expected: (DeptOf Hana ComputerScience), (DeptOf Hana Mathematics)
