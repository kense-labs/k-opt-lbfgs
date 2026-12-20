---- MODULE Contract ----
\* sync: 31e95cb5d249c9a885e9be24eed854b4ef4806c3
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@31e95cb
\* anchor accepted: verification/model.k:5@31e95cb
\* anchor post: verification/model.k:5@31e95cb
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9,10,11,12}
Observed == {7,8,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@31e95cb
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
