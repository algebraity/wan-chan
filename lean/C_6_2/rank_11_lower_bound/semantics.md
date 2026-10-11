# Semantic verification: ordinary rank is at least eleven

`LowerBound.lean` compiled successfully under Lean 4.34.1 with mathlib
revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. Both printed theorems
report only standard `propext`, `Classical.choice`, and `Quot.sound`, with
no `sorryAx` or custom axiom.

The exact statement is: for any natural number `r`, any independently chosen
actual F₂ coefficient families `u,v,w : Fin r -> (Fin 6 -> ZMod 2)` satisfying
the cyclic multiplication tensor equations must have `11 <= r`.
`no_at_most_ten_formula` explicitly rules out every `r <= 10`; it is not a
proof concerning only fixed length ten, symmetric formulas, or normalized
nonzero rows.

This formalization proves the same lower bound as
[rank_11_lower_bound/proof.md](../../../proofs/C_6_2/rank_11_lower_bound/proof.md)
through the independently established restricted-code argument in
[pure_crt_factor_constraints/proof.md](../../../proofs/C_6_2/pure_crt_factor_constraints/proof.md),
rather than translating the earlier radical/section argument line by line.
The first certified family uses the four actual quotient vectors with masks
`[4,8,16,32]`. Its fifteen nonzero inputs have verified multiplication-matrix
rank lower bounds whose sum is74. Each formula's first linear forms restrict
to a binary linear code with at most `r` columns. The checked contraction
rank theorem implies that every codeword weight is at least its certified
matrix rank. `WeightedCode.no_ten_column_code` proves that no list of at most
ten columns can meet these inequalities, including zero or repeated columns.
Thus any purported length at most ten formula is impossible.

The proof does not assume the first forms were encoded as masks:
`MaskTools.masks_surjective` and `chooseMask_correct` prove complete mask
coverage of all actual field vectors. The exact field-evaluation/code-bit
bridge and list-weight count are invoked in the theorem. Every lower-rank
certificate is an explicitly invertible minor of the genuine multiplication
matrix; no Gaussian-elimination routine, outside theorem, CRT assertion, or
literature rank claim is relied on. Their full semantic chain is described
in `../pure_crt_factor_constraints/semantics.md`.

`../encoding_semantics/Quotient.lean` proves that these216 equations are
exactly ordinary bilinear multiplication in the actual polynomial quotient
F₂[x]/(x⁶−1), via its proved six-dimensional monomial-basis equivalence.
The two input coefficient families remain independent throughout.
Therefore `at_least_eleven` is a lower bound on the requested ordinary tensor
rank. This file proves only the lower bound eleven. The stronger closed
rank-twelve chain is described separately in
`../rank_12_lower_bound/semantics.md`; that file records its verification status.

Reproduce after compiling the documented imported scratch modules:

```
.work/agent3/check.sh lean/C_6_2/rank_11_lower_bound/LowerBound.lean
```
