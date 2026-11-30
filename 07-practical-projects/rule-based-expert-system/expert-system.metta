;; ============================================================
;; Project: Rule-Based Expert System (study advisor)
;; Run: metta-py 07-practical-projects\rule-based-expert-system\expert-system.metta
;; ============================================================

;; Facts: (StudyHours id n), (SleepHours id n), (PendingAssignment id yes/no)

(StudyHours S1 10)
(SleepHours S1 4)
(PendingAssignment S1 yes)

(StudyHours S2 3)
(SleepHours S2 8)
(PendingAssignment S2 yes)

(StudyHours S3 6)
(SleepHours S3 7)
(PendingAssignment S3 no)

(StudyHours S4 2)
(SleepHours S4 5)
(PendingAssignment S4 no)

(= (advice $id)
   (match &self (StudyHours $id $study)
          (match &self (SleepHours $id $sleep)
                 (match &self (PendingAssignment $id $pending)
                        (decide $study $sleep $pending)))))

;; Priority order inside decide:
;; 1) very low sleep -> RestFirst
;; 2) high study + low sleep -> BurnoutRisk
;; 3) pending assignment + low study -> NeedsFocus
;; 4) otherwise OnTrack
(= (decide $study $sleep $pending)
   (if (< $sleep 5)
       RestFirst
       (if (and (> $study 8) (< $sleep 6))
           BurnoutRisk
           (if (and (== $pending yes) (< $study 4))
               NeedsFocus
               OnTrack))))

!(advice S1)
;; Expected: RestFirst          ; sleep 4 < 5

!(advice S2)
;; Expected: NeedsFocus         ; pending yes and study 3 < 4

!(advice S3)
;; Expected: OnTrack

!(advice S4)
;; Expected: OnTrack            ; sleep 5 is not < 5; study low but no pending

;; Step-by-step for S1:
;; StudyHours=10, SleepHours=4, Pending=yes
;; (< 4 5) is True -> RestFirst
