# Tight-slot domains exclude the nineteen-weight-six classified code

Consider an ordinary eighteen-term decomposition of the actual alternating
trace tensor of sl3(F2). Select a factor family whose weight is at least seven
at every physical rank-four direction. The complete triangle-free minimum-six
classification gives two possible binary factor codes. This package EXCLUDES
the class with nineteen weight-six words, represented by

    generator rows: [63,971,3289,5468,9614,49365,82246,147864],
    factor columns: [39,83,121,159,173,1,110,182,218,2,28,4,8,16,224,32,64,128].

The class with twenty weight-six words remains open. Consequently this result
alone does not establish rank nineteen. No whole-term lex order, catalogue
completeness, distinctness of opposite factors or original minimality premise
is used. The required finite code-classification and actual tensor facts still
need Agent3's formal composition before any parent admission.

The obstruction is intrinsic to the selected code. It does not enumerate
physical GL8 placements. Its exact finite arithmetic is packaged in `data.json`
and `verify.py`, including linear-combination certificates for two seventeen-row
systems and an explicit rank-two contraction witness.

## Pull back to the canonical code coordinates

Let M map physical input to canonical code input for the selected family.
It is invertible by conciseness, or by the definition of code equivalence.
Pull back ALL THREE tensor inputs by N=M^-1 and simultaneously permute terms
as in the complete selected-code classification. The resulting tensor S is
alternating and symmetric in all three inputs, and has decomposition

    S = sum_(t=0)^17 q_t tensor b_t tensor c_t,

where q_t are the displayed canonical columns and b_t,c_t are unknown binary
linear forms in the same code-input coordinates. Every nonzero contraction
of S still has matrix rank at least four, by invertibility of N and the actual
matrix rank floor. A code input y of selected weight six has physical image
Ny of rank six: its actual rank cannot be four in the selected high-rank-four
branch, and the only actual nonzero ranks are four and six.

## Every slot has a fixed two-dimensional opposite domain

Let Y be the nineteen code inputs of weight six. For each slot t define

    Y_t = { y in Y : q_t(y)=1 },
    H_t = span(Y_t),
    D_t = Ann(H_t).

The finite table gives dim H_t=6 for EVERY slot. Define the nonzero parity
covector

    p = sum_t q_t = 62.

All weight-six inputs have p(y)=0, so p lies in every D_t. Each D_t therefore
has the form span{p,v_t}, where the explicit second generator v_t is in the
finite table.

For each y in Y, its contraction has rank six and exactly six active terms.
The tight matrix slice lemma makes every active b_t,c_t annihilate the
contraction radical. Alternation gives y itself in that radical, so they
annihilate every element of Y_t and therefore H_t. Thus b_t,c_t belong D_t.

Each pair b_t,c_t is independent. Indeed every slot is active at some y in Y;
there the six B columns and six C columns are individually independent,
since their product has rank six. Both slot factors are nonzero. If b_t=c_t,
choose z with B^T z equal to the t-th coordinate vector; this is possible
because B has column rank six. Then

    z^T (B C^T) z = c_t(z) = b_t(z) = 1,

contradicting the alternating contraction's zero diagonal. Over F2 two
nonzero vectors are dependent exactly when equal. Hence each pair is an
ordered basis of its two-dimensional domain D_t.

## Diagonal zero leaves only two domain patterns

Let W=ker p and choose the explicit seven-vector basis in `data.json`. For
an independent pair in D_t define delta_t=1 if neither factor is p, and
zero otherwise. The three nonzero domain forms are p,v_t,p+v_t. On W a
pair with delta_t=0 has one zero restriction; a pair with delta_t=1 has
both restrictions equal v_t|W. Therefore

    b_t(z)c_t(z) = delta_t v_t(z) for every z in W.

Alternation S(x,z,z)=0, for every x in the eight-dimensional input space
and z in W, consequently gives the linear relation

    sum_t delta_t q_t tensor (v_t restricted to W) = 0.

The eighteen displayed 8-by-7 matrix columns have rank seventeen and their
only nonzero dependence is the sum of ALL eighteen columns. The checker
supplies seventeen certified row combinations giving

    delta_i + delta_0 = 0, i=1,...,17.

Each row combination is checked against the explicit matrix entries; it is
not an unverified Gaussian solver result. Thus either all delta_t=0 or all
are one.

If all are zero, every tensor term has p in its second or third factor.
For any selected input x, collect those two kinds of terms to obtain

    S(x,-,-) = p tensor u_x + v_x tensor p.

Its matrix rank is at most two, contradicting the actual nonzero contraction
rank floor four. Hence all delta_t=1.

## Eighteen switches produce one possible alternating tensor

For delta_t=1 the opposite ordered basis must be

    b_t = v_t + epsilon_t p,
    c_t = v_t + (epsilon_t+1)p,

with epsilon_t in F2. Since epsilon_t(epsilon_t+1)=0, their tensor product is

    b_t tensor c_t
      = v_t tensor (v_t+p)
        + epsilon_t (p tensor v_t + v_t tensor p).

Thus all remaining candidates form the affine eighteen-parameter tensor
family

    S(epsilon) = S0 + sum_t epsilon_t G_t,
    S0 = sum_t q_t tensor v_t tensor (v_t+p),
    G_t = q_t tensor (p tensor v_t + v_t tensor p).

Full symmetry and zero repeated-input entries are necessary linear equations
in the eighteen epsilon bits. The exact system includes the two generating
transpositions S_ijk=S_jik and S_ijk=S_ikj and all S_iik=0. Seventeen certified
linear combinations of these necessary equations leave exactly the two
assignments, encoded with bit t corresponding to epsilon_t,

    epsilon = 49365 or 212778 = 49365 XOR (2^18-1).

The row certificates explicitly give epsilon_i+epsilon_0 for i=1,...,17.
Both assignments satisfy the full alternating/symmetry equations and produce
THE SAME tensor, checked on all512 coefficients. Thus no omitted symmetry
solution is needed in the argument.

The resulting tensor has a rank-two contraction at the nonzero code input31.
`data.json` records all eight row vectors of that contraction and an explicit
two-vector row-span basis; each displayed row belongs their span. The checker
also verifies rank exactly two, though the upper bound two suffices.

Since N is invertible, this contraction corresponds to the nonzero physical
input N31, whose actual matrix rank is at least four. Congruence by N preserves
matrix rank. This contradiction excludes the selected code class with nineteen
weight-six words for EVERY physical orientation.

## Scope and exact finite verification

The generic inference is: an alternating binary tensor with all nonzero matrix
contractions of rank at least four cannot have this eighteen-column selected
code when every selected weight-six contraction has rank six. The actual
selected high-rank-four branch supplies precisely those hypotheses.

The verifier reconstructs all eighteen tight-support domains, checks their
parity generator, all matrix/tensor row-combination certificates, both switch
assignments and the rank-two witness. It writes a compact static finite input
with source hashes. No CDCL, physical-orientation completeness search, or
catalogue assumption is used in this obstruction. Agent4's independent audit
and Agent3's formalization are the next gates; the certified global interval
remains18–19.
