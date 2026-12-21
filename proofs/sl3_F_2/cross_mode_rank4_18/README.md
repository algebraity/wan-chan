# Two tight rank-four modes force weight at least six in the third mode

For any ordinary decomposition of the actual sl3(F2) trace tensor with at most nineteen terms, let w_A(x), w_B(x), w_C(x) be its three factor-family weights at a nonzero direction x of contraction rank four. If two weights equal four, the third is at least six. Thus the result applies in particular to the active length-eighteen search, including zero or repeated factors.

There are exactly 49 such directions. They are the 21 rank-one nilpotents and 28 semisimple rank-four directions in the existing finite classification. We use the already proved centralizer restriction bound `rrank_radical_ge_12`: if R=ker τ(x,−,−), then the restriction to R in any one mode has ordinary rank at least twelve. Symmetry transports this to all three modes. No rank-eighteen minimality, nonzero factor premise, pencil bound or three-dimensional restriction bound is required.

## Proof

By symmetry suppose w_A(x)=w_B(x)=4, and let G_A,G_B be their active slot sets. Both are tight factorizations of the rank-four slice. The tight-slice radical lemma implies that B_t and C_t vanish on R for every t∈G_A, and A_t and C_t vanish on R for every t∈G_B. Since x∈R, the groups G_A and G_B are disjoint, and neither intersects the C-active group G_C. Matrix rank gives |G_C|≥4.

If |G_C|=4, its slice is tight as well. Thus A_t and B_t vanish on R for t∈G_C. In family A, every slot in G_B∪G_C vanishes on R. These are eight distinct slots. Therefore at most nineteen minus eight, namely eleven, first factors can contribute to the restriction in mode A. This gives restricted tensor rank at most eleven, contradicting the certified lower bound twelve.

If |G_C|=5, this is a near-tight factorization of the rank-four slice. The established near-tight radical lemma says either every active A_t vanishes on R, or every active B_t vanishes on R. In the first alternative, A vanishes on R at all five G_C slots and also at the four G_B slots by B-tightness. These groups are disjoint, so at most ten first factors can contribute, contradicting restricted rank at least twelve. In the second alternative the same argument uses family B and the disjoint groups G_A,G_C. Both alternatives are impossible.

Hence |G_C|≥6. The argument relies only on the displayed slot counts and certified local restriction rank; it permits zero and repeated terms throughout.

## Exact finite data and proposed encoding

`directions.json` records all49 actual rank-four directions and full radical bases, reconstructed directly using packed3×3 matrix multiplication. `verify.py` verifies every contraction rank and radical by exhaustive binary row-span and radical enumeration, and checks all147 proposed positive counter clauses on eighteen genuine rank-nineteen all-mode controls. The 512 actual tensor coefficients of every control are checked independently.

For each direction x and each choice of third mode C, the necessary clause is

(at least5 A(x)) OR (at least5 B(x)) OR (at least6 C(x)).

The other two clauses are obtained by permuting which mode has threshold six. There are147 clauses in all. They are positive uses of threshold outputs; the existing one-direction counter is sufficient because each asserted output implies its threshold and any genuine family assignment extends using intended thresholds. Counter variable allocation and packet admission belong to Agent1 after Agent3 checks the theorem and composition.

Formalization is pending. No packet or global rank bound is admitted by this analytic result. The required restricted-rank lower bound is a certified F2 tensor-rank statement and does not automatically lift to extension fields.
