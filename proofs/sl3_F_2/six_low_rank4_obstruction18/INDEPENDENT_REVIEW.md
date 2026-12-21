# Independent complete six-omission review

**PASS, 14 October 2026.** The owned independent reconstruction passed
in 77.491374 seconds. It uses owned elementary tensor-array and polynomial
helpers, and imports no analytic verifier, generator, Gaussian routine,
or solver. It writes only its own `independent_audit.json`. Frozen
analytic source, data and cover were unchanged.

Reviewed data SHA-256:
`a7a629a91f204ce4371482ab0d6a67379f05afd00dea0f75578c7fcd361ecec3`.
Reviewed cover SHA-256:
`e9965bfe71a67cea011c28c26d44215d7bd22c30af7871e0d08e10feeab24130`.
Reviewed analytic verifier SHA-256:
`4af31c5bd7c5b3428811ee73608442e3b19acdcb9c30f979d0e9a1fbacc3bf0b`.
Owned independent audit source SHA-256:
`ba0d8a9a9f6763ff21c2871bb6919a5e6cce1acbc44f7e0fd08d324ff9271f5f`.

## Complete cover and transport semantics

The canonical arrays and their generator rows were independently checked
against all 256 binary input words. Their weight-six input sets have
sizes 19 and 20. The cover's sources are exactly all 27,132 and 38,760
six-subsets, without missing or duplicate source records. Each record
has an invertible eight-input map and a whole-term permutation. All
527,136 basis-word identities and every source-to-representative set
identity passed. There are 443 and 138 distinct representatives, and the
data has exactly one proof for each of these 581 keys. This explicit
cover does not require trusting orbit enumeration or a group catalogue.

The direction of transport is correct. The recorded identity is
`code(Hx)=perm_pi(code(x))`, where an old term `j` moves to `pi(j)`.
Pull back the tensor by `H^-1` in **all three arguments**, then reindex
whole terms by `pi`. The first factors return to their canonical order,
and the omitted input set becomes the representative set. Simultaneous
pullback preserves symmetry, alternation and contraction ranks; an
actual-tensor automorphism is not required. Transforming only the first
argument would not justify the symmetry premise, and that is not the
transport used here.

## Domains, linear coverage and homogeneous minors

At a retained weight-six input, the contraction is a sum of six active
products and has rank six. Both active six-column maps are injective.
The contraction annihilates that input by alternation, so every active
opposite factor annihilates it; symmetry gives the same conclusion in
the other opposite family. This proves the stored slot domains without
assuming nonzero factors globally, full-radical containment, or ranks
on omitted inputs.

The independent audit reconstructed all 10,458 slot annihilator domains
and all ordered domain tensor generators. It rebuilt the 1,088
necessary coordinate equations for every case. The 138,500 source,
reduced, and full-tensor RREF XOR certificates were checked with distinct
bounded hints. Each pivot submatrix is an identity, and the 40,800
canonical free-coordinate vectors satisfy every original row. Together
these checks prove complete linear solution formulas; no numerical
nullspace dimension is taken on faith.

All 386,376 ordinary homogeneous minor polynomials were independently
reconstructed. Every one of the 8,346 selected XORs cancels the mixed
monomials and leaves precisely the stated nonzero square coefficient
mask. A binary linear form squared equals that polynomial over
characteristic two. Its vanishing implies the linear form vanishes over
a field, so the subsequent homogeneous parameter formula is necessary.
All reductions preserve genuine square monomials. No Boolean square
replacement occurs.

## Complete contradictions

The 526 direct cases comprise 261 retained-rank-six contradictions and
265 minimum-four contradictions. Radical bases are independent, their
inputs satisfy the required retained or nonzero condition, and all
20,080 entry certificates cover the exact matrix-row times radical-basis
sets. Each coefficient vector was independently reconstructed before
the relevant last reduction and checked as its stated XOR of necessary
rows. Every resulting final generator also annihilates the radical.
These direct arguments are valid over any characteristic-two field
under the fixed-factor, retained-rank and binary-input rank premises.

For all 55 binary image cases, the audit checked an independent tensor
image basis, bounded image coordinates for **every** final parameter
generator, and an exactly complete ordered list of all `2^d` image
vectors, including zero. There are 13,124 candidates. Of these, 12,743
have directly verified radical witnesses violating either a retained
rank-six or nonzero-input minimum-four premise. No rank-eight leaf is
needed in the frozen data.

The remaining 381 candidates have particular preimages under the entire
512-entry tensor map. All corresponding unit-pivot RREF certificates
and homogeneous free-coordinate covers were checked, so subtracting
each particular preimage gives its **complete** affine preimage over a
characteristic-two field. The audit rebuilt the selected affine minors
with constant, linear, square and mixed positions kept separate. All
381 bounded, distinct hint lists, totaling 1,546 selected minors, XOR to
**exactly the ordinary polynomial one**. No identity `z^2=z` is used.
Thus product-slot matrices cannot realize any of these fixed targets.
Each fixed-target contradiction is field-generic; the preceding finite
image list remains binary and therefore does not cover arbitrary
extension-field coefficients.

## Conditional consequence and limits

Every six-subset omission is excluded for either fixed selected code
array under the stated symmetry, alternation, retained rank-six and
minimum-four premises. For an actual binary bracket decomposition in
one of these two code branches, nonzero contractions have rank four or
six. If at most six weight-six inputs had rank four, an omission set of
size six could contain all of them; every retained input would have
rank six, contradicting the complete theorem. Hence **at least seven
selected weight-six inputs have actual contraction rank four**.

No rank premise on the six omissions is used in the audited case
proofs. No global minimum-six factor code, no classification of other
factor families, no semisimple/flag type premise, and no catalogue
completeness assumption is introduced. The complete theorem is binary
because its finite image leaves are binary. It does not exclude rank
eighteen globally or prove rank nineteen over any field. Lean
formalization and semantic composition remain pending; no production
constraint is admitted by this review. The certified interval remains
18–19.
