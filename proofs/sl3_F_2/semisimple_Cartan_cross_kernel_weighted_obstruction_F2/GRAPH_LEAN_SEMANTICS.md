# Exact semantic scope of the standalone graph formalization

The reviewed small-residual argument reaches an invertible graph between
two three-dimensional quotient spaces. Once the actual matching commuting
axes and six independent off-diagonal physical images are established, its
coordinate output is exactly `v_i (Lv)_j` for the six ordered pairs with
distinct indices. The new Lean file
[Graph.lean](../../../lean/sl3_F_2/semisimple_Cartan_cross_kernel_weighted_obstruction_F2/Graph.lean)
formalizes this coordinate statement for every arbitrary full-rank binary
three-by-three matrix. It does not assume the matrix is a member of the
analytic JSON list, and does not choose any factor values or full tensor
coordinate lifts.

The finite encoding records the three actual matrix columns as numbers below
eight. `Sl3.exists_vec` proves that each arbitrary binary column has such an
encoding. Transposition of the encoded row matrix gives the original matrix
exactly. Matrix rank is the dimension of the full column or row span, and the
already proved `Bits.rankRows_eq` and `rank_ofRows` justify every computed
rank used here. Thus the finite condition on the three encoded columns follows
from the caller's ordinary matrix-rank hypothesis. No unverified Gaussian
converse or rank census is a premise.

`cross_code_checked` proves a separate coordinate equality for all 512
matrices and all eight binary input vectors. `rank_checked` proves the full
eight-row output rank bound for every invertible matrix. These are ordinary
kernel reductions, not native decisions. The arbitrary-matrix theorem then
combines those identities with the verified rank interpretation. Finally the
complete vector encoding identifies the eight-row range with the range on
the whole space F2^3. Its linear span therefore has dimension at least three.
Containment in an arbitrary two-dimensional target subspace contradicts
monotonicity of finite dimension.

The six-coordinate order is independently calibrated against every one of
the analytic packet's 168 invertible maps and all seven nonzero inputs. The
rank census agrees exactly: one map of rank three, eighteen of rank four,
eighty-seven of rank five and sixty-two of rank six. This comparison checks
the semantic coordinate convention; the Lean theorem proves its finite
rank statement without using that JSON as an axiom or premise.

The additional weighted-coordinate theorem proves exactly the scalar step
used by the weighted cover argument. On a covered coordinate, the two binary
weighted values match; their original unweighted product equals that common
value. The cases with one zero weight are included, as well as the case with
two weights one where the binary square identity applies. There is no claim
that an arbitrary unweighted code lies in the original full A kernel.

All four public theorem axiom sets are exactly `propext`, `Classical.choice`
and `Quot.sound`. The actual sl3 matching-axis identification, six independent
physical outputs, full weighted code maps, rank-nullity inequalities and
complete contradiction have not yet been composed in Lean. This is a scoped
formal foundation for the already reviewed analytic argument, with no new
global rank or production-admission claim. The isolated general-field graph
proof is recorded separately and is not represented as general-field Lean
verification.
