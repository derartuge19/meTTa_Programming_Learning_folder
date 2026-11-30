;; ============================================================
;; Module 05 — Lists with Cons/Nil
;; Run: metta-py 05-types-and-data-structures\lists.metta
;; ============================================================

;; Explicit list constructors (clear and portable):
;;   Nil              empty list
;;   (Cons head tail) non-empty list

(= (head (Cons $h $t)) $h)
(= (tail (Cons $h $t)) $t)
(= (is-empty Nil) True)
(= (is-empty (Cons $h $t)) False)

!(head (Cons A (Cons B Nil)))
;; Expected: A

!(tail (Cons A (Cons B Nil)))
;; Expected: (Cons B Nil)

!(is-empty Nil)
;; Expected: True

!(is-empty (Cons A Nil))
;; Expected: False

;; Length with guarded recursion:
(= (len $xs)
   (if (== $xs Nil)
       0
       (+ 1 (len (tail $xs)))))

!(len Nil)
;; Expected: 0

!(len (Cons A (Cons B (Cons C Nil))))
;; Expected: 3

;; How this works:
;; Lists are ordinary expression trees.
;; Functions pattern-match on Cons/Nil.

;; Exercises:
;; 1. Easy: build (Cons 1 (Cons 2 Nil)) and get head.
;; 2. Medium: write (second $xs) using head/tail.
;; 3. Challenge: write (contains $x $xs) recursively with if/==.
