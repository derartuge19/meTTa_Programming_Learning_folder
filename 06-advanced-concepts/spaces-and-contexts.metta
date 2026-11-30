;; ============================================================
;; Module 06 — Spaces and contexts
;; Run: metta-py 06-advanced-concepts\spaces-and-contexts.metta
;; ============================================================

;; &self is the default program space.
(GlobalFact 1)

!(match &self (GlobalFact $x) $x)
;; Expected: 1

;; Create isolated spaces for separate contexts:
!(bind! &worldA (new-space))
!(bind! &worldB (new-space))

!(add-atom &worldA (Located Robot Kitchen))
!(add-atom &worldB (Located Robot Garden))

!(match &worldA (Located Robot $place) $place)
;; Expected: Kitchen

!(match &worldB (Located Robot $place) $place)
;; Expected: Garden

;; Contexts stay separate:
!(match &worldA (Located Robot Garden) True)
;; Expected: empty (no match)

;; How this works:
;; Spaces are containers of atoms.
;; Binding names like &worldA gives you a handle to query/update that container.
;; This supports contextual knowledge without mixing worlds.

;; Exercises:
;; 1. Easy: add another atom to &worldA and match it.
;; 2. Medium: create &worldC with two facts.
;; 3. Challenge: explain why separate spaces help multi-agent sims.
