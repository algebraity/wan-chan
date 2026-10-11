# Semantic verification: rank at most twelve

The complete construction is [proof.md](../../../proofs/C_6_2/rank_12_upper_bound/proof.md)
and the exact masks are [witness.json](../../../proofs/C_6_2/rank_12_upper_bound/witness.json).
`Witness.lean` and `F2Witness.lean` both compiled successfully under official
Lean 4.34.1. The latter uses mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`. No proof uses `sorry` or
user-added axioms. The final quotient theorem reports only standard
`propext`, `Classical.choice`, and `Quot.sound`.

Both files include the same twelve triples from the construction. Integer
bit `i` is coefficient `i` in the basis `1,x,x²,x³,x⁴,x⁵`. A first or second
mask is a linear-form coefficient vector; an output mask is an output vector.
The first two masks happen to agree in this particular witness. The formula
and its correctness theorem permit independent input families, and this
property of the witness is not imposed on the rank-11 decision problem.

`Witness.lean` checks all 216 Boolean tensor coefficients by kernel `decide`:
XOR of twelve AND-products equals true precisely when `k=(i+j)%6`.
`F2Witness.lean` independently checks those same 216 identities using actual
`ZMod 2` addition and multiplication, also by kernel `decide`. Thus the
field check does not rely on a manually assumed Boolean-to-field theorem.
Its `all_products` theorem invokes the checked general coefficient expansion
in `encoding_semantics/Quotient.lean`. Its `quotient_products` theorem then
invokes the checked equivalence between the convolution tensor and actual
multiplication in `AdjoinRoot (X^6-1)`, the genuine polynomial quotient.
See that directory's semantic explanation for its proved basis bijection.

Consequently the twelve products of scalar linear forms reconstruct the
product for every element of F₂[x]/(x⁶−1), not just for tested sample inputs.
This proves an ordinary tensor rank upper bound of twelve. It does not prove
that the rank equals twelve or rule out a length-eleven decomposition.
The analytic verifier also independently checked all 216 coefficients and
all 4096 pairs of six-bit coefficient inputs in Python.

Reproduce the Boolean check without mathlib:

```
.work/agent3/lean-4.34.1-linux/bin/lean lean/C_6_2/rank_12_upper_bound/Witness.lean
```

For the field/quotient check, first compile the imported quotient module
into scratch using the Lean/mathlib environment documented in
`../encoding_semantics/semantics.md`, then run:

```
mkdir -p .work/agent3/olean/C_6_2/encoding_semantics
.work/agent3/check.sh -o .work/agent3/olean/C_6_2/encoding_semantics/Quotient.olean lean/C_6_2/encoding_semantics/Quotient.lean
.work/agent3/check.sh lean/C_6_2/rank_12_upper_bound/F2Witness.lean
```

The upper witness does not require the external literature certificate or
its checker for correctness.
