# Independent exact audit of the thirty fixed-P flag queries

The fixed-P encoder has no discrepancy with the generic completion encoder
on the thirty frozen flag frames. The independent solver-free audit completed
on 2026-10-13 at 21:38:21 UTC. For each frame it checks the residual circuit
as an exact Boolean polynomial, substitutes the frame into all 116 added
generic-query equations, derives every one of the 512 decoded tensor
coefficient equations, and evaluates every clause of a synthetic control.
It starts no SAT solver and produces no proof stream or new rank claim.

This establishes an independently reviewed encoder equivalence under the
normalization hypotheses below. It does not formally establish that every
flag weight-five decomposition normalizes to one of the thirty queries.
That implication and the composition of verified branch refutations still
require the corresponding Lean theorem. No semisimple branch is covered.

## Reproduction and exact inputs

Run from the repository root:

```sh
python code/sl3_F_2/audit_centralizer13_fixed_p.py \
  --out .work/centralizer13_fixed_p_independent_audit.json
```

The retained independent output is
[`independent_audit.json`](independent_audit.json). The audit implementation
is [`audit_centralizer13_fixed_p.py`](../../../code/sl3_F_2/audit_centralizer13_fixed_p.py).
It reads the original encoder sources without changing them.

| Input | SHA-256 |
| --- | --- |
| `code/sl3_F_2/centralizer13_fixed_p.py` | `9ce1b5dde4e1a2ba95440251582eeb4049b3dda7dc7dddbe789c1a7d1dfd17f4` |
| `code/sl3_F_2/centralizer13_completion.py` | `1cbc0b14498b7817eaf08747d97acc201916f90cd76c419393b72e0cf237e1f9` |
| `code/sl3_F_2/centralizer13_compatible.py` | `c73f638a86be280de681dd2ed9e32809d661973c0e5d1e8757683b4bb986d33b` |
| `code/sat/check_centralizer.py` | `c87be223795d3141136a27b055bd24dc63af1922ea2851770a4c92d86124c49d` |
| `proofs/sl3_F_2/flag_near5_frames18/frames.json` | `f53762aeb0caab815d206d248341c0207d9869a6cd9eb845387e0348c1bc06d1` |

The audit output additionally hashes its own source. All thirty actual-target
queries have 34,597 variables and 102,808 clauses. A control fixes all 300
semantic factor/extension bits and therefore has 103,108 clauses.

## Coordinates and the precise normalized family

All arithmetic is over F2. Stored factors are covectors for the actual trace
tensor `TAU`. The selected flag point is `x = E12`, coordinate 0. The
centralizer is

`W = span(1,2,32,64)`,

and its annihilator is supported on

`FREE = [2,3,4,7]`.

The opposite-factor covector basis used by the centralizer tensor is

`L = [128,16,8,4,32,192,2]`.

Its seven elements are linearly independent, span `ann(x)`, and have
coordinate 0 equal to zero. The row-space construction in
`subspace3_rank_lib.restricted` gives the tensor `Q` with

`TAU[w_q,j,k] = Σ_(p,r) Q[q,p,r] L_p[j] L_r[k]`

for the four standard coordinate directions `w_q` spanning W. Thus a
13-term decomposition of Q lifts to the required restriction of TAU on
W. The encoder leaves all 234 factor bits of that decomposition variable.
The thirteen live terms receive four independent first-factor extensions
`alpha[i,t]`, giving another 52 bits. Neither a preselected C13 algorithm
nor a restriction on its first-family flag weight is imposed.

For a fixed retained frame the five first factors are `P_s`. They lie in
`ann(W)`, have rank four, and satisfy `Σ_s P_s = 0`. Their unique linear
relation is consequently the all-ones relation. The stored particular
opposite factors `C0_s` all have coordinate 0 equal to one and satisfy

`Σ_s P_s[i] C0_s[j] = M[i,j]`, where `M[i,j] = TAU[0,i,j]`.

The added opposite factors in this encoder are exactly

`C_s = C0_s + gamma`,

`B_s = C0_s + gamma + delta`,

where `gamma[0] = delta[0] = 0`. Each has seven free coordinates. Since
the kernel of P is the all-ones line, every other solution of the fixed
matrix contraction equation differs from C0 by such a common covector.
This is the entire solution family under the fixed frame and the common
x-support normalization, with no loss from replacing five separate
opposite-factor columns by gamma and delta.

The semantic bit count is `234 + 52 + 7 + 7 = 300`. Counter, choice and
Tseitin variables are auxiliary.

## Expansion of the five added terms

For any coordinates i,j,k, put

`K0[i,j,k] = Σ_s P_s[i] C0_s[j] C0_s[k]`.

The five-term contribution is

`H[i,j,k] = Σ_s P_s[i] (C0_s[j]+gamma[j]+delta[j]) (C0_s[k]+gamma[k])`.

Expand the product before using the contraction equations. The constant
piece is K0; the two linear gamma pieces are
`gamma[j] M[i,k]` and `gamma[k] M[i,j]`; the linear delta piece is
`delta[j] M[i,k]`. Both remaining quadratic pieces are multiples of
`Σ_s P_s[i]` and vanish. Hence

`H[i,j,k] = K0[i,j,k] + gamma[j] M[i,k]
              + gamma[k] M[i,j] + delta[j] M[i,k]`.

For each i in FREE and `1 <= j < k <= 7`, the total tensor coefficient
therefore equals TAU if and only if

`Σ_t alpha[i,t] B_t[j] C_t[k]
  + gamma[j] M[i,k] + gamma[k] M[i,j] + delta[j] M[i,k]
  = TAU[i,j,k] + K0[i,j,k]`.

There are `4 * binomial(7,2) = 84` equations. The source loops use exactly
this order. In particular, the asymmetric delta term belongs to j, while
the gamma shift contributes both j and k. The encoder correctly adds
gamma[j] and delta[j] together when M[i,k] is one, and adds gamma[k]
when M[i,j] is one. The constant is moved to the right-hand side by XOR.

## Why these equations supply all 512 tensor coefficients

The base query supplies the 196 coefficients of Q and 112 compatibility
equations. After lift, partition the 512 full coefficients as follows.

| Full coefficients | Count | Equation supplying them |
| --- | ---: | --- |
| i in W's four coordinate positions | 256 | Lift of Q coefficients |
| i in FREE; j=0 or k=0 | 60 | Fixed x-contraction identities |
| i in FREE; j=k>0 | 28 | Diagonal compatibility |
| i in FREE; `0<j<k` | 84 | Added residual equation |
| i in FREE; `0<k<j` | 84 | Upper residual plus off-diagonal compatibility |

For the W rows, the added first factors vanish and the live first
extensions do not alter these rows. The asserted Q coefficients yield
every lifted coefficient directly, including coefficients containing x.

For a FREE row with j=0 or k=0, all live opposite covectors vanish at x,
while both added opposite families equal one at x. Thus `(j,k)=(0,0)`
has contribution `Σ P_s[i]=0`; `(0,k)` has contribution M[i,k]; and
`(j,0)` has contribution M[i,j]. These equal the corresponding actual
TAU entries by trace-tensor symmetry and alternation.

For a diagonal cell j=k>0, Boolean idempotence gives

`Σ_s P_s[i] C_s[j]^2 = Σ_s P_s[i] C_s[j] = M[i,j]`.

The added contribution is therefore `M[i,j] + delta[j] M[i,j]`.
The base diagonal equation is

`Σ_t alpha[i,t] B_t[j] C_t[j] + delta[j] M[i,j] = M[i,j]`,

so the total diagonal coefficient is zero, as required by TAU.

For distinct j,k>0 the difference, which is a sum over F2, between the
two total coefficient expressions is

`Σ_t alpha[i,t](B_t[j]C_t[k] + B_t[k]C_t[j])
  + delta[j]M[i,k] + delta[k]M[i,j]`.

K0 and both gamma contributions are symmetric and cancel. The displayed
expression is exactly the base off-diagonal compatibility equation with
right-hand side zero. Therefore each lower cell follows from its upper
cell and the symmetry of TAU. This accounts for all 512 cells.

Conversely, if the eighteen normalized terms give TAU, their restriction
gives Q. Their zero diagonal and symmetry give the 112 compatibility
equations by the same calculations, and their upper cells give the 84
residual equations. This proves equivalence of the algebraic equations,
rather than only one direction of necessity.

## Exact comparison with the generic query

The generic query leaves twenty P bits and thirty-five C bits free. It
adds four P-sum equations, twenty-eight x-contraction equations and the
same eighty-four upper residual equations, for 116 added equations.
Its residual expression is

`Σ_t alpha[i,t] B_t[j]C_t[k]
 + Σ_s P_s[i] C_s[j]C_s[k] + delta[j] M[i,k] = TAU[i,j,k]`.

The independent audit compiles this source separately, then substitutes
the retained P constants and `C_s[j] = C0_s[j] + gamma[j]`. All thirty-two
sum/contraction equations reduce identically to zero. Every one of the
remaining eighty-four equations becomes exactly the corresponding
fixed-P equation as a Boolean polynomial. It checks this for every
frame: 3,480 generic-equation substitution comparisons in total.

This comparison does not infer correctness merely from a shared SAT
answer. It expands the actual generated gate DAGs using a separately
implemented polynomial ring and compares their normal forms.

## CNF and controls

The audit traces calls to the existing `CNF.AND`, `CNF.XOR` and
`CNF.at_least` methods, leaving their emitted clauses unchanged. AND and
XOR clause semantics are checked on all sixteen input/output truth-table
assignments across the two gates. A polynomial is a set of square-free
monomials; XOR is symmetric difference and product is monomial union
with cancellation. This accounts for F2 addition and Boolean idempotence.
The literal handling separately accounts for complement and constants.

For all thirty actual-target circuits the audit compares the 84 generated
residual assertion polynomials with an independently constructed formula.
It then expands all 512 decoded coefficients and verifies the precise
equation identities in the preceding table: 15,360 coefficient-polynomial
identities. These are symbolic identities in the 300 semantic bits,
not a random sampling of assignments.

For each existing synthetic control, the audit evaluates every AND/XOR
gate and gives each sequential-counter variable its intended prefix
threshold value. The fifteen unassigned slice-radical choice variables
are completed by their independent clause requirements. It verifies all
103,108 clauses directly and then independently checks the decoded
eighteen-term list on all 512 target coefficients. Across the thirty
controls this is 3,093,240 clause evaluations. These synthetic controls
are not decompositions of the actual full sl3 tensor.

The centralizer base also includes lexicographic order on the thirteen
live terms, contraction floors and tight/near radical cuts. These hold
for a decomposition of Q by matrix-rank subadditivity and the usual
rank-factorization argument. The first-factor extensions can be
permuted together with the live terms. The five fixed frame slots are
outside this ordering block, so arbitrary placement of those five
columns causes no ordering loss. There is no global eighteen-slot lex
constraint left over in this query.

## Decode and remaining proof obligation

`decode` puts each live restricted first factor in the four coordinate
positions of W and alpha in the four complementary positions. Those
supports are disjoint, so the code's integer sums also equal the required
bitwise XORs. It lifts opposite factors using the actual covector basis
L and appends exactly `(P_s, C0_s+gamma+delta, C0_s+gamma)` for the five
remaining terms. The independent controls agree with this decode and
all tensor coefficients. Raw bracket output subsequently needs the
inverse Gram conversion already provided by `G.bracket_terms`.

The optional `target` interface does not replace Q or the x-contraction
constants in the base. Its exact full-tensor semantics therefore assumes
the target has the actual W restriction and x contraction, is symmetric
in the two opposite slots and has zero diagonal. The actual TAU and the
provided controls satisfy these hypotheses. It is not a general encoder
for arbitrary unrelated 8 by 8 by 8 target tensors.

A verified UNSAT result for one frame excludes that normalized frame
query. Thirty such results would still need formal finite coverage,
actual stabilizer transport, slot permutations, pair-independence and
the flag near-five-to-minimal13 normalization to exclude the whole flag
weight-five branch. The Python audit is explicit evidence for the
encoder part of that formalization. It does not justify an unconditional
rank19 lower bound, a distance-six catalogue assumption, or a claim
about the semisimple near-five branch. The certified ordinary tensor
interval remains 18–19.
