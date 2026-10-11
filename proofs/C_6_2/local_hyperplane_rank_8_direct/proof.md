# Direct rank-eight lower bound for the local three-dimensional hyperplane

**Status:** Approved in Lean as the closed theorem
[`HyperplaneCertificate.no_h_seven`](../../../lean/C_6_2/local_hyperplane_rank_8_direct/LowerBound.lean)
and its arbitrary-length corollary
[`Rank12.hyperplane_at_least_eight`](../../../lean/C_6_2/rank_12_lower_bound/Final.lean). The complete
[semantic explanation](../../../lean/C_6_2/local_hyperplane_rank_8_direct/semantics.md)
and [source/object verification record](../../../lean/C_6_2/rank_12_lower_bound/verification.json)
document the kernel checks and standard-axiom audit. The standalone Python
verifier passes, and Agent 2 independently audited all 904 cases by direct
column-space membership and enumeration of possible M. The Python checks
and manual reviews corroborate the kernel proof; they are not its premises.

Let E=F2[theta]/(theta²+theta+1), B=E[epsilon]/epsilon², and
H=span_F2{1,theta,theta epsilon}. The restricted ordinary multiplication tensor
H×B→B over F2 has rank at least eight. This proof handles every possible
first-form pattern directly, without a separate radical-plane lower bound.

## Coordinates and seven forced weight patterns

The ordered input basis of H is (1,theta,theta epsilon), encoded by three-bit
masks. The ordered right-input and output basis of B is
(1,theta,epsilon,theta epsilon), encoded by four-bit masks. The three native
multiplication slice matrices A0,A1,A2 have column masks

[1,2,4,8], [2,3,8,12], [8,12,0,0], respectively.

The nonzero parameter z=4 is theta epsilon and has contraction rank two.
Parameters 1,2,3,5,6,7 are units and have contraction rank four.
Thus the contraction-rank profile is rho=[0,4,4,4,2,4,4,4].

Suppose there were a formula of length at most seven, padded to seven terms.
Let w(a) count the active first forms at input a. Matrix rank gives
w(a)≥rho(a). If t first forms are nonzero on H, then sum over the seven
nonzero inputs of w(a) is 4t, because each nonzero binary form takes value
one on four inputs. Since sum rho=26, one has 26≤4t≤28, forcing t=7
and sum w=28. The extras w−rho are nonnegative and sum to two.

The parity of w is a linear form, namely the sum of the seven first forms.
Every rho(a) is even. If this parity form were nonzero, it would force odd,
hence positive, extras on four nonzero inputs, exceeding their total two.
Thus every extra is even and there is a unique nonzero parameter j with

w(a)=rho(a)+2·indicator(a=j).

For each nonzero form h, let n_h be its multiplicity. Sum w over the four
inputs satisfying h(a)=1. A code column equal to h contributes four; any
other nonzero column contributes two, since two distinct binary nonzero
forms are independent. Consequently the sum is 14+2n_h. From the displayed
weight profile it is also

16−2·indicator(h(z)=1)+2·indicator(h(j)=1).

Therefore

n_h=1−indicator(h(z)=1)+indicator(h(j)=1).

This gives exactly seven possible multisets. Reorder whole summands by their
first-form masks; this permits repetitions and uses only commutativity of the
sum. The canonical lists and output-normalization choices are:

| Extra input j | First-form masks, in order | Unit used to normalize outputs | Remaining normalized-output cases |
|---:|---|---:|---:|
| 1 | [1,1,2,3,3,5,7] | 2 | 144 |
| 2 | [1,2,2,3,3,6,7] | 1 | 144 |
| 3 | [1,1,2,2,3,5,6] | 1 | 144 |
| 4 | [1,2,3,4,5,6,7] | 1 | 40 |
| 5 | [1,1,2,3,3,4,6] | 1 | 144 |
| 6 | [1,2,2,3,3,4,5] | 1 | 144 |
| 7 | [1,1,2,2,3,4,7] | 1 | 144 |

The indicator values are ordinary integers used to count forms. All tensor
coefficients and matrix equations below are in F2.

## Necessary output-basis conditions

For a canonical list f_0,...,f_6 and input a, let D_a be the diagonal 7×7
matrix of values parity(a AND f_s). Let W be the 4×7 matrix of output
columns and G the 4×7 matrix of second-form coefficient columns. Then

A_i = W D_(2^i) Gᵀ, i=0,1,2.

At every unit input a with w(a)=4, precisely four terms contribute to an
invertible multiplication matrix. Hence those four output columns form a
basis of B. When the exceptional input j is itself a unit, its weight is
six, and no four-column basis condition is imposed on that six-term support.

Choose the normalization unit in the table; it has weight four. Form the
invertible matrix S from its four active output columns in increasing
summand order. Put M=S^(-1) and V=M W. The four chosen columns of V are
then exactly e0,e1,e2,e3, in that order. Three columns remain, and each is
an arbitrary four-bit vector. The native equations retain the unknown M:

M A_i = V D_(2^i) Gᵀ.

This is an output change of basis inside the calculation, not an assertion
that the native target tensor is invariant under M.

For each first-form pattern, `pattern_j.json` explicitly records the first
forms, normalization unit, four identity-column positions, three free-column
positions, and every unit support on which a four-column basis is necessary.
Enumerating all 16³=4096 free-column triples and imposing just these necessary
basis conditions leaves the cases counted in the table. No additional
assumption is made on second forms or outputs. Across the seven patterns
there are 904 cases, covered explicitly by the seven files.

## A linear contradiction in every normalized case

For a fixed case, stack V D_1,V D_2,V D_4 into the 12×7 matrix K. The native
slice equations imply

[M A0; M A1; M A2] = K Gᵀ.

Each case records five explicit twelve-bit row vectors ell satisfying
ellᵀK=0. Write ell_ir for the bit indexed by 4i+r. Each relation produces
four linear equations in M, one for each column c=0,1,2,3:

sum_(i,r,s) ell_ir M_rs (A_i)_sc = 0.

The coefficient of M_rs is sum_i ell_ir(A_i)_sc. There are twenty equations,
ordered first by the five relations and then by column c. Their sixteen-bit
coefficient masks use bit 4r+s for M_rs. The verifier reconstructs the masks
from the exact multiplication slices rather than trusting a stored solver
answer.

Each case also records eight twenty-bit masks selecting explicit linear
combinations of these equations. Their XORs are, in order, the eight
single-entry equations M_r2=0 and M_r3=0, for r=0,1,2,3.
Thus M kills both nonzero radical basis vectors epsilon and theta epsilon.
It cannot be invertible, contradicting M=S^(-1).

The finite check verifies ellᵀK=0 and every equation-combination identity.
It need not assert that the five relations are a complete nullspace, that the
matrix equations are sufficient for a formula, or that a nullspace solver
enumerated all possible M. Necessary equations and explicit combinations
already give the contradiction in all exhaustively covered cases.

Every hypothetical length-seven formula has one of the seven first-form
patterns and one of its normalized output cases. Each is impossible.
Therefore rank_F2(H×B→B)≥8. QED.

## Verification and semantic boundary

Run `python3 proofs/C_6_2/local_hyperplane_rank_8_direct/verify.py`. It reconstructs
the multiplication slices and contraction ranks, checks each form-pattern
weight profile and all recorded normalization positions, tests all 4096 free
output triples per pattern, checks exhaustive coverage by the 904 cases, and
verifies all left relations and eight equation combinations in each case.
The original independent calculation additionally enumerated the possible M
in their linear solution spaces and found only singular matrices; that
corroboration is not needed to validate these explicit certificates.

This is an ordinary 3×4×4 bilinear tensor over F2. The two input forms of each
summand remain independent. The radical and four-dimensional coordinates are
those of the actual local algebra, not multiplication over F4 as a base field.
No abstract pencil-rank theorem or outside publication is a correctness
premise. The full local and cyclic conclusions require their separate unit
transport and CRT reductions, together with Lean verification of all links.
