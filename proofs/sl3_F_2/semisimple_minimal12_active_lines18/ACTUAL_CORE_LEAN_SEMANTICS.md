# Actual SEM12 opposite live floors and active radical-line ranks

`ActualCore.lean` formalizes the original-factor completion floors and
active radical-rank conclusions of this analytic package. The public
actual SEM theorems require an ordinary full decomposition of `tau` of
length at most eighteen, an actual rank-four SEM input, and exactly
twelve live original middle-family slots on its actual radical. No
original factor is assumed nonzero or distinct, and no full lift or
selected support is supplied as a normal-form premise.

`actual_sem_live12_opposite_lives_ge_thirteen` proves that both other
original factor families have at least thirteen live slots on that
radical. This is a full-completion support statement conditional on the
chosen family attaining twelve. The intrinsic lower bound used in its
proof is the existing sharp twelve, not an intrinsic thirteen. The
generic strict radical-live-pair theorem, actual matrix rank four and
the bound `r <=18 <12+2*4` rule out another mode also attaining twelve.

`pointActive D x` is the exact original middle-family point-active
support. `fullActive D f x` retains the full eight-coordinate original
opposite factors on those slots. `restrictedActive` restricts those
same full columns by the actual chosen basis rows of `W_x`; it is not a
substituted local algorithm or projected normal form.

If an opposite active restriction matrix had rank zero at a selected
point weight at least six, all of those original active factors would
annihilate the whole actual radical. Their slots would be disjoint from
that opposite family's live support, yielding `live + point_weight <=r`.
The proved opposite floor thirteen contradicts `r <=18` and point
weight at least six. Thus both active restricted ranks are positive.

The actual full contraction is proved equal to the product of the two
original full active matrices, using the original point-active support
and the complete tensor identity. Actual radical basis rows annihilate
that contraction on both sides. The existing generic two-sided matrix
radical-defect theorem consequently proves

`4 + rank(A_active restricted to W) + rank(C_active restricted to W)
 <= point_weight`.

At selected point weight six, positivity forces both ranks to be exactly
one. At point weight seven, at least one is exactly one. These conclusions
are public in `actual_sem_point6_active_both_rank_one` and
`actual_sem_point7_one_active_rank_one`. The complete 28-center physical
cover and kernel-checked actual slice ranks supply all physical SEM
inputs; no arbitrary `GL8` normalization is assumed.

The generic support and defect gates use exactly the standard three
axioms. The actual completion-floor and line-rank theorems use exactly
five qualified axioms: the standard three plus the existing E12/H1
certificates for the true intrinsic lower bound twelve. They use none of
the inherited seventy pencil certificates, none of the FLAG-thirteen
native premise, and no new native premise. The imported finite context
facts are used only to establish actual rank four and center coverage.

The [fresh reproducer](../../../code/sl3_F_2/verify_sem12_active_lines_actual_lean.py)
rebuilds the new source in isolation over the 35 authenticated earlier
fresh SEM12/point-five objects. It authenticates the complete prior
source, object, log, input, cached dependency and reproducer inventories
before and after the new build, preserves the prior receipt, and checks
all nine new public axiom sets exactly. See the
[machine receipt](../../../lean/sl3_F_2/semisimple_minimal12_active_lines18/actual_core_verification.json).

The remaining claims in the full analytic README—full active rank five,
nonzero selected opposite columns, line-support lower bounds, literal
seven-value line parametrizations and marker parity—still require their
later formal composition. This core does not establish the whole SEM12
completion exclusion or an intrinsic rank-thirteen bound. It changes no
solver or production state, and claims no exact global rank or
extension-field result.
