# Every plane65 family is live at least eleven times at length at most nineteen

For every ordinary decomposition of the actual sl3(F2) trace tensor with at most nineteen terms, each factor family is live at least eleven times on each of the eight plane65 centralizer planes. Zero and repeated factors are allowed. This yields twenty-four positive unit threshold clauses for the active length-eighteen search.

Let R={0,x,y,z}, z=x+y, be one of these planes. Every nonzero point has contraction rank six and radical exactly R. We use tight and near-tight radical annihilation, the binary plane identity, and the preceding rank-six cross-mode result: if one family has weight six at a rank-six point, each opposite family has weight at least seven there. The latter is valid at length at most nineteen by `../cross_mode_directions19/README.md`.

No tensor-rank lower bound for the pencil or any higher restriction is mathematically required for the following argument. An implementation may reuse the formally established pencil≥8 route to the rank-six cross-mode theorem; that is a sufficient certified dependency, not a premise of the independent analytic proof.

## Proof

For each family F,

2 live_F(R)=w_F(x)+w_F(y)+w_F(z).

The rank-six point floors give live_F(R)≥9. Suppose A-live(R)≤10.

If A-live=9, all three point weights are six. Tightness at two independent points makes every B factor vanish on R on the union of their active groups. That union is precisely the nine slots where A is live on R. Hence B-live(R)≤19−9=10. But the rank-six cross-mode result makes B's three point weights at least seven, so B-live(R)≥ceil(21/2)=11, a contradiction.

If A-live=10, the three point weights sum to twenty and each is at least six. Up to reordering, their profile is either(6,6,8) or(6,7,7).

In profile(6,6,8), tightness at the two independent weight-six points makes both opposite families vanish on R on the full ten-slot A-live union. Thus B-live(R)≤19−10=9. At a weight-six point the cross-mode theorem gives B weight≥7; the other two point ranks give weights≥6. Therefore2 B-live(R)≥7+6+6=19, forcing B-live(R)≥10, a contradiction.

In profile(6,7,7), choose x of A weight six and independent y of A weight seven. Tightness at x makes both opposite factor families vanish on R at the six A-active x slots. Near-tightness at y makes one entire opposite factor family, B or C, vanish on R at the seven A-active y slots. The chosen family therefore vanishes on R on their union, which is the full ten-slot A-live set. Its plane live count is at most nine. Its weight at x is at least seven by the cross-mode theorem, and its weights at y,z are at least six by matrix rank. The same plane identity forces its live count at least ten, again a contradiction.

Both possibilities fail. Hence every family is live at least eleven times, as claimed. The argument applies uniformly to each mode and each plane65 orbit representative image.

## Finite data and verification

`data.json` pins all eight planes, rank-six point kernels, and exact existing pencil witnesses for convenience. `verify.py` independently reconstructs the trace tensor by packed3×3 multiplication, checks all24 point ranks and radicals, and checks the conclusion on eighteen genuine rank-nineteen all-mode controls, each with all512 tensor coefficients verified. Larger-field scalars do not satisfy the binary plane identity, so this argument does not automatically lift to the algebraic closure.

The twenty-four new clauses are `at least11 live slots` for each of eight planes and three modes. Formal proof and counter composition are pending; no new global rank bound or packet admission is asserted here.
