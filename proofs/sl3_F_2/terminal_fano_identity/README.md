# Terminal Fano-plane live-count identity

Let `U` be a three-dimensional vector space over F2 and let `z` be a nonzero point of `U`. Exactly four of the seven planes of `U` do not contain `z`; denote them by `P_1,...,P_4`. For any family of covectors, with zero restrictions and repeated factors allowed,

`wt(z) + live(P_1) + live(P_2) + live(P_3) + live(P_4) = 4 live(U)`.

## Proof

Check one covector `f` at a time. If its restriction to `U` is zero, it contributes zero to both sides. Otherwise its kernel within `U` is one of the seven planes.

If `f(z)=0`, this kernel contains `z`. It is therefore different from all four planes avoiding `z`, so `f` is live on each of those four planes. Its contribution to the left side is4.

If `f(z)=1`, its kernel avoids `z` and is exactly one of the four listed planes. The factor is zero on that plane and live on the other three. Its evaluation at `z` adds1, so its total contribution is again4.

A nonzero restriction contributes1 to `live(U)` in both cases. Summing this elementary identity over the family proves the claim.

## Application to the completed multiset chain

After the first126 updates of `../multiset_floor_chain/replay.json`, the valid state entails:

* `wt(104)>=7`;
* `live({6,17,23})>=14`;
* `live({6,121,127})>=16`;
* `live({17,110,127})>=16`;
* `live({23,110,121})>=16`.

The three-dimensional subspace is `U={0,6,17,23,104,110,121,127}`. Each displayed plane is written by its three nonzero points. They are exactly the four planes of `U` avoiding `104`. The identity gives

`4 live(U)>=7+14+16+16+16=69`.

But a family of17 factors has `live(U)<=17`, so `4 live(U)<=68`, a contradiction.

Thus the Lean proof can terminate after126 steps (49 F,44 Q,26 Pmulti,7 D), without the last two Q certificates and without the degenerate code-length0 case. `../multiset_floor_chain/terminal_u_contradiction.json` records the same terminal calculation as a rational local dual: coefficients1/4 on these five inequalities yield the strict bound `live(U)>=69/4>17`.
