---- MODULE Contract ----
\* sync: 0773870e5c8aacadbd34ca29db7435321ac19f39
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:7@0773870
\* anchor accepted: verification/model.k:7@0773870
\* anchor post: verification/model.k:7@0773870
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,14,15}
Observed == {2,3,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:7@0773870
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
