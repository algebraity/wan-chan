# Independent review of exact ordinary slice-space compression

The accepted formalization matches the complete
[analytic criteria](proof.md) for arbitrary finite binary coefficient
tensors. Let \(W\) be the span of all actual slices in the chosen slot,
and \(d=\dim W\). An ordinary formula of length at most \(d\) exists
exactly when the nonzero dyads in \(W\) span \(W\). A formula of length
at most \(d+1\) exists exactly when that direct criterion holds or an
actual outside dyad \(D\) has
\(W\subseteq\mathcal R(W+\langle D\rangle)\).
No symmetric-factor restriction is imposed, and zero tensors, shorter
formulas, repeated summands and nonminimal starting formulas are covered.

`formula_contains_slices` concerns a single complete formula, so every
slice lies in the same dyad span. Its dimension is at most the number
of summands. At dimension \(d\), containment forces equality with
\(W\). At dimension \(d+1\), the proof chooses one **actual** dyad
from the supplied formula outside \(W\); the codimension-one inclusion
forces the extension to equal the entire formula's dyad span. It does
not replace whole-tensor exactness with unrelated contraction witnesses.

The constructive converse `construct_from_closure` extracts a basis
of actual nonzero dyads, writes every whole slice in that one basis,
and uses its expansion coefficients as the first factors. The resulting
summands therefore prove each coefficient of the entire tensor. Classical
basis selection is used as an existence theorem, with no executable
enumeration or successful application hidden in its premise.

The support restriction on the extra dyad is complete. Linear retractions
onto the second and third supports of a known starting formula preserve
its tensor. The proof applies these same maps to **any** competing
formula, without assuming it originally has supported factors. Terms
may become zero. The selected outside dyad in the retracted formula
then has factors inside the two original supports. This excludes no
possible competitor at the tested bound.

The finite binary procedure also matches its mathematical test.
`word_bit` proves the little-endian natural bit convention, while
the basis-word maps are exhaustive and injective for all dimensions,
including zero. Nonzero address means nonzero basis sum. A nonzero
binary matrix is a dyad exactly when its rows are zero or one common
nonzero row. `census_closure` identifies the span of the entire finite
rank-one census with the mathematical rank-one closure, and the final
direct/extension equivalences consume exactly that closure.

The other two selected-slot criteria use one reversible permutation of
all coefficient indices and all summand factors. They preserve the
same complete coefficient identity and exact formula length.
`replace_exact` retains the complementary terms of a full formula and
replaces only a subformula having the same entire tensor. Its
`replace_genuine_quotient` specialization proves arbitrary multiplication
in the actual \(\mathbb F_2[x]/(x^7)\) quotient using the accepted
power-basis bridge. It has no normalization, sorting, distinctness or
nonzero-term premise.

The independent physical check authenticates the original complete
nine-source closure and all seven original component producer audits.
Every source, original regular object and exact reuse copy is rehashed.
All nine unique before-command manifests and 28 original imported
source/object tuples are retained and checked. The 58 printed reports
in the complete scope use only `propext`, `Classical.choice` and
`Quot.sound`. Source equality is not substituted for physical object
authentication. This component review does not authenticate a separate
fresh Root gate.

The existing native verifier is read and replayed as finite corroboration.
It compares both criteria, in all three slots of each of the 256 actual
binary \(2\times2\times2\) tensors, against shortest sums of all
27 actual nonzero rank-one tensors. Its 6,051 reconstructions check
whole arrays. This exhaustive small-dimension calculation is clearly
separate from the universal Lean proof and from a successful
compression of any full \(T_7(2)\) witness.

The review supplies no improved full rank, orbit exhaustion or native
construction-search conclusion. A failed local criterion gives a
statement about its exact subformula at the tested bound; a successful
upper construction still requires its complete resulting triples,
all 343 actual multiplication coefficients and genuine quotient
verification.

Reproduce the read-only component comparison with
`python -B proofs/T_7_2/ordinary_slice_space_compression/verify_component_bindings.py`.
It starts no compiler, construction search, solver or production replay.
