# Independent semantic review

The displayed proof is sound for every ordinary decomposition with at most
19 slots. It covers zero and repeated factors. At a rank-four direction x,
each matrix-rank floor gives weight at least four. Two weight-four modes
are tight; their active slot groups are disjoint because x lies in its own
radical. Both groups also force the third factor family to vanish at x on
their slots.

If the third weight is four, tightness makes its four-slot group disjoint
from the other two and forces two factor families to vanish on the full
radical there. In one chosen mode, two distinct four-slot groups therefore
vanish on the radical, leaving at most 19−8=11 live factors in that
restriction. If the third weight is five, the near-tight lemma chooses
one common opposite family vanishing on the radical throughout that
five-slot group. The corresponding tight four-slot group is disjoint and
also vanishes in that family, leaving at most 19−9=10 live factors. Both
counts contradict the existing lower bound 12 on the radical restriction.

The exact formal premise is
`Sl3Rank.Sl3.rrank_radical_ge_12` in
[LowerBound.lean](../../../lean/Sl3Rank/LowerBound.lean), which quantifies
over all 49 rank-four directions. The actual symmetric trace tensor
permits restriction in each of the three modes. No rank-18 lower bound,
nonzero-factor clause, code classification, pencil bound, or extra
independence condition is needed.

The positive threshold clause is equivalent to the desired implication
under the established weight-four floors: failure of both threshold-five
outputs means the two weights equal four, so threshold six in the third
mode follows. Encoder counter semantics and formal packet admission remain
Agent1/Agent3 responsibilities.

The [independent audit](independent_audit.py) reconstructs actual 3×3
commutators and trace without importing the primary verifier. Exhaustive
row spans and exhaustive byte-vector kernels check every direction and
radical, including x itself. It also checks all 512 coefficients of six
known 19-term witnesses and all 147 proposed inequalities in all three
trace modes. The recorded class split is 21 rank-one nilpotents and 28
idempotent semisimple matrices. The audit does not itself re-prove the
already formal local lower12 theorem and does not claim a new numerical
rank bound. Finite Lean specialization is pending.

```
PYTHONDONTWRITEBYTECODE=1 python3 proofs/sl3_F_2/cross_mode_rank4_18/independent_audit.py
```
