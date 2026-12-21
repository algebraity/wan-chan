# Independent review of the common-kernel three-dimensional extension route

The common-kernel reduction, complete finite extension cover and frozen
24-case encoder pass independent review. No missing extension or invalid
opposite-color normalization was found. The conclusions remain conditional
on the proposed plane65 live13/point8 and regular-two-slack premises,
and on formal coverage/composition plus independent refutations. This
review makes no new tensor-rank claim and starts no solver.

The exact audited encoder SHA-256 is
`55ca10e3b195e0735e07784ef83b4cf1cfd5f1bf4e3207742de40f5596b50d9e`.
The frozen [`input.json`](input.json) SHA-256 is
`fedfbbdadb94635b7c19a0051d58b0d5c9c11528d99f38abb796b3f12ef423c0`.
The independent code and retained output are
[`independent_audit.py`](independent_audit.py) and
[`independent_audit.json`](independent_audit.json).

## The common-kernel argument preserves every selected decomposition

Pad any decomposition of length at most18 to eighteen slots. If its
first family has exactly13 factors live on a two-dimensional plane R,
the other five covectors all annihilate R. Their five scalar equations
define a common kernel K of codimension at most five in the
eight-dimensional ambient space. Therefore `dim K>=3`, with `R<=K`.
There exists v in `K\R`; U=span(R,v) has dimension three and is
annihilated by all five discarded first factors. The actual tensor
restricted to U in that mode uses exactly the remaining13 slots. Each
of their first factors is nonzero on R. This argument allows zero or
repeated covectors and does not assume a minimal restricted algorithm.

The first-factor R colors are the three nonzero covectors on R. Let
their multiplicities be n1,n2,n3. They sum to13; the three point8 bounds
say `n1+n2`, `n1+n3`, `n2+n3` are at least8. Exhaustively or directly,
the only triples are the three ordered permutations of(3,5,5) and
the three ordered permutations of(4,4,5). This proves the six-profile
cover; it is not a catalogue assumption.

## Actual automorphisms, extensions and orbit witnesses

The audit independently enumerates all168 invertible packed3×3 matrices
over F2, constructs conjugation and transpose-conjugation on the actual
documented sl3 basis, and obtains336 distinct linear maps. It verifies
each map is invertible and preserves every one of the512 actual trace
tensor coefficients, for172,032 coefficient comparisons. This derivation
does not import `symmetry.automorphisms`. Its sorted336-map list matches
every literal entry of `Sl3Rank.PC.autImgs` exactly, so the frozen index
convention is also checked.

For `R={0,27,230,253}`, exactly42 of those actual maps stabilize R.
Every three-dimensional extension is U=span(R,v) for some v outside R.
Each extension has exactly four possible extra vectors, the coset v+R;
there are `(256-4)/4=63` extensions. The independently enumerated63
extensions split into disjoint orbits of sizes21,14,21,7, represented
respectively by v=1,5,6,38. Their union is the entire63-extension set.

Every frozen extension-table entry is replayed against the independent
automorphism list. Its map, inverse index, whole-extension image,
extra-vector image and induced covector-color pullback agree. All eight
plane transports are likewise checked, including inverses. Independently
reconstructed actual irreducible trace-zero points yield the same eight
regular planes, and the actual336-map orbit of R is exactly that set.

The actual stabilizer's action on R colors is the cyclic three-element
subgroup. The six ordered profiles above are closed under it. Arbitrary
independent GL2 transformations of the opposite families are not used.

## Transport direction and the affine extra-vector issue

The frozen witness maps run from the representative extension to the
listed extension. If phi(Urep)=U and U lies in the common kernel of the
five original first factors, pull back every trace covector by phi.
The tensor stays actual because the same phi acts in all three modes.
For each of those five factors, `(a composed with phi)(Urep)=0`.
The first-family R-live count is preserved since phi stabilizes R.
Its color profile is only permuted, as recorded in the table.

An arbitrary choice of v for a subspace U need not be the exact image
of the retained representative vector. It can differ by an element of
R. There are34 frozen witnesses whose extra-vector image differs from
the smallest retained coset vector by a nonzero R vector. This is
harmless here: after transport the thirteen first-factor values at
the fixed representative vector are independently free alpha bits.
Replacing v by `v+r` changes a live value by its already known R
evaluation at r; this is a bijective affine change of those alpha bits.
All five discarded factors vanish on R and U, so their value remains
zero. No fixed alpha normalization is imposed.

For another actual regular plane, first pull back along its canonical
plane transport, then along the relevant extension witness. This
composition preserves the tensor, all plane floor/orientation premises,
and the five vanishing factors. It yields one of the24 retained cases.

## Exact query coordinates and clauses

The opposite factors are evaluations on the full R-adapted physical
basis `[27,230,1,2,4,8,32,64]`. This is an invertible basis. The
unnormalized base retains all `18*2*8=288` opposite-factor bits. The
thirteen alpha bits give301 semantic bits. The five outside slots have
zero first-factor values on all of U but retain unrestricted opposite
factors as auxiliary slots for the global R floors and orientations.

The first two slice tables are actual contractions at27 and230. The
third is the actual contraction at the chosen representative extra
vector. Their entries are evaluations of the actual matrix on the same
physical opposite basis, rather than a quotient that silently discards
R coordinates. The new64 equations are exactly

`M_v[j,k] = Σ_(t<13) alpha[t] B_t[j] C_t[k]`.

The v matrix need not annihilate R. Keeping every j,k cell, including
the R coordinates, and setting `normalized=False` is therefore essential.
The code does both. There is no independent normalization of opposite
R colors and no first-factor color-normalization assumption beyond the
six completely enumerated multiplicity profiles.

For all24 cases the audit independently rebuilds each of the192 actual
adapted target coefficients from packed3×3 matrix multiplication and
trace. It also expands the actual emitted assertion gate DAGs as
Boolean polynomials in all301 semantic bits. The128 pencil equations
and64 alpha equations agree exactly with the displayed tensor
expressions:4,608 symbolic equation comparisons. It reproduces each
frozen DIMACS SHA-256, variable count, clause count, alpha-variable list
and target table without writing any formula or proof stream.

The base retains opposite point8/live13 floor counters and the existing
opposite weight8/weight9 orientation guards. The extension explicitly
adds the first-family orientations triggered by its constant profile.
For(3,5,5) these use12 choice variables; for(4,4,5) they use18. Requiring
at least one valid kernel choice suffices; pairwise exclusivity is not
needed for preservation or for existence of an annihilating direction.
The generic regular-two-slack argument supplies valid choices for every
actual selected decomposition.

Sorting compares only the two opposite factors inside each fixed
first-color block. The alpha values can be permuted together with their
terms, so this loses no case. Equal opposite-factor tuples do not need
an additional alpha order.

## Actual positive control and remaining scope

The D19 control uses nineteen slots, fourteen first-family R-live slots
and five R-zero slots. Its chosen v=3 lies outside R and annihilates all
five zero-on-R first factors. The audit independently checks the source
D19 decomposition on all512 actual trace coefficients, using the trace
pairing reconstructed from physical matrices to convert its output
factors. It reproduces every adapted opposite factor, sorted slot,
first-family alpha value and all192 adapted contraction coefficients.

It evaluates every equivalence gate and intended sequential-counter
value, chooses valid kernel directions for all20 independent orientation
groups, and directly checks all24,860 control clauses. The318 fixed
semantic bits and entire control DIMACS digest match the frozen table.
This is an actual positive circuit control; it does not assert that a
rank18 decomposition exists.

A SAT model of any retained query describes a necessary U restriction
and its auxiliary opposite-family floor data. It need not extend to
the full tensor. Conversely every actual rank18 selected case has such
a model by the common-kernel and transport arguments. Verified UNSAT
of all24 cases could therefore exclude exactly13-live first families
once the stated universal floor/orientation premises and this coverage
are composed in Lean. Together with live13 it would then imply live14.
Individual failures, timeouts, the positive control or this Python
audit do not alone establish that universal statement or rank19.
