# Actual original outside-plus-active rank tradeoff

`Sl3Rank.Sl3.Sem12OutsideActive.actual_sem_outside_active_both_full_spans_ge_seven`
formalizes the first universal assertion of the analytic README. For every
ordinary full decomposition `D` of the actual binary tensor, an actual SEM
input `x`, exactly twelve original second-family factors live on `W_x`,
and second-family point weight at least five, both full original opposite
families on `I union K` span dimension at least seven. Here `I` is exactly
the original complement of the twelve selected slots and `K` is exactly
the original point-active support. Neither is supplied as a normal-form
premise. Original zero factors, repeated columns and all full lifts are
retained.

The formal theorem is slightly stronger than the at-most-eighteen
analytic statement: it does not require an upper bound on decomposition
length. Its only point-weight condition is `k >= 5`. The existing true
intrinsic rank-twelve lower bound applies at any length when the selected
live support is exactly twelve.

Suppose the full first-family span on `I union K` had rank at most six.
Lean constructs its common input kernel `H` and proves by rank-nullity
that `dim H >= 2`. Since `H` is contained in the kernel of all outside
full first factors, the previously proved actual SEM12 extraction puts
it inside the actual radical and excludes `x` from it. Choose a genuine
two-plane `U` in this unknown `H`.

All original outside and point-active first factors vanish on `U` by its
definition. Consequently the same full expression, restricted to `U`,
has only the original selected-minus-active support, of size `12-k <=7`.
The frozen complete actual avoiding-plane theorem gives rank at least
eight for this arbitrary `U`. This contradiction proves first-family
rank at least seven. Exchanging the complete first and third families
proves the other inequality while preserving the selected middle family
and its original supports. The final theorem converts the full row
matrix ranks into the dimensions of the spans of the full original
eight-coordinate covectors.

The generic actual rank tradeoff, with an explicit universal avoiding-
plane floor, has exactly the five inherited rank-twelve axioms. The two
complete actual SEM versions have exactly the 75 inherited qualified
axioms of the frozen actual pencil bridge: the standard three, seventy
old pencil certificates, and E12/H1 for the true restriction lower bound
twelve. There is no new native premise, FLAG-five premise, or global
rank-eighteen lower-bound premise.

The [fresh reproducer](../../../code/sl3_F_2/verify_sem12_outside_active_rank_lean.py)
rebuilds `RankTradeoff.lean` in isolation over all 35 authenticated fresh
SEM12/point-five objects. It authenticates their source, object, log,
input, cached dependency and reproducer pins before and after the new
build. It also preserves the prior frozen point-five receipt and checks
the three new public axiom sets exactly. The new
[machine receipt](../../../lean/sl3_F_2/semisimple_minimal12_outside_active_span18/rank_tradeoff_verification.json)
records this precise scope; it does not claim to have freshly rebuilt
the 35 dependencies again.

The remaining point-six assertions of the analytic README, including
outside six-column independence, full active rank five and active-line
transversality, still need their own formal composition. This theorem
provides an unconditional actual original-factor input to that work. It
does not establish the whole SEM12 completion exclusion, an intrinsic
rank-thirteen bound, exact global tensor rank, or an extension-field
result. No solver or production state is altered.
