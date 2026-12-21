# Flag weights six and seven force common radical lines

For any ordinary decomposition of actual sl3(F2) with at most eighteen terms,
fix a rank-four flag input x and its four-dimensional radical W. If a chosen
family A has weight SIX at x, then on the six active slots BOTH opposite
restriction matrices B|W and C|W have rank exactly one. Each has at least two
nonzero restricted columns, all equal to a single nonzero covector on W.
Their full active matrices have rank exactly five and their unique dependence
supports obey the parity relation described below.

If A has weight SEVEN, each opposite restriction matrix has positive rank
and at least three nonzero restricted columns; at least ONE of them has rank
exactly one. These are unconditional local necessary constraints at length
at most eighteen, not a minimum-six code assumption. Zero and repeated
original factors are allowed. No rank-nineteen lower bound is claimed.

## Positive restriction ranks from strict live fourteen

The ordinary rank of the flag-centralizer one-mode restriction is at least
thirteen. The checked stronger minimal-live theorem says weight_A(x)>=6
forces both opposite global live counts at least fourteen on W. This theorem
is now part of the parent's admitted flag-live packet; its proof is in
[minimal_restriction_live18](../minimal_restriction_live18/README.md).

Thus at most r-14<=4 slots of either opposite family vanish on W. Among an
active set I of size k=6 or7 there are at least k-4 nonzero opposite
restrictions: at least two when k=6, at least three when k=7. In particular
both active restriction ranks are positive.

## The radical-defect bound forces line ranks

Write B_I,C_I for the full opposite active matrices, so M_x=B_I C_I^T.
This matrix product annihilates W on both sides. The general radical-defect
inequality, already formalized for arbitrary fields in
`lean/sl3_F_2/plane65_radical_defect19`, gives

    4 = rank M_x <= k - rank(B_I restricted to W)
                       - rank(C_I restricted to W).

For completeness, if P is the B restriction map and Q the C restriction map,
annihilation says Im(C_I^T) is contained in ker P, and Im(Q^T) is contained
in Im(C_I^T) intersect ker B_I. Therefore rank M_x is at most
rank(C_I^T)-rank(Q)<=k-rank(P)-rank(Q), as asserted.

For k=6, two positive integers whose sum is at most two are both one.
For k=7, their sum is at most three, so at least one is one. Over F2 a
rank-one collection of restricted columns consists of zero columns and
copies of one fixed nonzero covector u on W. In the canonical four-vector
basis of each flag radical there are exactly fifteen possible nonzero
u values, with bit masks1,...,15. This gives a complete finite line choice,
without changing input coordinates or identifying the two opposite lines.

The k=6 theorem needs TWO independent opposite line choices. The k=7 theorem
needs an existential choice of ONE opposite family and its line; it does not
force both lines or normalize either to a fixed mask.

## Exact full active ranks at weight six

For k=6, Im(M_x)=Ann(W) has dimension four and lies in each full active
column span. Each active restriction matrix has rank one, so each full
column span has a direction outside Ann(W). Hence

    rank B_I >=5, rank C_I >=5.

Sylvester's inequality for their six-column product gives
rank B_I+rank C_I<=6+4=10. Both full active ranks consequently equal five.

Let P be the six-bit indicator of the active slots with B|W nonzero, and
Q the analogous indicator for C|W. Then B|W=u_B P^T and C|W=u_C Q^T, with
nonzero u_B,u_C. Restricting the equation M_x=B_I C_I^T in the B mode gives
C_I P=0; restricting in the C mode gives B_I Q=0. Since each full matrix
has rank five on six columns, its kernel is one-dimensional. Therefore

    ker C_I = span{P}, ker B_I = span{Q}.

Both supports have cardinality at least two as already proved. Restricting
C_I P=0 further to W gives u_C(Q dot P)=0, so

    P dot Q = 0 in F2.

Equivalently the number of slots where BOTH opposite restrictions are
nonzero is even. These are additional exact six-slot normal-form facts;
no claim is made that every formal support pair occurs in an actual tensor.

## Possible positive guarded encoding and scope

For a padded eighteen-slot selected family, exact weight six is triggered
when both positive guards weight>=7 and inactive>=13 are false. Select an
opposite line mask u among1,...,15. Under that trigger and at every active
slot t, require its four restriction bits to be zero or u. For coordinates
where u is zero the bit must vanish; for coordinates where u is one all
such bits must be equal. This describes linear Boolean constraints with
an existential line choice; all actual weight-six families have intended
choices in BOTH opposite modes.

Exact weight seven instead uses positive guards weight>=8 and inactive>=12,
and an existential line choice across either opposite mode. Selecting both
opposite line masks unconditionally would overconstrain that case. All line
constraints must also be guarded by the selected slot's active evaluation.

The canonical flag bases in `data.json` are copied from the already frozen
minimal-restriction table. `verify.py` checks the complete small rank cases
and fifteen nonzero lines. Agent3 owns the generic rank/cardinality proof
composition, Agent4 independent review and Agent1 the exact fresh-circuit
emission/admission. This package prepares no solver clauses itself.
