# A finite matrix contradiction for the two-tight orbit14 cases

This packet gives an exact finite analytic contradiction for cases4
and5 of the bare orbit14 query. It uses the fixed first-family
histogram, the actual three contraction matrices and the elementary
tight rank-six image argument. No opposite-family floor, near-seven
selector or generic radical-defect premise enters the contradiction.
It is pending independent replay and Lean verification; no new
global rank bound is claimed.

The input is the canonical all-rank-six extension
U=span(27,230,5). Its affine inputs outside R are5,30,227,248.
The first-family profile is(4,4,5), with thirteen retained factors
nonzero on R and no other factors contributing on U. The complete
histogram proof in
[regular_extension14_bare_query](../regular_extension14_bare_query/README.md)
forces two affine weights six and two seven. In case4 the tight
inputs are5 and248, with near input30; in case5 the tight inputs
are30 and227, with near input5.

## Six edge matrices

Label the tight inputs p,q and the near inputs r,s. Every retained
first factor is active at exactly two of these four inputs. It is
therefore an edge of their complete graph. The multiplicities are
two on pq,pr,ps,qr,qs, and three on rs. This follows either from
the explicit frozen histograms or from

`m_ij=(w(i)+w(j)-w(i+j))/2`.

The tight-pair sum is the R input of weight eight; each tight-near
sum is an R input of weight nine. Write N_ij for the matrix sum
of the terms on edge ij. The actual contractions satisfy

`M_p=N_pq+N_pr+N_ps`,
`M_q=N_pq+N_qr+N_qs`,
`M_r=N_pr+N_qr+N_rs`.

At either tight input its six B columns and six C columns are
independent, because their matrix product has actual rank six.
Every two-column edge summand consequently has rank two. The
residual matrices after subtracting N_pq each have rank four.
The remaining edge N_rs has only three terms, so its rank is at
most three. All additions and subtractions are XOR over F2.

## Complete shared-summand enumeration

Let K_p,K_q be the actual two-dimensional radicals. The shared
factors b1,b2,c1,c2 all lie in

`L=Ann(K_p+K_q)`.

The certified finite geometry gives dimension L=4 and sixteen
vectors in L. Choose, for every b in L, an input preimage G_p(b)
under M_p and a preimage G_q(b) under M_q. These choices exist
because L is contained in both actual images. Pairing a c in L
with a preimage is independent of that preimage choice: any
preimage difference is in the relevant radical and c annihilates
it.

For the two shared actual terms, the duality equations are

`dot(c_i,G_p(b_j))=dot(c_i,G_q(b_j))=delta_ij`.

To prove necessity, order these two columns first in a tight
factorization M_p=B_p C_p^T. A preimage of b_j satisfies
`B_p(C_p^T G_p(b_j))=b_j`. Since B_p is injective, its coefficient
vector is the j-th unit vector. Reading its first two coordinates
gives the claimed pairing. The other tight input gives the same
calculation.

The finite generator enumerates every ordered independent pair
b1,b2 in L and every c1,c2 in L satisfying these eight binary
equations. There are192 ordered frames in each case. Their matrices

`N=b1 c1^T+b2 c2^T`

give exactly32 distinct shared summands, each represented by six
ordered frames. Every matrix is directly checked to have rank
two and to leave residual rank four in both actual contractions.
This is a complete necessary list, not a random sample or an
optimization result.

## Complete rank-two residual splits

For one of the32 shared matrices N, set P=M_p+N and Q=M_q+N.
Choose exact rank factorizations

`P=U_P V_P^T`, `Q=U_Q V_Q^T`,

where both pairs have four independent columns. A genuine
two-plus-two decomposition of P gives a rank-two matrix X and
rank-two complement P+X. Both its column and row spaces are
contained in those of P, because the four residual B and C
columns in the tight factorization are independent. Thus

`X=U_P H V_P^T`

for a unique4 by4 matrix H. Its ranks satisfy
`rank(H)=rank(I+H)=2`. Conversely these two rank equalities
describe exactly all matrix splits of this kind. Equivalently H
is a rank-two projection; the finite list can simply be verified
by testing all65536 binary4 by4 matrices. Exactly560 pass the
two rank tests. The same statement applies to Q with a matrix J.

The fixed rank-factor bases and all560 projection matrices are
recorded in [data.json](data.json). Therefore every actual pair
N_pr,N_qr occurs among the560 by560 combinations associated with
its shared matrix N.

## Exact remaining-rank test

For each candidate form

`Z=M_r+U_P H V_P^T+U_Q J V_Q^T`.

It must equal N_rs and hence have rank at most three. The exact
finite checker tests all32*560*560=10,035,200 combinations in
each case. Every one has rank at least four. Both cases have the
following identical counts:

| Rank Z | Number |
|---:|---:|
|4|5,376|
|5|273,664|
|6|2,622,464|
|7|5,471,744|
|8|1,661,952|

No matrix has rank zero, one, two or three. This contradicts the
three available terms on rs, excluding both fixed histogram cases.
The exact minimum is four, so the audit also records a sharp
matrix example in each case. All rank tests use GF2 row operations;
there are no floating-point values or unverified numeric bounds.

The six-case actual-automorphism cover in
[regular_extension14_fixed_symmetry](../regular_extension14_fixed_symmetry/README.md)
transports these two representatives to the other four(4,4,5)
histograms. The(3,5,5) histograms are separate, already refuted by
the parent's bare-query RAM-LRAT replay. Combining both branches
still requires formal coverage and remains an orbit14 exclusion.
The other common-kernel extension orbits and global rank eighteen
remain separate questions.
