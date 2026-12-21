# At least ten selected pencil-live terms in the SEM12 rank-seven case

Assume an ordinary at-most-eighteen-term decomposition of the actual `sl3(F2)` tensor, a SEM input `x`, selected family `B` twelve-live on `W_x`, full selected inside rank seven, and selected point weight at least five. Let `J` be the twelve inside slots and `I` the six outside slots. The [inside full-rank theorem](../semisimple_minimal12_inside_full_rank18/README.md) gives their selected common-kernel generator `v`, with `B(v)=4`, and

`U=W_x intersect W_v`, `dim(U)=2`, `P=span(x,v)`.

The actual `U` pencil has ordinary rank at least eight and joint input radical `P`. Both outside opposite full column families form bases of `Ann(U)`, dimension six. Write `H` for the four selected `v`-active outside slots and `L=I minus H` for the other two. The four `A_H,C_H` are bases of `Ann(W_v)`. In particular both pairs of outside restrictions `A_L|W_v` and `C_L|W_v` are independent.

Then **the selected `B` family is at least ten-live on `U`**. Together with the [opposite ten-live theorem](../semisimple_minimal12_rank7_Ulive10_18/README.md), all three families are at least ten-live on this pencil. This is a necessary condition, not exclusion of live ten, of the rank-seven case, or of the full rank-eight selected case.

The nine-live argument below uses only the inherited full-rank geometry and the actual pencil lower eight. The eight-live argument additionally composes the reviewed own-SEM-tight-four obstruction, the balanced SEM13 lower-eight result, and the FLAG `(5,4,5)` obstruction. These dependencies are analytic and independently reviewed; their full Lean composition remains separate. No universal no-FLAG-five theorem, global minimum-six condition, global lower-eighteen premise, original nonzero-factor ansatz or solver is used.

## Point facts at the selected kernel generator

Both opposite point weights at `v` are at least five. They are at least four by the actual matrix rank. If another family were also tight four alongside `B(v)=4`, their tight supports would be disjoint and would force at least eight factors of the remaining family to annihilate `W_v`. Its live count would be at most ten, contradicting its actual one-mode restriction lower bound at least twelve.

We also have `B` live at least thirteen on `W_v`. For FLAG `v`, this is the inherited ordinary restriction lower thirteen. For SEM `v`, selected `B(v)=4` together with the [SEM12 point-four obstruction](../semisimple_minimal12_tight4_obstruction18/README.md) excludes equality twelve; the inherited lower twelve then gives thirteen. This is a point-triggered SEM statement, not a universal SEM radical floor thirteen.

Every outside selected column annihilates `U`, so all selected `U`-live slots lie in `J`. Fewer than eight are impossible by the actual pencil lower bound.

## Exactly eight selected live slots

Suppose `S subset J`, `|S|=8`, is the selected `U`-live set. These eight terms express `tau(V,U,V)` minimally. Its zero contractions in the other modes at `v in P` force `A_j(v)=C_j(v)=0` for every `j in S`, by pair-product independence of a minimal ordinary decomposition.

Let `T=J minus S`, of size four. The outside tight `H` columns also annihilate `v`. Thus both opposite point supports at `v` lie in `T union L`, a six-slot set. Their weights are five or six.

If `A(v)=6`, all six slots are active, including both `L` slots. The active opposite `C|W_v` rank is therefore at least two. The rank-four six-term defect bound has total opposite radical rank at most two, so all six active selected `B` columns annihilate `W_v`. This leaves at most twelve selected radical-live columns, contradicting the preceding own floor thirteen. The same argument excludes `C(v)=6`.

Both opposite weights are consequently five. If an active five-set contained both `L` slots, its opposite radical rank would already be at least two, contradicting the five-term defect bound of one. Each five-set must therefore be all four slots of `T` together with exactly one slot of `L`. Its opposite radical rank is positive, so the selected `B` restrictions must vanish on every member of that five-set.

If the two five-sets choose different `L` slots, their union is all six slots of `T union L`. Again the selected radical-live count is at most twelve, impossible.

If they choose the same slot, the two opposite point-five supports coincide in a set `I'` of five selected-radical-zero slots. The selected floor thirteen makes this precisely its full zero-on-`W_v` set, so the selected live count is exactly thirteen. At SEM `v` this is the balanced SEM13 profile with selected point weight four, contradicting [balanced selected point at least eight](../semisimple_near5_thirteen_balanced_point_lower8_18/README.md). At FLAG `v` the point profile `(5,4,5)` contradicts the [projected R9 theorem](../flag_near5_tight_four_obstruction18/README.md). The ordinary full-factor supports in these compositions are the original ones; no restriction algorithm has been substituted for a full tensor decomposition.

All possibilities for exactly eight selected `U`-live slots are excluded.

## Exactly nine selected live slots: every absorption retained

Suppose the selected `U`-live set `S` has size nine; now `T=J minus S` has size three. The zero first-mode contraction at `v in P` gives

`sum_(j in S) h_j (B_j|U) tensor C_j=0`, `h_j=A_j(v)`.

This relation cannot be zero. Otherwise `A(v)` could be supported only on `T union L`, of size five. Its weight at least five makes both `L` slots active. Their independent `C|W_v` restrictions contradict the near-five defect bound.

Every pair product `(B_j|U) tensor C_j` on `S` is nonzero. Its first factor is nonzero by the definition of `S`; its full second factor is nonzero because all twelve terms of the original one-mode SEM12 restriction are nonzero in a minimal expression. A one-slot nonzero relation is therefore impossible. The support of `h` has at least two slots.

For **any** `p in S` with `h_p=1`, remove term `p` and replace each other full first factor by

`A'_j=A_j+h_j A_p`.

The tensor on `V x U x V` is unchanged: the difference is `A_p` times the displayed zero pair relation. All full `C_j` are retained. The eight remaining terms attain the actual pencil lower bound, so their decomposition is minimal. Its zero last-mode contraction at `v` forces `C_j(v)=0` for every retained slot.

For any original `j in S`, choose an `h`-active removal `p!=j`. Such a removal exists because the relation support has at least two slots. Thus **every** original `C_j(v)` vanishes on `S`. This step uses all possible removals; one eight-term expression alone does not contain all nine original factors.

The third-family point support is now contained in `T union L`, of size five. It must have weight exactly five, and therefore includes both `L` columns. Their independent `A|W_v` restrictions again contradict the near-five defect bound. Exactly nine selected live slots are excluded.

Hence the selected `U`-live count is at least ten.

## Coverage and status

The frozen data reconstructs all 336 actual `(x,v,U)` quotient geometries, half with FLAG `v` and half with SEM `v`, binding the appropriate own-radical floor and balanced-profile obstruction. Every rank-two restriction `Ann(U) -> W_v*` is checked directly. All 49 pairs of possible five/six point-support masks on `T4 union L2` have an explicit case label. For the nine-slot argument, all 502 relations of support at least two, all 2,295 valid absorptions and all 4,518 retained-slot witnesses are checked as full formal identities.

The dependency graph has no use of this new selected count in any input theorem. In particular the balanced SEM13 proof uses only outside five-column spans and actual pencil bounds; the SEM point-four theorem was proved separately from the earlier tight-four cover and outside-span separators.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_rank7_selected_Ulive10_18/verify.py`.

- Data SHA256: `01397d392775d9eca6d57136c85e3d428e092b3185f352001bd81e276172197b`.
- Verifier SHA256: `ae7a5369e233d05b48fa6cf05f022d8447a31f35bc0beb5ccbce3d2cd096c01f`.

Local replay and Agent2's [independent mathematical and finite review](ANALYTIC_INDEPENDENT_REVIEW.md) pass. The separate audit checks all 336 quotients, 49 support cases, 2,295 absorptions and 4,518 varying retained-slot witnesses without importing the primary verifier. It also reviews the eight-live dependency DAG and the nine-live nonzero-pair premise. Lean composition remains pending. Full factor extensions, zero projections and repeated original columns remain covered. The global certified interval remains eighteen to nineteen.
