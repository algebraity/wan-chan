# Semantic verification: every output mask is permitted at length11

The complete analytic proof is
[proof.md](../../../proofs/C_6_2/pure_crt_output_constraints/proof.md).
`Output.lean` compiled successfully under official Lean 4.34.1 and mathlib
revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. Its five printed theorems
report only standard `propext`, `Classical.choice`, and `Quot.sound`, without
`sorryAx`, user-added axioms, or native decision procedures.

The exact result is: every output vector mask in an ordinary length11
multiplication formula for F₂[x]/(x⁶−1), in the monomial coefficient basis,
belongs to the same18-element list proved for both input slots:

```
[5,10,15,17,20,21,27,30,34,39,40,42,45,51,54,57,60,63].
```

`output_forms_allowed` proves this for arbitrary actual field coefficient
vectors; `output_masks_allowed` states it directly for the six-bit mask
families used by the solver. The output restriction does not identify the
two input forms, require matching supports, or assert a3/8 term split.

The index permutation `rev` sends `i` to `-i mod6`, and its involution is
checked for all six indices. `tensor_flip` checks all216 actual field
entries of the identity `T[-k,j,-i]=T[i,j,k]`. `coefficient_flip` then proves
for an arbitrary term count `r` that an ordinary decomposition transforms
under `(u,v,w) -> (rev(w),v,rev(u))` into another decomposition of this
**same** tensor. Its proof substitutes the corresponding old coefficient
equations and commutes field products. The first/output swap is therefore
a proved symmetry of the actual target; it is not an assumption of symmetry
of the decomposition.

`reverseMask_coordinates` checks that the computed reversed integer mask
really is this same coordinate permutation. `reverseMask_involution` checks
the mask-level inverse. `pure_reversal_iff` checks closure of the18-element
permitted set under this permutation for all64 masks. The final theorem
applies the already completely checked first-input restriction to the
transformed formula, then reverses the mask back. No separate CRT
isomorphism, Frobenius-algebra theorem, or local-factor reduction is needed.

The complete polynomial-quotient object and ordinary-rank correspondence
are checked in `../encoding_semantics/Quotient.lean`; the first-input theorem's
full contraction/minor/code dependency chain is described in
`../pure_crt_factor_constraints/semantics.md`. Its `Blocking.lean` proves that
one six-literal clause per forbidden mask implements exactly this same
membership restriction. Python variable bookkeeping remains the reviewed
and calibrated implementation link, not a Lean-parsed source program.

Reproduce after compiling the documented dependencies:

```
.work/agent3/check.sh lean/C_6_2/pure_crt_output_constraints/Output.lean
```
