---- MODULE Contract ----
\* sync: 7bef0bfd1d88c0813c263b039f8aafb94f87cfe3
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7bef0bf
\* anchor accepted: verification/model.k:5@7bef0bf
\* anchor post: verification/model.k:5@7bef0bf
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,12,18,24,30}
Observed == {6,12,18,24,30}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7bef0bf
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
