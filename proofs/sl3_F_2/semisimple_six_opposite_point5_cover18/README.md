# Further point-weight constraints in the semisimple twelve-live branch

In an actual ordinary eighteen-term decomposition, let a selected odd code
family A have weight six at a semisimple rank-four point x. Put W=ker(M_x),
and suppose the opposite family B is exactly twelve-live on W. The existing
[semisimple-six cover](../semisimple_six_minimal_live18/README.md) gives the
complete four binary anchors, confines C's point support to A's six active
slots I, and shows weight_C(x) is five or six.

This refinement proves weight_B(x)>=5. In every one of the four anchors,
weight_B(x)=5 forces weight_C(x)=6 and C to be exactly thirteen-live on W.
Equivalently C point weight five forces B point weight at least six.
At code19/s=1 and code20/s=1, B point weight is at least six regardless of
C's choice. No contradictory conclusion is asserted for the remaining
weight-six or larger supports. No other factor-family minimum-six premise
is used, and this proves no global tensor-rank bound.

## Necessary near-tight support conditions

The minimal B restriction makes its twelve live slots exactly the complement
O of I. The complete binary radical cover also gives A radical live at least
sixteen, hence at most two A factors vanish on W. If B point weight were four,
its tight contraction would require four active A factors annihilating W.
That is impossible. Its point weight is therefore at least five.

Suppose B point weight is five, with active support H. Since B vanishes on W
in I and x belongs to W, H is contained in O. The generic radical-defect
inequality says the active A and C restriction ranks sum to at most one.
A has at most two global W-zero factors, so its five active restrictions
cannot all vanish. Its active restriction rank is consequently one and
the five C factors vanish on W.

C has at most thirteen live factors on W. The radical-live pair theorem
forbids C from also attaining twelve-live alongside B; the inherited floor
twelve therefore gives C radical live exactly thirteen. The image of the
rank-four B contraction is Ann(W), contained in the span of its five active
A factors. Restriction of that span to W has rank one, so the full five
A factors have rank exactly five. These rank/image arguments hold over an
arbitrary field under the corresponding symmetric-tensor and live premises.

## Complete binary five-support cover

Write q_t for the canonical selected columns and U=M(W) for its transported
radical. The previously complete radical counts are31,31,1,31 at code19/s=1,
code19/s=6, code20/s=1 and code20/s=4. Every B5 support is a five-subset H of
O whose selected q_t are independent and whose restrictions to U lie in
one binary line. Zero restrictions are permitted in H. Enumerating all792
five-subsets at each candidate gives respectively0,12,0,6 supports, on
respectively0,8,0,6 distinct radical candidates.

An independent grouping by the nonzero restriction line plus all zero slots
checks the same exhaustive support list. None of the fourteen eligible
radical candidates is in the complete C5 omitted-slot cover. Thus B5 and C5
cannot occur together. Since C's already proved point weight is five or six,
B5 forces C6. The result retains all twelve code19/s=6 and six code20/s=4
support choices and does not identify different supports at the same radical.

[verify.py](verify.py) checks all94 radical candidates and74448 five-subsets,
every selected rank/restriction condition, and the disjointness from the
complete C5 cover. It writes [data.json](data.json) and
[verification.json](verification.json), calls no solver, and leaves both
frozen dependency tables unchanged. The binary enumeration is not extended
to the algebraic closure. Independent review and formal composition remain
pending; the certified ordinary interval remains18–19.
