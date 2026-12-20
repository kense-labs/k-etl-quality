---- MODULE Contract ----
\* sync: 92f0ce15d71d23c3c873242d70647465a743e4f6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@92f0ce1
\* anchor accepted: verification/model.k:5@92f0ce1
\* anchor post: verification/model.k:5@92f0ce1
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,9,10,11,13,17,18,19,20,21,22,23}
Observed == {1,9,10,11,13,17,18,19,20,21,22,23}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@92f0ce1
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
