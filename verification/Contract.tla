---- MODULE Contract ----
\* sync: 36cc0de4b64093c3fedb6141fa9267d33aa44a9d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@36cc0de
\* anchor accepted: verification/model.k:5@36cc0de
\* anchor post: verification/model.k:5@36cc0de
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,5,6,9,10,12,13,14,17,18,20,21,22,25,26,29,30}
Observed == {1,2,5,6,9,10,12,13,14,17,18,20,21,22,25,26,29,30}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@36cc0de
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
