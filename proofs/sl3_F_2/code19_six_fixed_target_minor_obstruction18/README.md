# Six actual-tensor controls with complete affine preimages and minor contradictions

Each of the six explicitly saved tensors that is GL8-equivalent to the actual `sl3(F2)` bracket has **no product-slot realization with the specified canonical Code19 first factors and retained-tight domains**. This is a fixed-factor obstruction, not a global rank claim. All six tensors and their actual-bracket equivalences remain preserved in the separately reviewed [positive control package](../code19_six_relaxed_gl8_equivalence18/README.md).

The certificate covers every domain-matrix preimage of each tensor, a 29-dimensional affine space, and supplies an XOR of 2-by-2 minors equal to the constant polynomial one. The polynomials are ordinary unreduced quadratics. Their identity holds over every characteristic-two field; no Boolean square reduction is used.

## Precise statement

Use the packed coordinates and 18 covectors `Q` in `data.json`, with omitted inputs `E={6,11,35,36,98,113}`. Let `Y` be all binary inputs of selected first-factor weight six. In each of the six cases, there is no decomposition

`T = sum_t q_t ⊗ b_t ⊗ c_t`

with `b_t,c_t` in the scalar extensions of the listed necessary domains `D_t`. Therefore there is no such decomposition with `rank T(y,-,-)=6` for all `y in Y\E`: tightness implies these domain constraints by the injective active-column argument in [the homogeneous minor proof](../six_low_rankone_minor_obstruction18/README.md).

The six fixed tensors are indexed by the saved source masks `3585327,3650877,3650863,3460074,2455265,2584935`. These labels only identify the explicit controls; they are not parameters in this proof. Their 512 entries are compared exactly with the pinned positive-control input. No product decomposition is asserted for the stored slot matrices.

## Full proof

For each slot, choose the stored independent basis `d_ti` of `D_t`. Any product `b_t⊗c_t` has coefficient matrix `A_t=(beta_ti gamma_tj)` of rank at most one. In particular all its 2-by-2 minors vanish. Allowing arbitrary coefficient matrices first gives a linear map

`F : K^270 -> K^512`,

whose columns are `q_t⊗d_ti⊗d_tj`. The data provides 241 RREF rows, each explicitly an XOR of the 512 coefficient equations. The 241 pivot columns form an identity matrix, and the other 29 coordinates are free. The stored 29 vectors have identity coordinates on these free positions and the pivot values dictated by RREF. The verifier checks all 512 homogeneous equations on all 29 vectors.

For the fixed target `T`, the stored coefficient vector `theta0` satisfies all 512 equations, so every solution has

`theta = theta0 + sum_a z_a K_a`.

Indeed subtracting `theta0` gives a homogeneous solution; its 29 free coordinates determine all pivots through the unit-pivot equations. This is a complete affine cover over any characteristic-two field, not merely a collection of examples. The verifier also reconstructs the 18 full 8-by-8 particular slot matrices and their entire 512-entry sum, so the affine systems have explicit relaxed positive controls.

Substitute the affine entries of `theta` into every slot coefficient-matrix minor. Each case has 948 minors. The monomial order includes the constant, linear terms `z_a`, squares `z_a^2`, and mixed terms `z_a z_b` for `a<b`. The squares are kept distinct from linear terms.

For each fixed target, the saved list `contradiction_minor_indices` selects minors whose XOR, as an **ordinary polynomial**, is exactly one. The verifier reconstructs every polynomial and checks that the XOR has no linear, square, or mixed coefficient. If all slots were products, every selected minor would vanish; their XOR would therefore be zero. The identity says this XOR is one, a contradiction.

The selected identities were found from the homogeneous Frobenius-square certificates of the companion package. Discovery is not a premise: the saved affine polynomial coefficients are independently rebuilt from the tensor map and the constant-one identities are checked directly. The field scope follows from the raw polynomial identity itself, without Frobenius or `z^2=z`.

Zero factors and repeated factors are included in the affine cover and obey the same vanishing-minor implication. No factor nonzero, active independence beyond the preliminary domain implication, global lower bound, or code-classification premise enters this fixed-domain contradiction.

## Replay and scope

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/code19_six_fixed_target_minor_obstruction18/verify.py`. It checks the 270-column map, full RREF/free-coordinate cover, six particular 18-matrix controls and all six unreduced minor contradictions without invoking a solver. `verification.json` pins source/data and reports the replay.

The positive-control GL8 maps show that these are actual-bracket tensors in different coordinates, while the transformed selected factor arrays differ accordingly. This strengthens the interpretation of the controls; it does not replace a proof that every possible first-factor family has this code type or these domains. The global certified interval remains 18–19. Formalization is pending.
