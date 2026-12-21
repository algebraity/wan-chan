# Original selected profiles and exact global weight counts

`ProfileHistogram.lean` now supplies a generic bridge from the same original twelve selected middle factors to fifteen finite multiplicities. It proves their total and their equality with the full original decomposition's point weights on the physical four-space. It does not yet supply the actual canonical point/pencil/no-FLAG-five inequalities or normalize the profiles.

## Original family and full lifts

The input is an ordinary decomposition `D` of any length, an embedding `e : Fin 12 ↪ Fin r` identifying its selected original slots, and four physical vectors `W`. Each selected original middle factor has a nonzero restriction on these four vectors. Every nonselected original middle factor annihilates all four vectors. Full selected lifts and full nonselected columns are otherwise unrestricted; in particular, zero or repeated nonselected columns remain allowed.

The existing binary-vector surjectivity theorem encodes each nonzero restriction by one of the fifteen nonzero four-bit vectors. An index `j : Fin 15` denotes code `j.val + 1`. The proof chooses a code for each same original selected factor, rather than replacing or independently selecting a profile family.

`multiplicity q j` is the cardinality of the fiber of original slots with that type. Generic finite-fiber counting proves the total is twelve and proves the count on every subset of types. Repeated profiles contribute their full original multiplicities.

For any physical point `y = sum_h z[h] W[h]`, linearity gives the selected original evaluation as the dot product of its actual profile with `z`. Every original factor outside the selected embedding evaluates to zero at `y`, because it annihilates the full four-space. Thus the full original support at `y` is exactly the injective image of the selected profile support. Its cardinality equals the histogram sum on precisely those types with dot product one. No quotient representative, dropped slot, independent point word or assumed global weight is introduced.

`exists_original_histogram` bundles the actual profile encoding, total twelve and every global point-weight identity. It requires no tensor equality or rank assertion for this generic counting fact. The actual tensor lower bounds will be used separately to obtain the numerical constraints required by the completed conditional 268-count cover.

## Isolated gate

`verify_sem12_profile_histogram_lean.py` freshly rebuilt the source in 2.339490 seconds, authenticating twelve formal source pins and eleven existing cached dependency objects. All six exact public gates use only `propext`, `Classical.choice` and `Quot.sound`; there is no new native premise.

The frozen receipt `lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/histogram_verification.json` has SHA-256 `9c8ebb154cbd618786af59c44c6e9bd5510c3e73f3ea0429f670a0c7eb6ab450`. No solver, CNF, production object or earlier frozen source/receipt changed.

Canonical point and pencil floors, the actual no-FLAG-five bridge, the 40-profile representative reduction, whole original-slot permutations, physical transport and the whole point-six exclusion remain separate. The finite encoding uses `F2`; no extension-field rank claim is made.
