# Semantic verification: permitted first and second input masks at length11

**Verified.** The complete analytic argument is
[proof.md](../../../proofs/C_6_2/pure_crt_factor_constraints/proof.md).
Every Lean module listed below compiled successfully with official Lean
4.34.1 and mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`.
The final `Exclusion.input_masks_allowed` and `first_forms_allowed` theorems
report only standard `propext`, `Classical.choice`, and `Quot.sound`.
There is no `sorry`, custom axiom, or `native_decide` anywhere in this result.

## Exact statement used by the solver

An arbitrary ordinary length11 formula for multiplication in the genuine
algebra F₂[x]/(x⁶−1), in basis `1,x,x²,x³,x⁴,x⁵`, must have **each** first
input mask and **each** second input mask in

```
[5,10,15,17,20,21,27,30,34,39,40,42,45,51,54,57,60,63].
```

Integer bit `i` is the coefficient of input coordinate `i`. The theorem
allows independent input families and arbitrary output vectors. It does not
require equal input factors or matching CRT support between the two factors
of a summand. The current result makes no restriction on output factors.
The solver constraint is exactly membership in this displayed set. The
analytic description of these vectors as forms supported on one CRT factor
is explanatory; no unformalized CRT isomorphism is needed by the formal
membership theorem or its solver use.

`Exclusion.first_forms_allowed` establishes the same statement for arbitrary
field-valued vectors, rather than assuming they were already supplied as
integer masks. `MaskTools.masks_surjective` checks that six-bit masks exhaust
all actual elements of `ZMod 2 ^ 6`. The correspondence between these field
coefficient equations and genuine quotient multiplication is proved in
`../encoding_semantics/Quotient.lean`, including a bijective monomial basis
and both directions of the bilinear coefficient equivalence.

## Verified dependency chain

1. `Data.lean` records46 excluded masks, including zero, their four input
   basis vectors, three rank patterns, and the explicit direct certificates
   from `direct_hyperplane_certificate.json`. `GlobalData.lean` deduplicates
   the rank certificates by the actual input vector. There are60 distinct
   nonzero vectors used by these families. The other vectors have a trivial
   zero-size minor; no exact rank is claimed for those unused entries.
2. `Certificate.global_inverses_exact` checks by kernel `decide` that each
   supplied inverse multiplies its stored minor to the actual field identity.
   `global_actual_minors` independently checks that each minor really is a
   submatrix of the **actual quotient multiplication** matrix from
   `Contraction.matrix`. `embeddings_exact` checks the46×16 linear parameter
   embeddings against their six-bit input vectors, and `lower_matches_global`
   checks the sizes. The proved general invertible-minor rank lemma derives
   every one of the690 nonzero-parameter lower-rank bounds. These are lower
   bounds only; no Gaussian-elimination algorithm or polynomial-gcd theorem
   is assumed.
3. `WeightedCode.lean` proves that no list of at most10 binary linear forms
   on four coordinates can have weights at least any of the three displayed
   rank patterns. Its finite checks establish all mask-dot XOR identities,
   eight-one full-space counts, and halfspace divisibility by four. Induction
   over arbitrary lists proves the code parity, total weight, and halfspace
   properties. The structural argument proves a weight total of80, rounds
   the rank pattern up to the code parity, and uses the finite78/40
   certificate. A remaining even surplus of two forces a halfspace total42,
   contradicting divisibility by four. This proof includes zero and repeated
   forms; it is not an enumeration of selected candidate codes.
4. `Interface.basis_evaluations` checks that each stored four-bit column is
   the actual scalar evaluation of the six-bit form on the four quotient
   input vectors. `evaluate_embedded` proves linearity across the parameter
   family, and `four_bit_dot` checks the field dot-product representation.
   `active_iff_dot` therefore equates the actual field evaluation being one
   with the corresponding code bit being one. `excluded_column_zero` checks
   that the excluded first-input mask vanishes on that whole family.
5. `CodeBridge.inactive_count` proves that deleting one inactive index from
   `Fin 11` leaves exactly the integer indicators indexed by `Fin 10` through
   `Fin.succAbove`. `weight_ofFn` equates their sum with the actual list's
   code weight. This is the precise count link; an inactive term is not
   silently removed from an assumed minimal decomposition.
6. `Exclusion.forbidden_first_factor` combines actual contraction rank,
   certified minor lower ranks, the inactive-term count, and code impossibility
   to rule out any one of the46 excluded masks at any position. The complete
   finite coverage of all disallowed six-bit masks is checked in
   `MaskTools.exclusions_complete`. `swap_inputs` proves that exchanging the
   two independent families preserves the target coefficient equations.
   It applies the first-input theorem to give the second-input restriction.

The formal proof intentionally uses the direct46 parameter families, avoiding
any reliance on a separately unformalized unit-transport theorem. It proves
exactly the production constraint stated above. The source-level CNF clauses
that implement allowed-mask membership still need their ordinary generator
review/calibration; Lean does not parse Python variable numbers.

## Reproduce

Use the pinned Lean/mathlib environment documented in
`../encoding_semantics/semantics.md`. Compile scratch `.olean` modules in
this order: quotient, contraction, then within this directory `Data`,
`GlobalData`, `WeightedCode`, `CodeBridge`, `Interface`, `MaskTools`,
`Certificate`, and `Exclusion`. For example the last check is

```
.work/agent3/check.sh -o .work/agent3/olean/C_6_2/pure_crt_factor_constraints/Exclusion.olean lean/C_6_2/pure_crt_factor_constraints/Exclusion.lean
```

The helper pins each compiler invocation to one thread. All generated files
and toolchains remain scratch under `.work/agent3`; this directory contains
only proof source and this semantic explanation.

`Blocking.lean` additionally checks the exact six-literal implementation of
one forbidden mask: include `-x_i` when its bit is one, and `x_i` otherwise.
Kernel evaluation proves that clause satisfaction is equivalent to the
actual word differing from that mask, for all4096 word/mask pairs. It also
checks that the conjunction of all46 such clauses accepts exactly the18
permitted masks. The final theorem reports only `propext` and `Quot.sound`.
