# Nine-distinct rank-six product-list sizes

`Superspaces.rank_six_nine_cover` applies to arbitrary nine nonzero pair products with injective product map, six-dimensional span and containment of Alt3. It supplies one of the already frozen complete quotient records, proves that its product list has exactly nine or twelve points, and covers every supplied product. The theorem has exactly the three standard axioms.

The [mathematical proof](../../../proofs/sl3_F_2/alternating_three_rankone_superspace_sizes_F2/README.md) explains the size/rank distinction. `Status00` through `Status27` check all 1,395 records in the kernel: each point list has length at most eight, nine, twelve, or row rank below six. `Status` transports those checked facts through the frozen balanced lookup tree. `Generic` proves that a covering record's row span contains every supplied product and that injectivity requires at least nine entries; proved binary row-rank semantics and dimension monotonicity exclude its low-rank alternative. `Main` composes this with the earlier arbitrary-three-space record cover.

All thirty-two new sources and the twenty-eight successful finite compile batches are pinned in `verification.json`. The [original 126-source record-cover package](../alternating_three_rankone_superspaces_F2/README.md) remains unchanged. Seven thirteen-point quotient records are correctly excluded by their five-dimensional rank-one spans; no false universal twelve-point cap is assumed.

This is the entry point for the 6,202 candidate AC lists in the pending actual FLAG weight-four obstruction. It does not itself prove the candidate-list enumeration, its paired-floor and third-factor certificate interpreter, an actual FLAG contradiction, or a new tensor-rank lower bound.
