# The same six original third columns have rank at most five

Use the complete original [selected-point-six form](../semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point6_form18/README.md). Its six inactive G slots are R; its four active H columns span S3, with nonzero common first restriction beta on W. Its two active G first restrictions are either zero or beta. Put U=W cap ker(beta), a three-space containing x. This proves

`D3 contained in span(full C_R), and 3 <= rank(full C_R) <= 5`.

All R third columns remain nonzero on W, as proved in the predecessor. Both full original A_R and B_R spans have rank five and contain D3. This supplies another necessary full-lift condition; selected point six and the full P3/H5 branch remain open.

On U by W by V, every original term outside R vanishes. The original I middle factors annihilate W; every original H first factor annihilates U; and both active G first restrictions are zero or beta, so also annihilate U. Thus this actual restriction is supplied by exactly the original R terms with all their full third lifts. Its full third image is D3, giving the stated containment. The checker verifies this literal image at every one of the seven U hyperplanes and all 28 actual centers.

Suppose the six full C_R were independent. At every z in U the actual diagonal zero identity gives

`sum_R A_i(z) B_i(z) C_i = 0`.

Independence forces A_i(z) B_i(z)=0 separately for every original i and every z. Two linear forms whose pointwise product vanishes on a vector space cannot both be nonzero: choose u where the first is nonzero, and v where the second is nonzero. Their other values must be zero, and at u+v both values are nonzero. Hence each original R term has its first or second restriction zero on U, and vanishes on U by U by V. This contradicts the actual nonzero restriction there; U/span(x) has dimension two and two independent quotient directions have nonzero actual commutator. This argument for two linear forms works over every field. It does not use a binary square-as-linear substitution, a weight-five orientation, or a single-term description of the full third-N residual.

There is also a short Sylvester proof of the same bound. On U by W the actual effective opposite image is a three-dimensional space of two-by-three matrices whose rank-one points span only dimension two. Its ordinary tensor rank is at least four. Thus the six original opposite products have span p>=4. The actual full third image has rank three, so Sylvester gives `3 >= rank(C_R)+p-6`, and rank(C_R)<=5. The replay verifies both the complete rank-one point image and the actual nonzero U-by-U witness, so either proof is available for formal composition.

The generic original-remainder Lean theorems already frozen by Agent3, `Sem12Remainder.original_remainder_columns_dependent`, `Sem12Remainder.original_six_remainder_span_le_five`, and `GenericImage.original_output_mem_remainder`, have no SEM12 or completion-live premise in their generic statements. Their application to this exact SEM13 original support still requires the explicit predecessor bridges and physical witnesses; no new formal or production claim is made here. All frozen predecessor bytes remain unchanged.
