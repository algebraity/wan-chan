# Independent review of the complete ordinary construction tools

The closed construction package proves zero deletion, merges, matrix
compression, complete fixed-factor rank-two basis changes, actual mask
XOR arithmetic and finite-sequence preservation for the actual T7 tensor.
The [additional immutable binding](agent4_construction_binding.json)
extends the frozen [list/flip release](agent4_flips_binding.json).
These identities provide valid construction operations. They certify no
specific seventeen-term formula or exhaustion of a move component.

All terms retain independent first and second input covectors and an
arbitrary output vector in seven actual coordinates over `ZMod 2`.
The list semantics already identify all 343 coefficient equations with
genuine quotient multiplication, including zero products of degree at
least seven. The earlier [scoped review](agent4_flips_review.md) explains
this bridge and both flip orientations in each actual slot. Zero and
repeated factors, arbitrary list length and empty replacement lists are
allowed. None of these operations imposes target-tensor slot symmetry.

[Compression.lean](../../../lean/T_7_2/ordinary_pair_transformations/Compression.lean)
proves that a term with any zero factor is coefficient-equivalent to
the empty list. The three merges require equality of the actual two
common factors and add only the third vectors. Thus they replace two
terms by one, or by zero terms after deleting a vanishing sum.
Their equality premises are explicit and apply to the two independent
input roles without identifying them globally.

For an entire group with one common factor, `pairMatrix` is the sum of
outer products of the remaining two actual seven-coordinate vectors.
`fixedGroup` reinserts the common factor into the specified slot.
The three `fixed_*_coefficient` theorems prove the exact slot-dependent
matrix interpretation: matrix indices are `(j,k)`, `(i,k)` or `(i,j)`
according to the fixed slot. Therefore equality of these actual matrices
gives coefficient equality of the groups. It is an equality in the same
target tensor and does not transpose or permute its slots.

`matrix_rank_factorization` constructs exactly `Matrix.rank M` pairs
from a basis of the range of the actual map `M.mulVecLin`. Each column
of `M` belongs to this range through its standard unit-vector preimage.
Expanding that column in the basis gives its coefficients `q`; the basis
vectors supply `p`. Applying coordinate evaluation to `sum_repr` proves
`M(i,j)=sum_s p(s,i)*q(s,j)` at every matrix entry. This is a universal
kernel proof of existence, not a native factorization oracle or assumed
numeric rank table. `fixed_group_compression` forms the corresponding
finite list, including the rank-zero empty case, and preserves the group.
The length lemmas give the exact replacement-length identity and strict
shortening whenever the new group is shorter. The final module separately
proves deletion of an entire group with zero common factor.

[BasisChanges.lean](../../../lean/T_7_2/ordinary_pair_transformations/BasisChanges.lean)
proves the matrix change `(B*S)*(C*T.transpose).transpose=B*C.transpose`
from the explicit premise `S*T=I`. Its binary GL2 enumeration contains
exactly the six invertible two-by-two matrices and their correct two-sided
inverses. This provides coefficient-preserving changes in every actual
fixed slot through the same matrix/group bridge.

The full rank-two completeness assertion is also closed. Its premises
are independence of the original columns of both `B` and `C`, and exact
equality `B*C.transpose=P*Q.transpose` for the proposed new factors.
Independence gives left inverses `L*B=I` and `R*C=I`. With `S=L*P` and
`T=Q.transpose*R.transpose`, the matrix equality gives `S*T=I`; the checked
two-dimensional binary inverse identity also gives `T*S=I`. Multiplication
by these inverses proves `P=B*S` and `Q=C*T.transpose`. Applying `L` proves
uniqueness of `S`, and its determinant is nonzero. No independence of the
new columns is assumed as an extra oracle.

`every_two_column_factorization` specializes this result to the six actual
GL2 matrices. `gl2_changes_are_native` proves their ordered pair lists
are exactly the original pair, its swap, the two flip orientations and
their swaps, in all three fixed slots. `complete_two_term_replacements`
then classifies every other factorization of that same rank-two matrix.
Thus there are three unordered replacements under these precise premises.

Equality of the remaining-slot matrix must be retained in this statement.
If the common factor is zero, equality of the full tensor contributions
alone imposes no condition on that matrix; zero-group deletion handles
this case. For a nonzero common factor a suitable coordinate can recover
matrix equality from group coefficient equality, but this additional
implication is not silently supplied as a premise-free classification.
The theorem classifies fixed-factor rank-two matrix factorizations and
does not assert reachability of every shorter tensor decomposition.

[Ranks.lean](../../../lean/T_7_2/ordinary_pair_transformations/Ranks.lean)
proves the independent case has matrix rank two. Sandwiching the product
between the two left inverses gives an actual two-dimensional identity,
providing the lower bound; width two gives the upper bound. If either
original column pair is dependent, its rank is strictly below two, and
the matrix-product rank inequalities give rank below two for the product.
The universal group compression then supplies a replacement of length
less than two. This establishes the dependent-case shortening without
assuming tensor-rank additivity or minimality of the original formula.

[MaskArithmetic.lean](../../../lean/T_7_2/ordinary_pair_transformations/MaskArithmetic.lean)
uses actual bounded seven-bit words and proves that their XOR remains
below 128, so the explicit modulus does not change its value. Decoding
XOR is exactly vector addition at every coordinate. This closes the
native mask interpretation for both input covectors and output vectors,
including their degree-six coordinates.

[Complete.lean](../../../lean/T_7_2/ordinary_pair_transformations/Complete.lean)
defines a step as a permutation of complete triples or a local replacement
with a proved `Equivalent` premise. Its finite chain is the reflexive
transitive closure of those justified steps. Induction proves coefficient
equivalence of the endpoints, and the already closed list bridge proves
both coefficient exactness and genuine quotient exactness of the final
list. This relation requires actual proof of each replacement; it does
not validate an unprovided native transcript, construct a path to length
seventeen, or state completeness of a search algorithm.

The read-only [additional verification script](verify_construction_bindings.py)
authenticates all accepted original producer scopes and the complete
nine-source closure. It independently checks all 114,688 scalar seven-bit
XOR cases, all sixteen two-by-two binary matrices against the exact six,
48 inverse scalar entries and 576 actual slot/orientation correspondences
between the GL2 formulas and native ordered flip lists. These finite checks
corroborate concrete constructors; the universal compression, rank,
classification and finite-chain statements come from Lean.

The [original final audit](../../../lean/T_7_2/ordinary_pair_transformations/complete_verification.json)
has SHA-256 `87c76fc17447298c1f3eaca624ce0fef16b959d72a647ec259b7cef4a724ecc0`.
It has one fresh Complete command and eight exact original accepted
object reuses, with nine preserved original before-command manifests,
33 actual imported source/object tuples and 45 standard axiom reports.
The compression, mask, basis and ranks scopes are authenticated separately,
as were the prior list/flip scopes. Actual sources, original accepted
object bytes, copied objects, producer records and imported manifests are
physically rehashed; source equality is never used to infer object equality.
Only `propext`, `Classical.choice` and `Quot.sound` occur in accepted reports.

The additional binding also retains the exact UTF-8 bytes of the actual
completed Root receipt, whose SHA-256 is
`3d170be6541ddff280a1b62047e2bd26abd877166de532a34a494d3c4a880915`.
That independent nine-source gate performs seven fresh successful kernel
commands and reuses the two exact original quotient/mask objects. It
preserves nine genuine before-command manifests, 33 actual imported
source/object tuples and 45 standard axiom reports. The script reads
and compares all nine actual original object byte strings with the
Root gate objects; every comparison succeeds. The receipt's recorded
source equality alone supplies none of those object comparisons.
The checker's `--fresh-gate` argument accepts an exact byte-identical
copy of this retained completed receipt at another location.

Lean is 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, and
mathlib is `d13f23b723b8a846827a245b89c10fc7d3f11612`.
The [complete semantic correspondence](../../../lean/T_7_2/ordinary_pair_transformations/semantics.md)
provides fresh-source reproduction and makes the same matrix-equality
boundary explicit. A newly proposed literal formula still requires its
own actual coefficient and quotient certificate. All preceding bindings
remain frozen, and this review runs no compiler, solver or construction
search and changes no production state.
