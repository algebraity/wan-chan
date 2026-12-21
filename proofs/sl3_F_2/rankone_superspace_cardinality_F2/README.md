# Six rank-one points in a five-dimensional binary alternating superspace

Let `P` be any five-dimensional subspace of the `3×3` matrices over `F2`, and suppose `P` contains the three-dimensional alternating matrix space `A`. Then `P` contains at most six nonzero rank-one matrices. The supplied space need not itself be rank-one spanned. This is a local binary counting theorem, not a tensor algorithm or a new lower bound for the full sl3 tensor.

## Formal quadratic coefficients and their fibres

For a matrix `M`, let `σ(M)` be the six formal coefficients of the polynomial `zᵀMz`: the three diagonal entries and the three sums of opposite off-diagonal entries. Its kernel is exactly `A`. This is a map of polynomial coefficients, rather than evaluation only at the eight binary inputs.

If `M=u vᵀ` is rank one, its polynomial is the product of the two linear forms `u·z` and `v·z`. A nonzero rank-one matrix therefore has nonzero quadratic image. Equal such products determine the unordered pair of nonzero binary linear factors, so two rank-one matrices with the same image are equal or transpose. Each image fibre contains at most two rank-one matrices. The compiled [Alt3 foundation](../../../lean/sl3_F_2/alternating_three_rank5_F2/README.md) proves these statements, including zero-factor cases, by eight kernel chunks covering all 4096 four-factor inputs.

## The dimension and cardinality count

Restrict `σ` to `P`. Because `A⊆P` and `ker σ=A`, its restricted kernel has dimension three. Rank-nullity gives image dimension `5−3=2`. A two-dimensional binary vector space has four vectors, of which three are nonzero.

Every nonzero rank-one matrix in `P` maps to one of those three nonzero images. Each fibre has at most two members. Thus the number of such matrices is at most `3×2=6`. This counts actual matrices, not choices of ordered factors. Repetitions in any family of generators do not increase the count.

The formal proof explicitly partitions the finite set of nonzero rank-one matrices by its image, proves the two-member fibre bound by containment in `{M,Mᵀ}`, and sums the fibre cardinalities. It uses no list of superspaces, orbit classification, or dimension-five catalogue premise.

## Checked theorem, trust and scope

The frozen theorem is [Main.dimension_five_rankOnePoints_le_six](../../../lean/sl3_F_2/rankone_superspace_cardinality_F2/Main.lean), in namespace `Sl3Rank.AltThree`. Its [verification record](../../../lean/sl3_F_2/rankone_superspace_cardinality_F2/verification.json) contains the source inventory and exact three standard axioms: `propext`, `Classical.choice`, and `Quot.sound`. It introduces no native decision premise. The parent independently recompiled the frozen theorem and dependency hashes in 2.079449 seconds; evidence is [parent_audit.json](../../../results/sl3_F_2/rankone_superspace_cardinality_F2/parent_audit.json).

This supplies the six-point upper bound used by the pending FLAG `(5,4,5)` grouped-product reduction. The complete full-decomposition obstruction remains separate. The cardinality step is over `F2`; no scalar-extension conclusion is asserted. The global certified ordinary tensor-rank interval remains 18–19.
