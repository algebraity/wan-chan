# Linear span and subset capacity filters for fixed trace factors

## Claim and scope

Let τ be the actual trace tensor of sl3(F2), with coefficient indexing
`64*i+8*j+k`. Suppose τ is represented as Σ_t a_t⊗b_t⊗c_t, with a supplied
first-factor family A. For every tight contraction x, meaning
`#{t : a_t·x=1}=rank τ(x,-,-)`, define

    R_t = span{ker τ(x,-,-) : x tight and a_t·x=1},
    L_t = R_t^⊥.

The [tight-radical orientation proof](../tight_radical_orientation/README.md)
establishes b_t,c_t∈L_t. The following two further conditions are necessary:

1. For every tight x and every subset I of its active slots,
   `dim(Σ_{t∈I} L_t) ≥ |I|`.
2. The complete trace tensor lies in
   `Σ_t a_t ⊗ (L_t⊗L_t)`.

These conditions concern a fixed supplied first-factor family. Passing either
condition does not construct a tensor decomposition. Failure can rule out the
family, subject to formal verification of the specialization. This is not a
global tensor-rank bound or an enumeration of all first-factor families.

A stronger affine version of the second condition is available for
two-dimensional L_t, using the independent-pair result in
[alternating tight pairs](../alternating_tight_pairs/README.md).

## Proof of subset capacity

Fix a tight x and let S be its active slots, of size d. The contraction is
`M_x=B_x C_x^T`, where B_x and C_x have d columns. Since rank M_x=d, both
matrices have column rank d. Their columns are therefore linearly independent.
For any I⊆S, the actual vectors {b_t:t∈I} remain independent, and every one is
in its allowed subspace L_t. Consequently their span, of dimension |I|, is
contained in Σ_{t∈I}L_t. Taking dimensions gives the first condition. The same
argument applies to the c_t. No converse is needed or asserted.

## Proof of tensor span membership

For each slot, choose a basis u_{t,1},…,u_{t,d_t} of L_t. Express its opposite
factors as b_t=Σ_p β_{t,p}u_{t,p} and c_t=Σ_q γ_{t,q}u_{t,q}. Multilinearity
gives

    a_t⊗b_t⊗c_t
      = Σ_{p,q} (β_{t,p}γ_{t,q}) a_t⊗u_{t,p}⊗u_{t,q}.

Summing over t places τ in the linear span of all these basis products. This
is exactly Σ_t a_t⊗(L_t⊗L_t). The linear relaxation allows arbitrary
coefficients for every pair p,q; a genuine factorization additionally requires
each coefficient matrix to have the outer-product form β_t γ_t^T.

An equivalent finite nonmembership certificate is a linear functional f on
the 512 coefficient coordinates such that f(τ)=1 while
`f(a_t⊗u_{t,p}⊗u_{t,q})=0` for every basis product. If a decomposition existed,
the displayed expansion and linearity would instead give f(τ)=0, a
contradiction. The checker records such a functional whenever span membership
fails and verifies all its pairings explicitly.

## Stronger affine condition in dimension two

The independent-pair theorem requires every L_t to have dimension at least
two. For a slot with two-dimensional allowed space and basis u,v, write
`b=αu+βv`, `c=γu+δv`. Their independence over F2 gives
`αδ+βγ=1`. Expanding their product therefore gives

    b⊗c ∈ u⊗v + span{u⊗u, v⊗v, u⊗v+v⊗u}.

Indeed, the two off-diagonal coefficients of b⊗c sum to one; subtracting
u⊗v makes their sum zero, so they are equal. The two diagonal coefficients
are unrestricted in this relaxation. Each of the six independent ordered
pairs in L_t has this property, and their affine hull is the displayed
three-dimensional affine space.

For every two-dimensional slot choose the indicated origin `a_t⊗u⊗v` and
the three indicated direction generators with first factor a_t. For every
higher-dimensional slot retain all generators of `a_t⊗(L_t⊗L_t)` and origin
zero. Let O be the sum of the origins and W the span of the direction
generators from all slots. A genuine decomposition necessarily satisfies
`τ+O∈W`. This can be stricter than the unrestricted linear condition above:
every two-dimensional slot contributes an affine space of dimension three
instead of a linear space of dimension four. Higher-dimensional slots remain
a relaxation, and passing still does not provide the required rank-one
coefficient matrices.

The checker records O and, on failure, a functional f with f(τ+O)=1 and
f(W)=0. It checks both properties explicitly. It skips this affine test if
some allowed domain already has dimension less than two.

## Independent finite checker

[verify.py](verify.py) imports the matrix-derived trace tensor and radical
computation from the independent tight-radical checker. It builds the allowed
subspaces by exhaustive testing of all 255 nonzero vectors, chooses an
independent basis in each, constructs all basis products in the full 512
coordinates, and performs binary Gaussian elimination. It does not import the
solver encoding or invoke a SAT solver.

Run the current supplied-family audit:

    python3 proofs/sl3_F_2/orientation_linear_span/verify.py

Run a future family file with `lex_ordered_trace_A` or `A` entries:

    python3 proofs/sl3_F_2/orientation_linear_span/verify.py INPUT.json --out OUTPUT.json

The default [certificate.json](certificate.json) pins the input bytes by
SHA-256 and records all 17 current families. The positive controls comprise
the original D19 witness and the five independently verified replacement
witnesses, in all three trace modes. Each control first checks all 512 tensor
coefficients, retains its actual opposite factors in their permitted spaces,
and passes both new necessary conditions.
It also passes the stronger affine test. The actual opposite pairs in every
tight active slot are checked to have rank two.

[repair_certificate.json](repair_certificate.json) records six further
18-factor families (seeds301–306) supplied by the four-removal/three-addition
search. Each satisfies all independently checked contraction floors, every
allowed domain has dimension at least two, and every Hall subset test passes.
Nevertheless, the homogeneous tensor spans have ranks202,202,202,202,202,190
and all fail to contain τ. Each failure has a directly checked separating
functional. The affine direction spans have ranks196,196,196,196,196,183 and
also fail. These examples show the full coefficient-span condition excludes
families surviving the preceding geometric filters. This is fixed-family
evidence, with no global rank consequence.

Reproduce that audit with:

    python3 proofs/sl3_F_2/orientation_linear_span/verify.py .work/analytic/four_three_families_checked.json --out proofs/sl3_F_2/orientation_linear_span/repair_certificate.json

[three_repair_certificate.json](three_repair_certificate.json) records
seeds501–503. Seeds501 and503 pass all preceding orientation relaxations;
their affine coefficient systems have ranks456 and399, with solution-space
dimensions376 and162. Seed502 fails span membership at rank364. The passing
reports certify a relaxation, not a decomposition.

## Rank-one tests in individual affine slot projections

After full affine membership succeeds, consider its coefficient equation
`Σ_i λ_i V_i=τ+O`, where the V_i are the tensor direction generators and
λ_i are the per-slot matrix cells. Gaussian elimination gives a particular
solution λ⁰ and a basis of its homogeneous kernel K. Every solution is
λ⁰+K. For slot t, let π_t select its own cell block. A genuine factorization
requires that the affine space `π_t(λ⁰)+π_t(K)` contain the cells of some
rank-one product b_t⊗c_t. At slots active in at least one tight direction,
the factors must additionally be independent. At inactive slots the zero
matrix is permitted; this is necessary for padded decompositions and does
not assume minimality.

An empty individual slot projection excludes the entire first-factor family.
Passing all projections does not enforce simultaneous compatible products,
so remains a necessary relaxation.

The corresponding finite certificate can avoid relying on a claimed complete
kernel enumeration. Each local affine equation `f_t(π_t λ)=r` is accompanied
by a full512-coordinate functional h satisfying

    h(V_i)=0                         for generators in other slots,
    h(V_i)=f_t(e_i)                   for generators in slot t,
    h(τ+O)=r.

Any coefficient solution therefore satisfies that local equation by applying
h to its full tensor equality. If no eligible rank-one local product obeys
all certified local equations, the family cannot extend to a decomposition.
The certificate checker verifies every displayed pairing explicitly. It
exhausts all independent nonzero ordered coefficient pairs when independence
is required, and otherwise includes the zero matrix plus all nonzero pairs.
Each factor has at most256 possible coefficient vectors; thus each individual
finite test is small. Two-dimensional domains use the three-cell affine
coordinates already described, while larger domains use all matrix cells.

[project_slots.py](project_slots.py) implements this filter without a solver:

    python3 proofs/sl3_F_2/orientation_linear_span/project_slots.py INPUT.json --out OUTPUT.json

Its controls reconstruct all actual19 trace tensors and retain each actual
opposite rank-one product in every projected affine space in all three modes.
No projection failure is admitted as a solver constraint or a global bound
without the corresponding formal specialization.

### A three-equation obstruction for seed503

[slot_projection_certificate.json](slot_projection_certificate.json) checks
seeds501–503. Seed501 passes each individual rank-one projection. Seed503
fails in slots0,9,10,12,13. Seed502 was already excluded by affine span
inconsistency. All18 actual19 positive control modes pass the projection test.

The smaller [seed503_small_projection.json](seed503_small_projection.json)
uses only three supported equations at slot10. Its permitted space has
basis `[4,16,43,64,138]`, and every slot of this family has domain dimension
greater than two, so the global affine origin is zero. No independent-pair
premise is needed for this obstruction. Write the opposite coefficient
vectors at slot10 as b=(b0,…,b4) and c=(c0,…,c4), and put

    u=b0+b3,           v=b2+b3+b4,
    r=c0+c3,           s=c1+c2,           z=c2+c3+c4.

The three checked full-tensor functionals respectively force

    u*r+v*s=0,         u*z+v*s=1,         v*(r+s)=1.

The third equation over F2 gives v=1 and r+s=1. Substitution into the first
gives `u*r+s=0`. Since s=1+r, this is `(u+1)*r=1`, so r=1 and u=0. Then
s=0, making the second equation `0=1`, a contradiction. This excludes every
rank-one product, including zero factors and dependent pairs. The argument
uses only binary arithmetic, the actual coefficient equality, and the
already proved tight-radical factor domains. It does not require the new
independent tight-pair lemma or the global rank≥17 theorem.

Run the self-contained canonical replay without scratch input files:

    python3 proofs/sl3_F_2/orientation_linear_span/verify_seed503_small.py

It recomputes the permitted spaces from A and the actual τ, checks the three
functionals on every basis product in every slot and on τ, and checks both
the displayed reduction and incompatibility on all1024 coefficient pairs.
The requested finite formalization can use those three pairing tables and
the elementary five-scalar binary contradiction; it need not prove Gaussian
elimination completeness.

## Constructive reconstruction from small coefficient systems

The same affine coefficient system can construct a decomposition when its
solution-space dimension is small. Enumerate all assignments to a basis of
the homogeneous kernel and recover the matrix-cell block in each slot. In
a two-dimensional domain its three cells α,δ,γ represent

    [ α       1+γ ]
    [ γ         δ ].

Its determinant over F2 is `αδ+γ(1+γ)=αδ`, so rank one is equivalent to
`αδ=0`; the matrix is automatically nonzero. In larger domains, test whether
each row is either zero or the first nonzero row. This is exactly rank≤1
over F2. A zero matrix can be factored with both factors zero. Otherwise,
take the first nonzero row as the second factor and set the first-factor
coefficient to one precisely on the rows equal to that row. Their outer
product is the matrix. Expanding these coefficient factors in L_t gives the
opposite factors of a candidate τ decomposition. Finally check all512 actual
tensor coefficients directly before reporting an upper witness.

The scratch prototype `.work/literature_20261013/reconstruct_cells.py`
enumerated seven known19 fixed-family/mode systems with12 free affine cells.
Each enumeration covered4096 assignments and found two distinct rank-one
solutions, both with19 nonzero terms. Every reconstructed solution passed
the full coefficient check. No18-term witness was found. Systems with more
than20 free cells were skipped. These finite experiments provide a concrete
upper-search method for future small affine systems; their failure in
specific known families is not a global lower bound.

## Requested Lean specialization

The generic radical premise comes from `Decomp.tight_slice` in
`lean/Sl3Rank/SliceRadical.lean`. A matching formal module should prove the
elementary consequences above, including the affine dimension-two expansion
after formalizing the independent-pair result, then check the finite allowed-space bases
and any reported subset or separating-functional certificates against the
actual τ coefficients. The target directory is
`lean/sl3_F_2/orientation_linear_span/`, with a semantic Markdown audit. These
new consequences are sampler guidance and research evidence until that
formal audit has passed; they are not newly admitted CDCL constraints.
