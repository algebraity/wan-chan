# Verified ordinary construction identities for T_7(2)

The repository verifies coefficient-preserving pair flips, zero deletion,
two-common-factor merges, fixed-factor matrix compression and finite
chains of justified replacements for the actual multiplication tensor
of `F2[x]/(x^7)`. These are construction identities; they supply no
specific shorter formula or new rank bound.

The [analytic proof](../../../proofs/T_7_2/ordinary_pair_transformations/proof.md)
uses independent input factors and arbitrary output vectors. The
[list semantics](../../../lean/T_7_2/ordinary_pair_transformations/Semantics.lean)
identify all 343 tensor coefficients with genuine quotient multiplication
at arbitrary list length, including zero and repeated terms.
[Flips.lean](../../../lean/T_7_2/ordinary_pair_transformations/Flips.lean)
proves both ordered flips and their involutions in each shared slot.
[Compression.lean](../../../lean/T_7_2/ordinary_pair_transformations/Compression.lean)
constructs a replacement of an entire fixed-factor group with exactly
the rank of its actual remaining-slot matrix, including rank zero.

[BasisChanges.lean](../../../lean/T_7_2/ordinary_pair_transformations/BasisChanges.lean)
classifies the six ordered binary GL2 changes into the original pair,
the two flips and their swaps. Completeness requires equality of the
remaining-slot matrix and independence of both original column pairs;
it is not a reachability assertion for arbitrary tensor formulas.
[Ranks.lean](../../../lean/T_7_2/ordinary_pair_transformations/Ranks.lean)
proves rank two in the independent case and strict shortening in the
dependent case. [MaskArithmetic.lean](../../../lean/T_7_2/ordinary_pair_transformations/MaskArithmetic.lean)
binds bounded seven-bit XOR to actual vector addition.

The [final endpoint](../../../lean/T_7_2/ordinary_pair_transformations/Complete.lean)
proves that every finite chain of actual permutations or replacements
with proved coefficient equality preserves both the coefficients and
genuine quotient multiplication. A concrete native transcript still
needs its replacement premises checked, and a proposed seventeen-term
formula requires its own literal witness and quotient certificate.

The [independent nine-source release audit](formal_verification.json)
contains seven fresh kernel commands and two authenticated original
quotient/mask objects. Every source and actual imported object is pinned
before its command and rehashed afterward. All nine object byte strings
match the accepted original producers. The [complete semantics](../../../lean/T_7_2/ordinary_pair_transformations/semantics.md)
link those producer records and explain the exact theorem premises.
All reported axioms lie in `propext`, `Classical.choice` and `Quot.sound`.

The [independent review](../../../proofs/T_7_2/ordinary_pair_transformations/agent4_construction_review.md)
and [immutable binding](../../../proofs/T_7_2/ordinary_pair_transformations/agent4_construction_binding.json)
authenticate this release, its original input manifests and all nine
actual original/fresh object comparisons. The binding retains the exact
completed release receipt bytes, SHA-256
`3d170be6541ddff280a1b62047e2bd26abd877166de532a34a494d3c4a880915`;
the linked public receipt is a byte-identical copy. Independent finite
checks corroborate all 114,688 scalar XOR cases, the exact six GL2
matrices, 48 inverse entries and 576 slot/orientation correspondences.

Fresh mathematical reproduction uses the public source checker:

```sh
python3 -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/ordinary_pair_transformations/Complete.lean \
  --build .work/reproduce/T_7_2/pair-identities/olean \
  --output .work/reproduce/T_7_2/pair-identities/verification.json

python3 -B proofs/T_7_2/ordinary_pair_transformations/verify_native_identities.py
```

Choose unused build and output paths. The historical binding check also
requires the retained original compiled objects and manifests:

```sh
python3 -B proofs/T_7_2/ordinary_pair_transformations/verify_construction_bindings.py \
  --fresh-gate results/T_7_2/ordinary_pair_transformations/formal_verification.json
```

These checks add no clauses to CaDiCaL and imply no exhaustion of any
construction orbit. The certified rank interval remains sixteen to eighteen.
