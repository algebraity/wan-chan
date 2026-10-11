# Actual-field activity-cap transfer

Status: all four generic lemmas in `ActivityTransfer.lean` are kernel checked. No numerical alignment identity or finite activity table is assumed proved by this module.

This module formalizes [the analytic row-inclusion argument](../../../proofs/P_6_3/activity_cap_transfer/proof.md). Its premise is the actual `F3` equality `C[t,a,j] = sum_b W[t,a,b]*K[t,b,j]`, with the same member index `t`. Values two remain field scalars. Distributing finite field sums proves that activity on an included row forces activity on a row of the corresponding containing member. Summing the resulting indicator inequalities transfers an `ActivityCap` from `K` to `C`, including the zero restricted functional.

No inverse for `W`, rank argument, permutation, or correctness of a basis-finding algorithm is a premise. These generic lemmas apply to the separately supplied original-certificate alignment witnesses only after all their actual field equalities and the common activity table have been kernel checked.

The only axioms are `propext`, `Classical.choice`, and `Quot.sound`. This generic result approves no search packet by itself.
