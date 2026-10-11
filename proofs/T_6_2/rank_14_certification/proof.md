# Conditional certification of ordinary tensor rank14 for T6(2)

**Status: independently certified ordinary tensor rank 14.** The main thirteen-slot portfolio returned inline-checked UNSAT at 2026-10-11T03:16:02.067882 UTC. The corrected [independent exact-CNF RAM RUP replay](../../../results/T_6_2/rank13/independent_ram_verification.json) passed at 2026-10-11T03:20:11.749581 UTC, with solver exit 20, checker exit 0, all 207,651 authenticated originals and 719,681 checked derived clauses. The eight applied mathematical packets have checked public Lean sources and reviewed actual generators; the exact fourteen-term upper witness is independently checked. This is a combined mathematical, implementation and external-proof certificate. The final Lean theorem retains its explicit `NoThirteen` argument: no unconditional kernel proof of the external clausal refutation is claimed. The first failed replay remains failed provenance and supplies no proof evidence.

## Actual algebra, independent factors, and zero padding

Let A=F2[x]/(x^6), with actual quotient basis1,x,x²,x³,x⁴,x⁵. Ordinary
tensor rank is the least r for which there exist independent families of
linear scalar forms alpha_s,beta_s and actual output elements c_s with

ab=sum_(s=1)^r alpha_s(a) beta_s(b)c_s

for all a,b in A. The two form families may differ, and repeated forms
and zero factors are permitted when expressing an upper bound.

The checked [quotient and coordinate semantics](../../../lean/T_6_2/encoding_semantics/semantics.md)
identify every actual quotient element with one six-coordinate F2 vector.
The checked functional expansion represents every input functional as a
dot product with its six basis values. Thus this representation covers
all ordinary formulas, not a symmetric or selected special family.

If rank(A)<=13, take an r-term formula with r<=13 and append13-r zero
summands. This gives a length13 ordinary formula. In coordinates its
independent arrays u,v,w:Fin13->F2^6 satisfy all216 equations

sum_s u_s(i)v_s(j)w_s(k)=T(i,j,k),
T(i,j,k)=[i+j=k], 0<=i,j,k<6.

Here i+j is the ordinary integer sum. Products of degree at least6 vanish.
The proved coefficient/quotient equivalence identifies these equations
with actual multiplication on all inputs. No wraparound target is used.

Conversely every such coefficient solution is an ordinary formula of
length13 and hence an upper bound13. Six-bit masks represent all field
covectors and outputs exactly, using bit i for coordinate i.

## The eight applied packets preserve the existence implication

The distinction between necessary conditions and existence
normalizations is essential. We do not require that every original
labeled formula satisfies canonical bits. We construct a new exact
formula and fresh auxiliary assignments satisfying every applied packet.

### 1. Normalize one first form and order the twelve unselected terms

The actual coefficient equation for x⁵*1=x⁵ selects a term with u_s(5)=1,
v_s(0)=1 and w_s(5)=1. Reverse its first covector to a quotient element z.
The identity u_s(a)=lambda(za), where lambda extracts coefficient5,
shows z0=1, so z is a unit. Precomposing all first forms by multiplication
by z^-1 and multiplying every output by z preserves the product and
normalizes this first form to lambda, mask32. Its second constant bit
remains1 and its output remains nonzero.

Move its whole triple to index0 and sort only the twelve other whole
triples by unsigned first mask, allowing equality. Whole-term
permutations preserve every coefficient sum. The checked
[normalization theorem](../../../lean/T_6_2/unit_first_form_normalization/Normalization.lean)
supplies exact auxiliary extensions for the eleven comparisons. The
packet has426 clauses and99 fresh comparator variables.

### 2. At least eight coupled low-four-coordinate terms

Restrict both inputs to V=span(1,x,x²,x³), and project outputs using rows
[45,54,10,40]. The checked input map E has columns[1,6,3,13], inverse
[1,5,7,14], and satisfies the actual coefficient identity

B(Ea,Eb)=P(ab)+a3*b3*1_B,

where B=F4[epsilon]/epsilon² has its previously certified ordinary binary
rank at least9. Retain exactly the terms whose first and second forms
both restrict nontrivially to V. If m remain, adding this single correction
and applying E^-1 gives a genuine(m+1)-term ordinary B formula. Thus m>=8.
This is a new checked T6 restriction/correction bridge; no cyclic rank
constraint is transferred without a tensor identity.

The selected first mask32 is inactive on V, so at least8 of the twelve
tails satisfy the coupled predicate. The checked
[packet extension](../../../lean/T_6_2/coupled_support_packet/Link.lean)
defines each flag exactly by eighteen membership clauses and supplies
all792 positive five-subset clauses. This adds1008 clauses and12 fresh
flags. The alpha and beta restrictions remain independent.

### 3. All eighteen monomial counts

Multiplication by x^i has an actual shifted identity minor of size6-i.
The contraction of an ordinary formula factors through its active
positions, so at least6-i first covectors and at least6-i second covectors
have coordinate i equal to1. The exact truncated coefficient involution

(u,v,w)->(reverse(w),v,reverse(u))

gives the output coordinate lower countk+1. This is a proved slot change
of the target, not equality of any factors in a decomposition.

The [closed monomial clauses](../../../lean/T_6_2/monomial_slot_weights/Clauses.lean)
use all13 labeled positions. At least k true bits means every subset
of size14-k contains a true bit. The packet adds7140 clauses and no new
variables; zero and repeated terms remain within its scope.

### 4. Canonical left socle slice

Let H=span(1,...,x⁴). The normalized index0 first form is lambda and
vanishes on H, so the twelve tails already compute H x A. Replace term0
by(32,1,32) and delete every tail's first top coefficient. This is a new
exact formula because a=h+a5*x⁵ gives

ab=hb+a5*b0*x⁵.

Re-sort all whole tail triples. The
[closed preservation theorem](../../../lean/T_6_2/canonical_socle_normalization/Packet.lean)
provides fresh comparators and coupled flags for that newly constructed
primary assignment and re-derives the old necessary counts. The23 unit
clauses introduce no new variables. No lower bound for H multiplication
is assumed.

### 5. Full-formula ker(a2) support and factor exclusions

For any square-zero operator N on an n-dimensional binary space, the
checked [pencil lemma](../../../lean/T_6_2/square_zero_pencil_bound/Pencil.lean)
proves

rank(A)+rank(I+A)+rank(I+N+A)>=n+rank(N).

Grouping arbitrary ordinary terms by their three nonzero binary
two-slice evaluations gives at least n+rank(N) active terms in the pencil.
Certified native contractions and four actual square-zero normalizations
give seven plane supports[7,9,9,9,9,9,9] in each of the three-dimensional
bases[1,2,8] and[1,2,24]. Every nonzero first form is active on six of
their seven planes, so support is at least11.

The checked48 full-target transports include actual coefficient
identities, support inclusion, and omission of a specified active term.
Strict support counting lifts these bounds to support12 on[1,2,8,32],
[1,2,24,32], [1,2,8,16], then support13 on[1,2,8,16,32]. The
[closed induction](../../../lean/T_6_2/ker_a2_lower_bound/Induction.lean)
counts arbitrary exact **full** formulas at arbitrary length. No
standalone restricted-rank claim is needed here.

A first mask0 or4 leaves at most12 active positions on that last
subspace in a length13 formula. Checked unit transports also exclude
first masks5,6,7. Commutativity excludes the same independent second
masks. The actual coefficient reversal excludes output masks0,8,24,40,56.
The [exact exclusion packet](../../../lean/T_6_2/ker_a2_exclusion_packet/Exclusions.lean)
adds195 primary clauses. The same support theorem proves every full
ordinary formula has length at least13. This result precedes, and does
not depend on, the eventual rank13 CNF refutation.

### 6. First-tail subspace pairs

The support12 bounds on[1,2,8,32] and[1,2,24,32] contain active index0.
Deleting its contribution leaves at least11 active tails among12. With
all first-tail top coefficients zero, the two activation predicates are

a0 OR a1 OR a3,
a0 OR a1 OR(a3 XOR a4).

No two distinct tails can be inactive together. The
[checked Boolean expansion](../../../lean/T_6_2/tail_subspace_pair_clauses/Pairs.lean)
gives66 six-literal direct clauses and264 eight-literal four-pattern
clauses.330 clauses and no new variables are added.

### 7. Canonical right socle slice, preserving all older packets

The coefficient at(0,5,5) selects a second form active at x⁵. It is a
tail term, because the old canonical index0 second form is mask1 and
vanishes at x⁵. The checked right-input unit precomposition and output
compensation normalize its second form to32. This isotopy leaves the
first family unchanged and fixes the whole left canonical triple:
units with constant coefficient1 fix the constant form and the x⁵ output.
No top-output-bit claim is made for the transformed selected output.

Move the selected whole triple to index1, fixing0. Replace it by(1,32,32)
and clear second top coefficients at indices2,...,12. On right inputs in
H the old selected term vanishes and all other contributions are
unchanged. On right x⁵ the replacement alone gives a0*x⁵. This proves
all216 genuine coefficient equations. Both canonical triples and all
first-tail top zeros remain valid.

Sort the eleven remaining whole triples, fixing0 and1. The independently
proved full lower13 excludes zero first forms in this new exact formula,
so first mask1 at index1 is at most every remaining first mask. Hence
the original twelve-tail comparison order is satisfied. This use of
lower13 is not circular with the new exclusion of rank13.

The complete
[bilateral packet theorem](../../../lean/T_6_2/bilateral_socle_normalization/Packet.lean)
supplies one new exact primary assignment,28 exact new unit predicates,
all prior monomial/exclusion/subspace clauses, and fresh comparator and
coupled auxiliary extensions. Old auxiliary values are never assumed to
survive a changed primary assignment. The28 units are five low first
bits at1, six second bits and six output bits at1, and eleven remaining
second top zeros. No new variable is introduced.

### 8. All nonzero contraction evaluations

The checked
[arbitrary-length field bounds](../../../lean/T_6_2/all_nonzero_contraction_weights/Weights.lean)
cover every nonzero six-bit input vector. For lowest set indexd, an actual
shifted square minor with a checked inverse gives rank at least6-d, and
the ordinary active-term contraction factorization gives at least that
many evaluating first forms. Actual input exchange gives the second
bound. The actual coefficient reversal and dot-product reindexing give
at least e+1 active outputs for a nonzero output functional of highest
set indexe. Outputs remain actual coefficient vectors, and no equality
of factor families is imposed.

The
[exact parity/count packet](../../../lean/T_6_2/all_nonzero_contraction_packet/Packet.lean)
proves symbolically that selected-bit Boolean XOR is this actual F2 dot
product. A nonempty k-bit selection has exactly k-1 fresh prefix states,
with a complete extension for every primary assignment. Every support
count over13 positions supplies all positive subsets of size14-threshold.
The theorem applies to any exact primary assignment, including the one
constructed in packet7.

The actual emitter omits only six singleton masks per slot, whose count
clauses are already in packet3. Its171 remaining groups introduce5031
fresh variables,20124 XOR clauses, and158613 subset clauses:178737 clauses
in total. Native inverse data are proved in the field before use; no
numerical MILP feasibility, literature lower bound, or code enumeration
is a correctness premise.

## One simultaneous assignment to the entire actual CNF

Take the primary masks a,b,c supplied by the bilateral existence theorem.
Their exact target equations give a satisfying extension of every base
AND/parity gate. The same theorem supplies fresh old comparator and
coupled extensions and all earlier primary-only clauses. Apply the
all63 packet extension to exactly these a,b,c to supply all new prefix
states and positive-subset clauses.

The actual numerical ranges are disjoint:

* primary bits1,...,234;
* base coefficient auxiliaries235,...,5886;
* eleven comparator blocks5887,...,5985;
* twelve coupled flags5986,...,5997;
* selected-parity auxiliaries5998,...,11028.

Every group of auxiliary constraints shares only the intended primary
bits or its own already specified outputs. Therefore the separately
constructed extensions combine into one Boolean assignment satisfying
the base and all eight packets. All other packets add only primary
clauses, with no conflicting auxiliary allocation.

The reviewed actual generators match these closed predicates. Agent2
independently regenerated and byte-compared each retained packet using
the terminal manifest. The final static CNF is exactly11028 variables and
207651 clauses, comprising19764 base clauses plus
426+1008+7140+23+195+330+28+178737 packet clauses. Its DIMACS SHA-256 is

`7e4a01ea368fbbe65117afb512ee105d3046b3529cb2ce73966c7b53f754946e`.

The base-only SHA-256 is
`26b384997fb39f3b68971238fa7b98fc1e7f7bd28615f7b95204e214219d46d8`.
These are different objects. The independent replay must refute the
full eight-packet CNF with the first hash and final counts.

## Refutation implication and explicit upper bound

Assume the independent RAM checker accepts a complete refutation ending
in the empty clause from this exact full CNF. Then this CNF has no
satisfying assignment. If rank(A)<=13, zero padding and the complete
representation/normalization/extension argument above would give such
an assignment. This contradiction proves rank(A)>=14.

The independently checked
[fourteen-term witness](../rank_14_upper_bound/proof.md) has literal mask
triples

(1,22,37),(1,35,59),(1,52,27),(2,20,14),(3,21,46),
(4,15,36),(5,13,20),(6,9,12),(7,10,28),(12,7,8),
(14,6,40),(20,3,16),(26,2,48),(38,1,32).

Its [closed Lean theorem](../../../lean/T_6_2/rank_14_upper_bound/Witness.lean)
checks all216 actual quotient coefficient identities and proves the
formula on every input. The first and second factors differ and may
repeat, as ordinary rank permits. It establishes rank(A)<=14, independently
of the search. Combining the verified full-CNF lower bound with this
upper bound establishes ordinary tensor rank(A)=14.

The final conditional
[Bridge.lean](../../../lean/T_6_2/rank_14_certification/Bridge.lean)
keeps the mathematical refutation premise explicit. Its proposition
`NoThirteen` states that no three arbitrary Fin13-indexed six-bit factor
families satisfy the actual coefficient equations. Complete mask
representation transfers this to arbitrary field-vector formulas, and
`exact_ordinary_fourteen(hn : NoThirteen)` combines it with the closed
analytic lower13 and literal upper14 theorem. The bridge supplies no
axiom, admitted proof, or hidden Lean proof term for `hn`. The exact-CNF
refutation and complete existence/extension argument above supply that
mathematical premise outside Lean once independently verified.

The Lean mathematical bridges and actual emitted literal/variable
comparison, toolchain, operating system, and independent RAM proof
checker are explicit verification boundaries. This document does not
claim that Lean parses the Python emitter or checks the clausal stream.
No un-applied candidate constraint or incomplete sampled catalog is a
premise of the certification. Until the independent exact-CNF replay
passes, the final equality remains conditional.
