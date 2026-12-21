# No two commuting FLAG inputs can both carry a weight-five trigger

In any full ordinary binary decomposition of actual `sl3` with at most eighteen terms, two distinct commuting FLAG inputs cannot both have weight five in any factor families, even different ones. Equivalently, at least one input in every commuting pair has all three family weights different from five. The set of FLAG inputs with any weight-five event has size at most seven.

The same exclusion holds for locations of a minimal thirteen-live FLAG radical in any modes: no two commuting inputs can both have such a minimum. Independent analytic review and root replay passed. Formal composition remains pending; the proof supplies no global tensor-rank bound and the certified interval stays 18–19.

## The common-family argument

At a FLAG input with a weight-five trigger, the [near-five profile](../flag_near5_live_profile18/README.md) has exactly two weight-five families and one unique thirteen-live middle family. Its exact middle weight ten composes two separate results: the [reviewed lower-ten exclusions](../flag_near5_high_profile18/README.md) and the [new hand upper-ten theorem](../flag_minimal_live13_middle_ten18/README.md). The frozen Lean `FlagTen` result proves the upper bound only; the lower-ten exclusions and this composition still require their own formal bridge.

Suppose commuting inputs x,y both had triggers. Each uses a two-element subset of the three factor modes. Two such subsets share at least one mode, so one family has weight five at both inputs. The [cross-trigger theorem](../flag_near5_cross_trigger18/README.md) applies to that family, with both middle weights ten. This is precisely the full-extension configuration excluded by the [double-ten residual proof](../flag_near5_double_ten_residual18/README.md). The contradiction does not require the originally chosen trigger modes to agree.

Data includes all nine pairs of two-mode profiles and all thirty-six choices of individual trigger modes together with their second-five modes. Each record gives a common family. There is no unexamined mode assignment.

If any mode is exactly thirteen-live on a FLAG radical, the near-five profile supplies two point-weight-five families there. Thus minimal-live locations inherit the same cross-mode exclusion. The existing radical restriction floor thirteen makes this a prospective `live>=14` disjunction, without any assumption that the two minimum roles agree.

## Complete actual finite geometry and the bound seven

The verifier rebuilds all twenty-one nonzero square-zero actual `sl3(F2)` matrices and every unordered commuting pair. There are exactly forty-two pairs, with nonzero FLAG sums. Each edge has all nine ordered mode-pair instances recorded, for 378 instances.

For each nonzero column u in F2³, the three rank-one matrices `u v^T` with nonzero v and `v·u=0` form a three-point commuting FLAG clique. The seven fixed-u cliques are disjoint and cover all twenty-one actual FLAG inputs, checked directly against the full literal table. At most one trigger location lies in each clique, giving at most seven across all modes. This count does not rely on an unstated graph independence census or tensor classification.

## Prospective guards and full scope

For each actual edge x,y and any modes m,n, one prospective point-only clause is

`wt_m(x)>=6 OR inactive_m(x)>=14 OR wt_n(y)>=6 OR inactive_n(y)>=14`.

At padded length eighteen, each pair of local alternatives says exactly that the corresponding point weight differs from five. There are 378 such mode-pair clauses; no emission or variable-allocation claim is made here.

The radical formulation gives another 378 prospective disjunctions

`live_m(W_x)>=14 OR live_n(W_y)>=14`.

Of these, 126 have the same mode on both inputs and were already covered by the older [same-mode minimal-pair theorem](../flag_commuting_minimal_live_pair18/README.md). The 252 cross-mode instances are the new composition. Root and the formal role own any emission, proof bridge and admission. This directory adds no production constraints.

Zero and repeated original factors remain allowed. The proof uses the full-completion exact-ten and double-ten results, not the rank of a bare FLAG restriction. Its finite binary profile/classification dependencies are not transferred to larger fields.

## Replay

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_commuting_any_near5_pair18/verify.py`.

Data SHA256: `c2dc05f8471262def6e3e195e4729bf5ccaf33d6c0f017191aef1bb675b5630d`.

Verifier SHA256: `558a21dca151b77ef1ccb2a22696c545ef9bae1bc7d738bcb2a21bf599522c18`.

Own replay passed in 0.007 seconds. All forty-two edges, nine profile pairs, thirty-six individual assignments, 378 mode-pair instances and seven explicit cliques are complete. No solver or outside source is used, and all frozen dependencies remain unchanged.

Independent Agent2 review passed and is saved in [ANALYTIC_INDEPENDENT_REVIEW.md](ANALYTIC_INDEPENDENT_REVIEW.md) and [analytic_independent_audit.json](analytic_independent_audit.json), audit SHA256 `6afb0ead630fd0c6ffa678a36cf01f5b02000cfea0ee79e070661c747181a741`. Root also read the proof and replayed the frozen structural support. These reviews do not replace the pending formal lower-ten and double-ten composition.
