# Independent binding of the T₇(2) residual monomial packet

The [immutable binding](agent4_monomial_binding.json) passed the exact integer,
actual field, Boolean cardinality and physical compiler checks for the
[22,201-clause certificate](monomial_literal_certificate.json). The
[clean production compiler audit](../../../results/T_7_2/rank17/residual_monomial_formal_verification.json)
authenticates all forty-five public dependencies: nine fresh successful kernel
commands and thirty-six exact accepted object reuses. Independent checks
rehash every source and original accepted object, all forty-five preserved
original before-command manifests, and 424 actual imported source/object tuples.
The 187 axiom reports contain only `propext`, `Classical.choice` and `Quot.sound`.

The tensor is the actual six-by-six-by-seven residual `[i+j=k]` of the final
bilaterally normalized seventeen-term ordinary T₇(2) formula. Both residual
input families remain independent. All seven output coordinates, including
degree six, remain present. Each contraction factors through its active tail
terms, so a checked actual matrix-rank lower bound gives a support lower bound
on those same fifteen triples. Zero or repeated factors are allowed. The
residual is not identified with T₆ multiplication at this stage.

For the first and second input families, singleton masks at bits zero through
five have actual contraction ranks `[6,6,5,4,3,2]`. The seven output singleton
masks have ranks `[1,2,3,4,5,6,5]`. In particular, output bit six has bound five.
The input matrices are seven-by-six shifted coefficient matrices, and the
output matrices are six-by-six anti-diagonal coefficient matrices. The two
input families are treated separately; no equality of their factors is used.

[Evaluation.lean](../../../lean/T_7_2/normalized_residual_support/Evaluation.lean)
equates selected-bit Boolean XOR with the actual F₂ evaluations, without
reversing outputs or coordinates. The accepted minor factorization and
`SubsetCardinality.clauses_iff_true_card` convert each support threshold L to
positive clauses over every subset of size `16-L` among the fifteen tail
positions. [Selections.lean](../../../lean/T_7_2/normalized_residual_support/Selections.lean)
checks that these monomial queries select exactly the corresponding single
primary bit and have the displayed thresholds. A singleton needs no evaluation
flag variable or XOR auxiliary.

[Monomials.lean](../../../lean/T_7_2/normalized_residual_support/Monomials.lean)
displays all nineteen primary-bit clause families. Its
`monomial_same_final_formula_extension` supplies one final assignment satisfying
all those families, the earlier 455 projection clauses, the bilateral shape,
fourteen comparators and original coefficient AND/XOR circuit together.
`ordinary_bound_iff_monomial_packet` includes every natural formula length at
most seventeen by zero padding, and derives the converse solely from that
original circuit. The Boolean side has no assumed exact formula, minimality,
nonzero output, equality of input families or external `NoThirteen` premise.
The normalized formula's circuit and comparator auxiliaries are rebuilt.

The [independent literal checker](verify_monomial_literals.py) does not import
the production packet generator. It derives the thresholds from independently
constructed actual matrices and compares them to the accepted Lean selection
tables. Its recursive subset enumeration reconstructs every row in exact
order: six first-input bit families, six second-input bit families and seven
output bit families, followed within each family by lexicographic subsets and
increasing tail positions. Tail `s` is original formula term `s+2`; family `f`
and bit `i` use variable `1 + 119*f + 7*(s+2) + i`. The actual unrestricted
emitter's entire primary allocation is also compared in memory.

Each input family contributes 7,946 clauses and the output family 6,309, for
22,201 clauses and 231,330 literals. All literals are positive and use exactly
285 actual tail primary bits. No prefix, baseline auxiliary or comparator
auxiliary variable occurs, and input bit six is absent. Output bit six is
included. The maximum variable stays 12,292 and there are no fresh variables.
All 36,480 actual singleton-mask word cases passed. An exhaustive Boolean
upward-closure calculation checked all 32,768 support patterns for each of the
six thresholds, totaling 196,608 complete cardinality cases.

The same checker independently reconstructs every actual contraction matrix
for all 63 input and 127 output masks. It checks all 190 full matrix ranks,
all 11,382 scalar entries of both inverse orders, and every literal record in
the typed [Data.lean](../../../lean/T_7_2/normalized_residual_support/Data.lean).
The certificate's packed inverse columns are explicitly transposed to the
exact packed inverse rows consumed by Lean. Both balanced getters are parsed
and evaluated independently, including their zero and out-of-range defaults,
for 194 cases. No source naming or rank label substitutes for an actual field
identity or selector evaluation.

The [physical checker](verify_monomial_bindings.py) reuses the frozen independent
artifact-audit implementation and preserves the historical accepted object
versions separately. The older
[monomial audit](../../../lean/T_7_2/normalized_residual_support/monomial_verification.json)
has thirty-three retained original before-command manifests and twelve legacy
T₆ producer records with no before-command import fields. Their actual accepted
objects are still authenticated, but no later receipt is attributed to those
old commands. All forty-five historical and production object pairs are
physically checked: thirty-three pairs match and twelve differ. The clean
production scope provides complete actual before-command provenance.

The original candidate's nine mathematical fields exactly match the public
certificate and the binding's compact sorted canonical SHA-256 commitment.
From the repository root, reproduce the read-only checks:

```sh
python3 -B proofs/T_7_2/normalized_residual_support/verify_monomial_literals.py proofs/T_7_2/normalized_residual_support/monomial_literal_certificate.json
python3 -B proofs/T_7_2/normalized_residual_support/verify_monomial_bindings.py
```

The exact injected mathematical fields must match the public certificate and
its canonical digest. This binding accepts the nineteen monomial families as
a complete ordinary rank-at-most-seventeen search restriction jointly with
the prior packets. It records no search append, infeasibility or exact rank.
