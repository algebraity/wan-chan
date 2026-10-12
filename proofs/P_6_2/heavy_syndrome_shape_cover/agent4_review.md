# Independent heavy-shape coverage review

The [independent verifier](independent_verify.py) checks every record directly from the [binary certificate](heavy_cover.bin), without importing or running its generator or C++ checker. Its [reproduction record](agent4_review.json) authenticates the original proof, schema, classification and certificate bytes.

All 206,368 unmarked and 140,306 marked records passed strict ordering, exact domain membership and the actual binomial cardinalities. Injectivity and equal finite cardinalities therefore cover every eligible heavy set and every distinguished triple point. This argument does not require a canonical enumeration or a classification into exact linear orbits.

All 269,019 saved transports passed both inverse identities at all 32 actual points, exact heavy-set equality, and the marked-point requirement where applicable. All 77,655 excluded records contain two distinct heavy points whose actual XOR sum is heavy. The fourteen literal targets agree exactly with the unchanged classification, including their doubled and tripled multiplicities.

The [proof](proof.md) then uses the previously established heavy occupied-sum exclusion. After an invertible heavy-set transport, extending its initial unit basis with occupied points uses only singleton points outside the heavy span. The inverse basis change fixes every heavy point and supplies the required singleton complement units. Surjectivity of the original syndrome map justifies this extension even when the generator has zero or repeated rows or the syndrome configuration has coloops.

This is native finite-data verification and mathematical review. The generic code restrictions, kernel acceptance of the literal cover and the complete tensor-rank assembly remain separate obligations; this review releases no ordinary-rank conclusion.

Reproduce with `python3 -B proofs/P_6_2/heavy_syndrome_shape_cover/independent_verify.py` from the repository root.
