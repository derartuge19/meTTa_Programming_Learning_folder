;; ============================================================
;; Project: Simple Recommendation System
;; Run: metta-py 07-practical-projects\simple-recommendation-system\recommendation.metta
;; ============================================================

;; Users and interests
(Interest Hana programming)
(Interest Hana logic)
(Interest Elias ai)
(Interest Elias programming)
(Interest Meron design)

;; Items: (Item id tag level)
(Item MeTTaBasics programming beginner)
(Item PatternMatching logic beginner)
(Item NeuralNets101 ai beginner)
(Item HyperonOverview ai intermediate)
(Item UiSketching design beginner)
(Item AdvancedRecursion programming advanced)

;; Recommend items that share a tag with the user
(= (recommend $user $item)
   (match &self (Interest $user $tag)
          (match &self (Item $item $tag $level)
                 (Rec $item $tag $level))))

!(recommend Hana $r)
;; Expected: (Rec MeTTaBasics programming beginner),
;;           (Rec AdvancedRecursion programming advanced),
;;           (Rec PatternMatching logic beginner)

!(recommend Elias $r)
;; Expected: AI and programming items for Elias

!(recommend Meron $r)
;; Expected: (Rec UiSketching design beginner)

;; Beginner-only recommendations
(= (recommend-beginner $user $item)
   (match &self (Interest $user $tag)
          (match &self (Item $item $tag beginner)
                 $item)))

!(recommend-beginner Hana $i)
;; Expected: MeTTaBasics, PatternMatching

;; How KB + rules work together:
;; Knowledge base stores interests and item metadata.
;; Rules do not "learn"; they match overlapping tags and return items.
