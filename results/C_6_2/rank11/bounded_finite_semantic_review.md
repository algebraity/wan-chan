# Independent semantic review of the bounded finite certificates

Agent 4 independently reviewed the bounded finite replacement sources for
the ordinary hyperplane lower bound. No semantic gap was found. The reviewed
sources match the hashes in the completed
[final binding review](final_binding_review.json). Their successful kernel
compilations and standard-axiom audits are recorded in the
[closed-chain verification manifest](../../../lean/C_6_2/rank_12_lower_bound/verification.json),
with the final theorem also checked in
[the root verification record](final_formal_verification.json).

The replacements recover the original field interfaces and preserve every
required case. They assume no correctness result about the external JSON
parser, certificate generator, deduplication code or nullspace computation.
The complete mathematical context is
[the hyperplane semantic explanation](../../../lean/C_6_2/local_hyperplane_rank_8_direct/semantics.md).

## Coverage

`packed_product_bridge` proves pointwise that integer XOR of the selected
four output masks equals the actual F2 support-matrix product on a four-bit
input. The necessary direction `basisValid_implies_packed` is exact: if the
integer XOR were zero, its field mask would be the zero vector, violating
the actual field basis condition. It requires no unproved mask bound or
integer-mask injectivity. An equivalence is unnecessary.

The seven finite statements individually quantify every `f : Fin 4096` at
profiles 0 through 6, use the unchanged packed predicate, and assert the
same decoded `caseIndex` witness. `fin_cases` then covers every `p : Fin 7`.
Thus `field_coverage` has the original field signature, using only a premise
already proved necessary for a normalized actual formula. Zero free columns
are included. No symmetry reduction or extra constraint is introduced.

## Left relations

The integer count includes exactly one contribution for each simultaneous
left-relation, first-form, and output bit. At stacked row z, its first-input
index is z/4 and output index is z%4, matching the original 12-by-7 matrix.
The Boolean triple-product lemma and natural-cast sum prove equality with
the actual F2 left relation. `ZMod.natCast_mod` turns checked even parity
into zero in F2.

The rowwise check reads one complete production tuple, with the same `%7`
profile and `%4096` free-column decoders. `case_length` and `record_mem`
prove that every `c : Fin 904` selects an actual list member, rather than
the out-of-bounds default. The definitional `leftCount_record` bridge then
extracts every original c/q/s field statement from the checked list.

## Coefficient deduplication and extraction

Each `actualRow` checks all actual-field coefficients for one stored left
relation and its four right-input equations. Its coefficient is
sum_i relation(4i+r) * slice_i(s,j), exactly the coefficient of M(r,s)
in the left-relation expansion of M times the native slice. This preserves
the source/output orientation; `slice_i(s,j)` is output s on right input j.
The right-hand mask bit is 4r+s, matching the original matrix flattening.

All ten chunk lists are checked by kernel `decide +kernel` and joined by
the ordinary `List.all_append` theorem. Independently, every production
record and every q in `Fin 5` has its exact `(left mask, four equation masks)`
group checked for membership in those lists. The deduplication algorithm
is therefore not trusted: a missing or incorrect row would fail either
membership or its actual-field identity.

For `e : Fin 20`, extraction chooses q=e/4 and j=e%4. The bounds put them
in `Fin 5` and `Fin 4`, and 4q+j=e. The `List.ofFn` lookup recovers exactly
the stored equation mask at e. The resulting `coefficients_checked` statement
has the original c/e/r/s field signature, with no assumptions left to supply.

## Production combination replacement follow-up

The integrated `Combinations.lean` was independently reviewed at source level.
The selected-list and target-index definitions preserve their original
`HyperplaneCertificate` names and definitions. Tuple fields `.2.2.2.1` and
`.2.2.2.2` are respectively the combination selectors and equation masks,
matching `combination` and `equationMask`. `selected_record` is definitional.
Every actual record and all eight `Fin 8` selectors are included in the
rowwise Boolean check, and membership reconstructs the original universal
fold-XOR equality. The target indices are exactly
[2,3,6,7,10,11,14,15]. No semantic gap or new assumption was found.
Reviewed `Combinations.lean` SHA-256:
`6e341df7c1bc9db3400a2fb22f55b52b9b79aa9432dc51beff77a7c5f1dcbf7f`.

## Verification and trust boundary

Finite facts use ordinary kernel `decide +kernel`; symbolic bridges use
ordinary proof terms. No replacement introduces a custom axiom or admission,
uses `native_decide`, an unsafe oracle or floating-point computation, or
assumes generator correctness. Closed-theorem axiom dependencies contain
only the standard `propext`, `Classical.choice` and `Quot.sound`.

This review checks semantic equivalence of the bounded implementations to
the original field statements. The Lean kernel and imported checked library
artifacts remain the formal trust boundary. The independent source review
corroborates the kernel proof and explains why its objects and indices match
the intended ordinary tensor equations; it does not replace compilation.

Reviewed SHA-256 snapshot:

| Source | SHA-256 |
|---|---|
| `PackedCoverage.lean` | `6613061e131363896232caabd4b94ea5819b2fe8a014f7af59431b6e8b07a9d5` |
| `LeftRelations.lean` | `20c914768eda1e957dd959d12cd57c6fc832213b0974776b44214fa0540cecc7` |
| `CoefficientData.lean` | `11d8bc24a4ee04bf4b2e992832a2293e2097833d53139712e0eb726c24118b87` |
| `CoefficientChecks.lean` | `0393395165a33ecdb2e60fab8c24b00ccf6859c7c38f7a94b760841228e27c88` |
| `Coefficients.lean` | `3b3973df62e5340828436179d83c6282d5d1fb4a381f8d69726249e6046cabaf` |
| unchanged `Data.lean` | `fd8d90c9884aeb430acf226de4ebc3b91cb057bdbf527a0512417e45a82cafa5` |

