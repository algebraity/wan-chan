# A finite shortening-cover recipe for binary code completeness

This is a self-contained completeness recipe for classifying binary
`[18,8,≥6]` codes, with zero coordinates allowed during intermediate stages.
It gives no tensor-rank bound and does not assert that the 918 published
records are complete. A pilot finite checker verifies the initial stages;
the full eight-stage cover and its Lean proof are still required.

The catalogue method is reviewed in
[the primary classification source](../../../references/sl3_F_2/Bouyukliev_Bouyuklieva_Kurz2020_classification/REVIEW.md).
The construction below is an elementary alternative certificate format.
It requires only coverage of code classes, not uniqueness of canonical
representatives or a trusted canonical-labeling program.

## Shortening and extension theorem

For j=0,…,8, consider binary subspaces of dimension j and length 10+j,
whose nonzero words have weight at least six. Stage zero has the single
zero code of length ten. Any positive-dimensional code has a coordinate
where evaluation is nonzero. Move that coordinate to the last position.
The kernel of its evaluation has dimension j−1. Delete its zero last
coordinate to obtain a code C of length 9+j, dimension j−1 and minimum
distance at least six. This remains true if other coordinates of C are zero.

Choose one word of the original code with final coordinate one. Write it
as `(v,1)`. The entire original code is

`{(u,0):u∈C} ∪ {(v+u,1):u∈C}`.

Changing v by a word of C does not change this extension. Thus all possible
extensions are indexed by the quotient F2^(9+j)/C. Its dimension is
`(9+j)−(j−1)=10`, so there are **exactly 1,024 cosets at every stage**.
Use a reduced basis of C to enumerate explicit coset representatives.
The extension has minimum distance at least six precisely when

`wt(v+u)+1 ≥ 6` for every u∈C.

At most 128 parent words need inspection, even at the final stage j=8.
An invalid extension has a short-word witness u∈C with wt(v+u)<5.
This proves that every target code arises by the displayed eight-stage
extension process, up to coordinate permutation, without assuming
projectivity, full support in intermediate stages, or an even code.

## Local coverage certificate

At each stage retain a finite list of parent representatives. For every
parent and each of its 1,024 explicit coset representatives, supply either:

1. A parent word u witnessing an invalid minimum distance.
2. A next-stage retained representative, a coordinate permutation, and
   an invertible binary row-basis map that sends the extended generator
   to that representative.

Checking option 2 needs only permutation validity and equality of the
transformed generator entries, or mutual row-span inclusion. Uniqueness
of representatives is unnecessary: duplicates merely increase work. A
canonicalizer may find the witnesses, but the checker need not trust it.
By induction over the stages, every code is equivalent to a retained
representative. At stage eight, verify that each retained full-support
code maps to one of the 918 literal catalogue records. This would establish
the needed coverage theorem even if the retained list contains duplicates.

There is a deliberate distinction from merely checking all published
generators: the 1,024-child cover for **every retained parent** is the
completeness obligation. Source hashes and catalogue cardinality alone
do not establish it. Pruning a valid child without a checked equivalence
witness or another proved impossibility would break this recipe.

## Formalization path and practical limits

The generic Lean proof needs shortening's dimension drop at a nonzero
coordinate, quotient-coset coverage, and invariance under coordinate
permutation. Binary row-span reduction and explicit permutation checks
already have nearby infrastructure in this project. The finite layer
checks the complete 1,024-entry parent tables and their distance/equivalence
witnesses. The source program and canonicalizer remain untrusted.

The size depends on the intermediate representative counts. This recipe
avoids both an 80-bit systematic-matrix brute force and formal verification
of an entire canonical-labeling implementation. It does not guarantee that
the full cover is small enough or fast enough; initial-stage counts must
be measured before committing substantial resources. More aggressive
canonical-parent pruning would need its own coverage proof.

## Verified initial-stage pilot

The current finite pilot covers stages of dimensions zero through three,
with representative counts **1, 6, 14, 24**. Its independent checker
verifies all **21,504** parent cosets: 12,893 explicit short-word
rejections and 8,611 explicit coordinate-permutation/row-basis
equivalences. It independently verifies the row spans, dimensions,
minimum distances and quotient partition, and does not trust the
generator's canonicalizer. The certificate SHA256 is
`4c966c6e6cfac07299a8dd599247eb81b0c13e8adf05f653590785496e952932`.

Reproduce with `PYTHONDONTWRITEBYTECODE=1 python3
proofs/sl3_F_2/code_shortening_cover/pilot.py --max-dimension 3`, then
`PYTHONDONTWRITEBYTECODE=1 python3
proofs/sl3_F_2/code_shortening_cover/independent_audit.py`.
The generation took approximately12 seconds and the independent audit
less than one second on this workspace. These measurements concern only
the first three stages, not a full918-record completeness certificate.
Five further stages and matching Lean proofs remain unperformed.

## Limits for the current ordinary rank-18 problem

Every factor code of an exact ordinary decomposition is eight-dimensional
because τ is concise. The certified lower18 implies every factor is
nonzero, so its length-18 code has no zero coordinate. However, current
universal point floors only give minimum distance four: weights four and
five at rank-four directions have not been excluded. Therefore the 918
distance-six catalogue does **not yet cover all possible rank-18 factor
families**. A complete catalogue theorem would still require a preceding
minimum-distance-six theorem, or a separate treatment of the distance-four
and distance-five branches.

Even in the distance-six branch, code equivalence permits an arbitrary
GL8 row-basis change, which changes the placement of the code relative to
the actual tensor's contraction ranks and radicals. Eliminating a few
orientations does not eliminate a catalogue code. A rigorous rank19 route
must exclude all orientations, perhaps by a separate finite encoding of
the invertible basis map and the actual tensor constraints.

The literal records provide no simple tight-word counting contradiction:
their numbers of weight-six words range from 19 to 60 (41 to 60 for even
records), while the cross-mode rank-six cut separates their regular
weight-six directions among 206 points. Three maxima total only 180, so
this count cannot force an overlap. Of the records, 26 have repeated
generator columns; projectivity is not an automatic catalogue property.
These are literal-record observations, not consequences of an admitted
complete classification theorem.
