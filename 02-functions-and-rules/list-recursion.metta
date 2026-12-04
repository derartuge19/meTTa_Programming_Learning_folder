;; ============================================================
;; Module 02 — List recursion
;; Run: metta-py 02-functions-and-rules\list-recursion.metta
;; ============================================================

;; Recursion over Cons/Nil lists (same idea as loops over arrays).

(= (head (Cons $h $t)) $h)
(= (tail (Cons $h $t)) $t)

;; Length
(= (len $xs)
   (if (== $xs Nil)
       0
       (+ 1 (len (tail $xs)))))

!(len Nil)
;; Expected: 0

!(len (Cons a (Cons b (Cons c Nil))))
;; Expected: 3

;; Sum of numeric list
(= (sum-list $xs)
   (if (== $xs Nil)
       0
       (+ (head $xs) (sum-list (tail $xs)))))

!(sum-list (Cons 1 (Cons 2 (Cons 3 Nil))))
;; Expected: 6

;; Contains?
(= (contains $x $xs)
   (if (== $xs Nil)
       False
       (if (== (head $xs) $x)
           True
           (contains $x (tail $xs)))))

!(contains b (Cons a (Cons b (Cons c Nil))))
;; Expected: True

!(contains z (Cons a (Cons b Nil)))
;; Expected: False

;; Append two lists
(= (append $xs $ys)
   (if (== $xs Nil)
       $ys
       (Cons (head $xs) (append (tail $xs) $ys))))

!(append (Cons 1 (Cons 2 Nil)) (Cons 3 Nil))
;; Expected: (Cons 1 (Cons 2 (Cons 3 Nil)))

;; How this works:
;; Base case: empty list Nil.
;; Recursive case: process head, recurse on tail.

;; Exercises:
;; 1. Easy: compute len of a 4-item list.
;; 2. Medium: write (product-list $xs).
;; 3. Challenge: write (count $x $xs) how many times $x appears.
