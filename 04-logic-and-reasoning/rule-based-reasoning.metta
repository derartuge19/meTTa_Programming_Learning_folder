;; ============================================================
;; Module 04 — Rule-based reasoning (classification)
;; Run: metta-py 04-logic-and-reasoning\rule-based-reasoning.metta
;; ============================================================

;; Situation facts:
(Temp Day1 38)
(Temp Day2 29)
(Temp Day3 31)
(Rain Day1 no)
(Rain Day2 yes)
(Rain Day3 no)

;; Classification rules:
(= (weather-class $day)
   (match &self (Temp $day $t)
          (match &self (Rain $day $r)
                 (classify $t $r))))

(= (classify $t $r)
   (if (and (> $t 35) (== $r no))
       HeatAlert
       (if (and (< $t 30) (== $r yes))
           CoolRainy
           Normal)))

!(weather-class Day1)
;; Expected: HeatAlert

!(weather-class Day2)
;; Expected: CoolRainy

!(weather-class Day3)
;; Expected: Normal

;; How this works:
;; 1. weather-class finds temperature and rain facts for a day.
;; 2. classify applies logical thresholds.
;; 3. The result is a derived category symbol.

;; This is a tiny expert-system style pattern.

;; Exercises:
;; 1. Easy: change Day3 temp and predict the class.
;; 2. Medium: add a Windy fact and a new class.
;; 3. Challenge: explain each inference step for Day1 in writing.
