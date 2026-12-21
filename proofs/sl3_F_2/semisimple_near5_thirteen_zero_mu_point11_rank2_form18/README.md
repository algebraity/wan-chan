# Cartan four/five pair in zero-mu weight eleven with active A rank two

In the precise zero-mu SEM13 branch, suppose C(x)=11 and the active A_H restrictions on W have rank two. The [reviewed large-support form](../semisimple_near5_thirteen_zero_mu_large_support18/README.md) leaves this as one of two weight-eleven rank alternatives. This supplement proves a necessary Cartan point profile and a conditional transfer to mu one. It does not exclude weight eleven or its active-rank-three alternative.

Use the original outside set I5, C(x)-active selected set H11 and its complement G2. A_I(x)=1, A_J(x)=0, B_I|W=0 and C_I|W=P c with c(x)=0. Let E be the common kernel of A_H|W. It has dimension two and contains x. On E_A×V_B×V_C at most I5+G2 remain, so an inherited rank-eight pencil excludes four of the seven planes through x. The remaining three are the actual Cartan planes, whose other two nonzero points u,z=x+u are both SEM. The source checks all28×3 physical planes and both ordered choices of u,z.

## A tight-four/near-five pair and the full two-column image

At u and z all H first factors vanish. Their original I5 active supports are complementary, and the G2 first evaluations agree because A_G(x)=0. Thus the two full A point weights sum5+2j, where j<=2 counts active G slots at either point. Both actual matrix ranks are four. Their sum must be at least eight, so the only possibility is j=2 with paired weights4,5. Name u the tight-four point and z the near-five point. The outside I first supports have sizes two and three respectively, and both G first evaluations are one.

On E_A×W_B×V_C only G2 remains. The actual full third flattening image D_E has dimension two and lies in span(C_G). Hence the two original full C_G columns are independent and span exactly D_E. This is a full output statement, retaining every third-factor lift. Tight A_u4 also puts both full B_G columns in Ann(W_u). No global optimality or selected thirteen-term minimality is used.

## If c(u)=1, the near-five point transfers to mu one

Assume c(u)=1; then c(z)=1. On the two outside I slots active at tight u, C_i(u)=P_i. Tightness puts these C factors in Ann(W_u), forcing P_i=0 there. The nonzero outside relation P is therefore supported inside the other three I slots, active at z. Unit kernels remain allowed by this proof; their later exclusion would require a separately stated optimality argument.

At near A_z5, one opposite active family must annihilate W_z. It cannot be C, since some active outside C_i(z)=P_i is nonzero and z belongs to W_z. Therefore every active B factor annihilates W_z. This includes both G slots and the three z-active outside slots.

The actual Cartan identities, checked literally in all168 ordered physical pairs, are

`Ann(W_u) intersect Ann(W_z) = D_E`,

`Ann(W_x) intersect D_E = 0`,

and the two planes `Ann(W_x) intersect Ann(W_u)` and `Ann(W_x) intersect Ann(W_z)` are complementary inside Ann(W_x). The two full B_G columns are independent because their W restrictions carry a rank-two partial slice. They therefore span exactly D_E as well.

The five B factors on the A_z5 support annihilate W_z. Analytic SEM12 closure gives selected B radical-live at least thirteen there, so its live count is exactly thirteen. Its outside five-column kernel is the original P, supported on the three outside I slots: the G columns span D_E and the remaining three columns span the complementary two-plane in Ann(W_z). The other outside point evaluations at z are precisely P, since C_G(z)=0 and C_I(z)=P. Thus this is a precise SEM13 mu-one orientation at the second SEM input z, with the same original full factors. No mu-one exclusion is asserted.

The case c(u)=0 remains separate. The package does not silently turn a pair of SEM point weights4/5 into an already-excluded FLAG configuration.

## Replay and scope

The replay checks168 ordered actual Cartan pairs, their full radicals, exact two-dimensional output and complementary annihilator identities; the complete two scalar support profiles; and all70 outside first/kernel markers including units. All original full lifts, zeros and repeated factors remain allowed. The parent analytic SEM12/FLAG dependency is explicit; no minimum-six or global lower-eighteen premise is added.

Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point11_rank2_form18/verify.py`. Freeze and ordinary round-trip pass. Data SHA256 `7498ea1270178266fc823544d5acfd149907add010333c5c85db667113dd6db0`; source SHA256 `db341ff90dbdc8253cfdbf8c786b5ee8451fc97782ec1131a74d484fe2660ce6`.

Independent analytic review passes; formal composition remains pending. There is no solver, production or global rank change. The certified ordinary interval remains18–19.
