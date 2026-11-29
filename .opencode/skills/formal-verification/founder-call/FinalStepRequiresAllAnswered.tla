---- MODULE FinalStepRequiresAllAnswered ----
EXTENDS Naturals

\* The founder-call qualification wizard (app/[lang]/free-tools/_components/founder-call-form)
\* has 4 choice questions and then a final step (FINAL == 4).
FINAL == 4

VARIABLE step
VARIABLE ans0
VARIABLE ans1
VARIABLE ans2
VARIABLE ans3

vars == <<step, ans0, ans1, ans2, ans3>>

Init == /\ step = 0
       /\ ans0 = FALSE
       /\ ans1 = FALSE
       /\ ans2 = FALSE
       /\ ans3 = FALSE

\* The user goes back one question. Answers stay remembered.
YouPressBack == /\ step > 0
             /\ step' = step - 1
             /\ UNCHANGED <<ans0, ans1, ans2, ans3>>

\* The user answered the current question and moved on to the next one.
\* (An answer is a concrete pick, or typed free text for the "other" option.)
YouMoveFrom0 == /\ step = 0
              /\ ans0 = TRUE
              /\ step' = 1
              /\ UNCHANGED <<ans0, ans1, ans2, ans3>>

YouMoveFrom1 == /\ step = 1
              /\ ans1 = TRUE
              /\ step' = 2
              /\ UNCHANGED <<ans0, ans1, ans2, ans3>>

YouMoveFrom2 == /\ step = 2
              /\ ans2 = TRUE
              /\ step' = 3
              /\ UNCHANGED <<ans0, ans1, ans2, ans3>>

YouMoveFrom3 == /\ step = 3
              /\ ans3 = TRUE
              /\ step' = FINAL
              /\ UNCHANGED <<ans0, ans1, ans2, ans3>>

\* The user provided an answer for the current question.
YouAnswer0 == /\ step = 0
             /\ ans0' = TRUE
             /\ UNCHANGED <<step, ans1, ans2, ans3>>

YouAnswer1 == /\ step = 1
             /\ ans1' = TRUE
             /\ UNCHANGED <<step, ans0, ans2, ans3>>

YouAnswer2 == /\ step = 2
             /\ ans2' = TRUE
             /\ UNCHANGED <<step, ans0, ans1, ans3>>

YouAnswer3 == /\ step = 3
             /\ ans3' = TRUE
             /\ UNCHANGED <<step, ans0, ans1, ans2>>

Next == YouMoveFrom0 \/ YouMoveFrom1 \/ YouMoveFrom2 \/ YouMoveFrom3
      \/ YouPressBack
      \/ YouAnswer0 \/ YouAnswer1 \/ YouAnswer2 \/ YouAnswer3

Spec == Init /\ [][Next]_vars

\* A visitor reaches the final step only after every qualifying question has an answer.
FinalOnlyAfterAllAnswered == step # FINAL \/ (ans0 = TRUE /\ ans1 = TRUE /\ ans2 = TRUE /\ ans3 = TRUE)
====

