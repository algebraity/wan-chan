# FLAG near-five middle weight nine is impossible; larger middle weights need full opposite radical rank

In a full ordinary binary decomposition of the actual `sl3` trace tensor with at most eighteen terms, the FLAG profile **(5,9,5) is impossible**, in any order. In any near-five profile `(5,k,5)` with `k>=10`, both opposite families' restrictions to the radical on the middle family's active slots have rank **three**. Their full active column spans are exactly `Ann(x)`, of dimension seven.

Zero and repeated factors are allowed. No global minimum-six code premise is used. This is a local analytic deduction pending independent/formal review and admission, not an increase in the bare centralizer rank thirteen or a global rank-nineteen claim. The certified global interval remains 18–19.

## 1. Normal form and necessary dimensions

Use the complete [near-five profile](../flag_near5_live_profile18/README.md). Label the weight-five modes A,C and the unique thirteen-live mode B. It forces length eighteen. Its W-zero set I has five slots; A and C are x-active precisely on I. Each has one common W-covector there, evaluating to one at x. The five B columns form a rank-four frame in `Ann(W)` with sum zero. Both opposite W-live counts are at least fourteen.

Normalize by actual conjugation to `x=E12=1`,

`W=ker M_x=span[1,2,32,64]`, `U=span[2,32,64]`.

Let J be B's thirteen W-live slots, K its k x-active slots, and R=J minus K. Thus `|R|=13-k`. Every A and C restriction on J annihilates x; B restrictions on R are nonzero covectors on U. The I contribution vanishes in every tensor restriction involving two W modes, including the AC restriction where the common I lines factor out the zero B-frame sum. All necessary two-U/full-V pair spaces from J therefore contain

`S=Alt3=span[10,68,160]`.

The actual U-cube tensor is zero.

Write p,q for the active A,C restriction ranks on K. As in the [line-block proof](../flag_near5_line_block18/README.md), the rank-four contraction and Sylvester inequality give `p+q<=k-4`; each rank is positive for k>=6 and at most three. The reviewed line-block theorem excludes rank one for k>=7. For k=9 at least one of p,q is two, since `p+q<=5`. Interchange A,C if necessary and call its plane P.

## 2. The rank-two plane must be exactly the B_R span

Let H be the span of B's U covectors on R. In the AB pair space, K contributes only products with A column in P. If H has dimension at most one, its input annihilator contains at least two independent nonzero vectors v,w. Evaluating the actual S at v and w must give two-dimensional A images contained in P. The image of S at a nonzero vector v is precisely `v-perp`, so each would equal P. Distinct binary v,w have distinct annihilator planes, a contradiction. Consequently `dim H>=2`.

Suppose H has dimension three. Let D be the AC pair-product span on K, of dimension d. Its matrices have A image in P. The intersection of S with `P tensor U_C` has dimension one: an alternating matrix with image in the plane P is a scalar multiple of the alternating wedge of a basis of P. Hence `dim(D intersect S)<=1`.

Let E be the AC product span on all J. It contains S and D, so

`dim E >= 3+d-1=d+2`.

Choose a basis among the rank-one K products and compress their contributions in the zero U-cube. This produces a column map with `13-k` R columns and d further columns. Its kernel contains the three coordinate rows of B_R and the corresponding aggregated K coefficients. Since B_R spans three dimensions, these rows are independent. Therefore

`dim E <= (13-k)+d-3 = d+10-k`.

For k>=9 this is at most d+1, contradicting the lower bound d+2. Thus H has dimension exactly two. Let v be its unique nonzero input annihilator. Evaluating the AB space at v kills R and gives the actual two-dimensional S image `v-perp` inside P. It follows that

`P=H=v-perp`.

This argument permits zero A,C restrictions on R and imposes no particular active full factors. The compressed K coefficients are arbitrary, so no product lift is omitted.

## 3. Exact middle weight nine contradicts a second FLAG slice

Since B_R(v)=0, the two full B weights at y=v in U and y+x come entirely from K. Each K factor evaluates to one at x, so these two weights add to k=9. Actual nonzero contractions have rank at least four. The two weights must therefore be four and five.

The actual contraction-rank pair at y,y+x has sum at most nine, so it must be `(4,4)`. In the canonical FLAG radical the only such quotient inputs are v=1 and v=2, giving the physical pairs

`(2,3)` and `(32,33)`.

All four inputs are FLAG. Their literal matrix/rank types are included in the data and rebuilt directly in the verifier. There are no semisimple/semisimple `(4,4)` alternatives inside this radical.

A useful already-reviewed consequence holds at every FLAG point: **a mode of point weight four forces each other point weight at least six**. Another point weight four contradicts the binary two-tight rank-four theorem (the radical restriction rank is at least twelve and `2*4+12>18`). Another weight five forces a `(5,4,5)` profile by the near-five theorem, contradicted by the [nine-slot four-weight obstruction](../flag_near5_tight_four_obstruction18/README.md). This consequence uses full-decomposition facts, not a higher rank for a bare radical restriction.

Now A_K(v)=0 because its restriction plane is P=H. Let j be A's weight on R at v. Then `0<=j<=4`. The I common line evaluates oppositely at y and y+x, and every A factor on J annihilates x. Therefore the two A weights are

`(j,j+5)` in one order.

The lower bound four forces j=4. At the point where A has weight four, B has weight four or five. Both contradict the established FLAG consequence. Thus `(5,9,5)` is impossible.

## 4. High middle weights force both active radical ranks three

This further observation is shorter and does not need the preceding H calculation. Suppose k>=10 and A_K has restriction rank at most two. Choose a nonzero quotient input v annihilating that span. Then A_K(v)=0. As before, A's weights at y and y+x are `(j,j+5)` in some order, with

`j<=|R|=13-k<=3`.

One full point weight is therefore at most three, violating the actual matrix-rank floor four. Thus A_K has rank three, and the C argument is identical.

Every full active A column annihilates x, and its span contains `Ann(W)` as the image of the rank-four x contraction. Rank three on W adds three independent quotient dimensions. Its full span has dimension at least `4+3=7`, while it is contained in the seven-dimensional `Ann(x)`. It is exactly `Ann(x)`. The same holds for C. In particular the inequality `p+q<=k-4` again requires k>=10, consistently with this remaining branch.

The possibilities k=10,11,12,13 with both full active spans equal `Ann(x)` are **not excluded by this packet**. A separate local pencil counting argument can treat thirteen, but is not assumed here.

## Replay and scope

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_near5_nine_obstruction18/verify.py`.

The data preserves the twenty-one actual FLAG records, pins the prior near-five/four-weight/line-block/two-tight packets, and records all seven alternating-plane intersections and all seven actual point-rank/type pairs. The verifier rebuilds these matrix statements, the 512-matrix S, and the scalar contradictions. These finite checks supplement the explicit linear-dimension proof above; they do not replace it with a negative search.

All finite coordinate arguments are over F2. No universal algebraic-closure code reduction or global tensor-rank claim is asserted. Formalization and production admission remain separate.
