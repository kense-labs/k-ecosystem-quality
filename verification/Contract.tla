---- MODULE Contract ----
\* sync: 4232c3c9c883ca66594b272240c35e8351d1f619
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4232c3c
\* anchor accepted: verification/model.k:5@4232c3c
\* anchor post: verification/model.k:5@4232c3c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {14}
Observed == {14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4232c3c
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
