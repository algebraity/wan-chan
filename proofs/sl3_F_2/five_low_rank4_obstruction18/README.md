# Each classified odd code needs at least six rank-four low inputs

For either explicit classified odd binary code19 or code20, a selected factor
family in an actual ordinary eighteen-term sl3(F2) decomposition must have at
least SIX rank-four inputs among its weight-six words. Under the additional
no-flag-weight-six premise these are semisimple inputs. No minimum-six premise
is imposed on the opposite families, and no global minimum-six or rank-nineteen
claim is made. Other configurations with six or more low exceptions remain open.

This extends the earlier complete quad reduction. Every five-exception case
is covered explicitly and excluded by static scalar identities. In six cases
a broad domain-matrix relaxation already forces a contraction below rank four;
the other262 cases use the same polar/diagonal exact-product argument as the
previous two-, three- and four-exception proofs.

## Complete five-exception normalization

Use the two explicit canonical selected families from the pinned
triangle_free_min6_equivalence18 data. Their weight-six sets Y have sizes19
and20 and their parity covectors p are62 and120. Pull back all three tensor
inputs by an invertible selected-code identification and permute all terms
jointly. The tensor S stays symmetric and alternating and every nonzero
contraction has rank at least four.

Suppose at most five inputs in Y have contraction rank four. Enlarge them
to a five-subset E. All other Y inputs then have rank six, since actual nonzero
contraction ranks are four or six. The explicit five_cover.json supplies an
invertible input map H and a whole-term permutation for EVERY11,628 code19
five-subset and EVERY15,504 code20 five-subset. H takes that subset to one of
200 code19 or68 code20 representatives and carries the codeword accordingly.
Checking the codeword identity on eight basis inputs proves it on all inputs
by linearity. Applying H simultaneously in all three tensor modes preserves
all the tensor and matrix-rank hypotheses. This is a complete finite cover,
not a physical GL8 enumeration or a term-lex assumption.

## Opposite domains from retained tight slices

For each representative let

    H_t=span{y in Y minus E:q_t(y)=1}, D_t=Ann(H_t), W=ker(p).

Retained contractions have rank six and exactly six active terms. Their
active opposite factors annihilate each contracted input, so b_t,c_t belong
D_t. Every D_t contains p because every weight-six codeword has even weight.
These active spans, annihilator lists and bases are recorded and directly
checked. No rank-six premise is retained for an exceptional input.

In every polar-injective case, each slot is active at some retained input.
Its full opposite factors are therefore nonzero and independent: the two
six-column matrices at that tight slice both have full column rank, and an
identical pair would contradict the alternating diagonal after isolating
one B column. The six noninjective cases below do not require this premise;
they are treated by a larger matrix relaxation instead.

##262 cases: polar injectivity and all diagonal patterns

Polarize S(x,w,w)=0 with x in the FULL eight-dimensional first-input space
and w in W. It gives sum_t q_t tensor Omega_t=0. Expand each opposite wedge
Omega_t in the wedge basis of D_t/span(p). The392 equations have an injective
coefficient map in199 code19 and63 code20 representatives. Explicit XOR row
certificates isolate each coefficient and force every Omega_t=0. Because the
full pair is independent, its plane intersects Ann(W)=span(p) and contains p.

The diagonal product b_t(w)c_t(w) on W is consequently a linear quotient
form v_t in D_t/span(p). Its coefficients obey sum_t q_t tensor v_t=0.
The56 source equations, exact RREF row certificates and a kernel/free-coordinate
bijection cover every coefficient pattern. Across the262 representatives there
are5,634 nonzero patterns. The zero pattern is already impossible: each slot
then has p in one opposite factor, so every first-mode slice has rank at most
two.

For a nonzero product form with chosen representative v_t, its exact two
opposite factors are v_t+epsilon_t p and v_t+(epsilon_t+1)p. Its contribution
has fixed base q_t tensor v_t tensor(v_t+p), plus a switch generator
q_t tensor(p tensor v_t+v_t tensor p). At a zero-product slot permit the
entire linear space q_t tensor(p tensor D_t+D_t tensor p), generated in both
orientations by the quotient basis and by q_t tensor p tensor p. This is a
relaxation containing every actual zero-product contribution, including
vectors that are not rank-one; it adds no extra necessary restriction.

Every actual tensor with that diagonal pattern belongs to the resulting
affine space S0+sum_j theta_j G_j. Symmetry under the two generating swaps
and repeated-input-zero entries give1088 necessary scalar linear equations.
For4,674 patterns an explicit XOR combination of those equations is0=1.
For the remaining960 patterns,40 explicit XOR combinations force

    S(31,e_i,w_j)=0, i=0,...,7, j=0,...,4,

at five displayed independent vectors w_j. Thus the nonzero31 contraction
has rank at most three, contradicting the actual floor four. An even stronger
common row span of dimension at most two was found during certificate
construction, but the final proof only needs the five certified radical
vectors. No uniqueness or completeness of an external Gaussian solver is used.

## Six cases: broad domain-matrix relaxations

The remaining representative sets are

| Code | Exceptional inputs | Certified contraction |
|---|---|---:|
|19|{6,11,12,18,21}|227|
|20|{1,3,4,29,225}|254|
|20|{1,4,6,24,26}|255|
|20|{1,4,6,72,168}|255|
|20|{1,44,50,206,208}|255|
|20|{4,6,24,26,44}|227|

Here the polar map has a kernel, so it would be unjustified to force all pair
planes to contain p. Instead allow the full homogeneous tensor space

    sum_t q_t tensor(D_t tensor D_t).

Expand it using every ordered pair of a displayed basis of D_t. Every actual
ordinary factor contribution lies in this larger space, including free or
zero pairs. Symmetry and alternation again give1088 necessary homogeneous
linear equations. For each of the six cases the data has five independent
radical vectors and40 explicit XOR certificates showing that the corresponding
nonzero contraction in the table vanishes on them. Its rank is at most three,
contradicting four. No decomposition or product normalization is assumed for
the relaxed slot matrices.

The code20 distinguished-plus-one case is also covered by the short separate
domain-only proof in code20_special_quad_intrinsic18. It is retained here to
make the complete five-exception cover self-contained at the finite certificate
level. Existing frozen earlier results are unchanged.

## Replayable certificates and remaining scope

The exact source equations of each affine pattern are reconstructed from the
canonical q factors, its displayed diagonal mask, quotient bases and the
explicit generator formulas above. To keep the finite artifact compact,
data.json stores the source row labels and all XOR row indices, rather than
repeating thousands of nearly identical1088-row arrays. Every certificate
is checked against the reconstructed scalar equations. The homogeneous six
cases have explicit ordered domain-matrix generator descriptions and the same
entry-certificate interpretation. Direct checks also prove that each five-
vector radical basis is independent. No solver is called.

The result is conditional on a selected family being equivalent to one of
the two explicit code classes. Applying it to all triangle-free minimum-six
families additionally requires the separate residual/lift/equivalence
classification. Under no-flag/minimum-six reduction and the even-branch
exclusion, each selected family now requires at least six semisimple low inputs.
It does not exclude those cases or the generic flag/semisimple weight4/5/6
branches. Formal composition and production admission remain owned by Agents3
and1. The certified ordinary rank interval remains18–19.
