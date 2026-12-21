# Ten opposite pencil-live terms in the SEM12 rank-seven case

Use the hypotheses of [the rank-seven pencil-count package](../semisimple_minimal12_rank7_Ulive18/README.md): an actual ordinary at-most-eighteen decomposition, SEM input `x`, selected family `B` twelve-live on `W_x`, full selected inside rank seven, and selected point weight `k>=5`. Let `J` be the twelve inside slots, `I` the six outside slots, `v` their selected common kernel generator, `U=W_x intersect W_v`, and `P=span(x,v)`.

Then each opposite family has at least **ten** slots live on `U`. All these live slots lie in `J`. In particular, on the selected-point-active block `K` of size `k`, each opposite family has at least `k-2` factors nonzero on `U`.

At selected weight six the two active radical lines must both be nonzero on `U` and each has marker support at least four. Together with the existing even-intersection condition, only 226 six-slot marker pairs remain. At selected weight seven, any chosen rank-one active radical line has support at least five; the general rank-one statement is support at least `k-2`.

No no-FLAG-five result, all-FLAG-live-fourteen premise, new tight-SEM-four exclusion, global minimum-six condition or original nonzero/distinct-factor assumption is used. The argument applies to both FLAG and SEM choices of `v`. It does not exclude the remaining weight-six rank-seven configurations or any full rank-eight branch.

## Inherited full-rank geometry

The [inside full-rank theorem](../semisimple_minimal12_inside_full_rank18/README.md) gives `wt_B(v)=4`, `U` of dimension two, and

`span(A_I)=span(C_I)=Ann(U)` of dimension six.

Thus the six outside opposite columns in either family form a full basis of `Ann(U)`. Let `H` be the four selected `v`-active outside slots, and put `L=I minus H`, of size two. The selected tight slice at `v` makes both four-column families `A_H,C_H` bases of `Ann(W_v)`.

The actual pencil on `U` has rank floor eight and joint input radical exactly `P`. All outside opposite factors annihilate `U`, so the displayed `U` restrictions use only `J`. The preceding package proves both opposite `U`-live counts at least nine for `k>=5`. The present proof excludes equality nine.

## A single-extra-term absorption lemma, with every removal retained

Suppose the `A` family has exactly nine live `J` slots on `U`, a set `S`. On these nine terms, the zero selected contraction at `x` gives

`sum_(j in S) h_j (A_j|U) tensor C_j=0`, where `h_j=B_j(x)`.

There are only `12-k<=7` selected-zero slots in all of `J`, so at least two elements of `S` have `h_j=1`.

Choose **any** `p in S` with `h_p=1`. Keeping every full `C_j` and every restricted `A_j|U`, replace

`B_j` by `B_j+h_j B_p` for each `j in S minus {p}`, and delete term `p`.

The displayed tensor on `U x V x V` is unchanged. Expanding the difference gives exactly

`B_p tensor sum_(j in S) h_j (A_j|U) tensor C_j`,

with the appropriate mode order, and this is the zero relation above. This is an exact identity of the restricted tensor with **full** second and third factors. It makes no claim to preserve the full unrestricted eight-dimensional tensor.

The remaining eight displayed terms attain the actual rank-eight lower bound, so they are a minimal ordinary decomposition. The zero contraction at `C=v`, since `v in P`, then implies `C_j(v)=0` for every retained `j`. The third factors have not been modified.

For every individual `j in S`, choose a nonzero-relation slot `p` different from `j`; this is possible because the relation support has size at least two. The preceding argument then includes `j` among the retained eight slots. Consequently

`C_j(v)=0 for every j in S`.

This varying-removal step is essential. It does not choose a preferred absorption or assume that a single eight-term expression retains all nine original factors. The finite replay checks all 502 nine-coordinate relations with support at least two, every one of their 2,295 possible removals, and an explicit valid removal covering each of the 4,518 relation/slot pairs. Every original full factor lift remains unrestricted.

## Equality nine would force a forbidden active rank two

The third-family point support at `v` can now lie only in the three `J` slots outside `S` and the two outside slots `L`: its four `H` evaluations vanish by tightness at `v`. Hence `wt_C(v)<=5`.

It is at least five. The actual point matrix has rank four, so a lower weight is impossible. If both `B(v)` and `C(v)` were four, their tight four-slot supports would be disjoint: a factor active in the selected tight slice annihilates `v`. Both supports force all eight corresponding `A` factors to annihilate `W_v`, leaving at most ten radical-live `A` factors. Every actual rank-four one-mode radical restriction has ordinary rank at least twelve, a contradiction. Thus `wt_C(v)=5`, and its five active slots are precisely `(J minus S) union L`. In particular **both** slots of `L` are active.

Now restrict the full outside `A` span to `W_v`. Because `U subset W_v`, the restriction map

`Ann(U) -> W_v*`

has kernel `Ann(W_v)` of dimension four and rank two. The four `A_H` columns are a basis of that kernel. Since all six `A_I` columns are a basis of `Ann(U)`, the two remaining restrictions

`A_l|W_v`, `l in L`,

are linearly independent. This is a full quotient-space statement; it fixes no basis or full extension of the two columns.

Both independent restrictions occur in the five `C(v)`-active slots. Their active first-opposite radical restriction rank is therefore at least two. The near-tight rank-four five-term slice at `C=v` permits the sum of the two active opposite radical ranks to be at most one. This is impossible. The assumption of exactly nine `A`-live terms on `U` is excluded. Swapping `A,C` excludes exactly nine on the other side.

Combined with the previous lower bound nine, both opposite counts are at least ten.

## Active lines and remaining scope

At most `12-k` of those ten live slots can lie outside `K`, so each active opposite block has at least `k-2` factors nonzero on `U`. If a rank-one active `W_x` restriction is written `alpha P^T`, it must have `alpha|U!=0`; its marker support is precisely its active `U` count. Thus its support is at least `k-2`. The base package already supplies the complete six-of-seven line-value cover for each actual geometry.

At selected weight six, the generic active-lines theorem gives rank one in both opposite modes, full active ranks five and marker parity `P dot Q=0`. Exhausting all six-slot markers of size at least four gives 226 even-intersection pairs. This is only a necessary marker cover. No realization or negative conclusion for all such pairs is asserted.

If one separately composes the analytic upper-eight/FLAG chain, the own-tight-four obstruction, the new point-seven/eight obstruction and the point-five full-span theorem, a hypothetical selected SEM12 rank-seven configuration has selected point weight exactly six. This optional composition has those additional dependencies; the ten-live theorem itself does not use them.

## Verification

The verifier pins the preceding actual 336-case geometry. It independently reconstructs, in each case, `Ann(U)`, `W_v`, its four-dimensional annihilator kernel, and the rank-two quotient restriction. It verifies every varying-removal identity and retained-slot cover, the complete six-slot marker table, and the small point-support count. The matrix inequalities and full ordinary-decomposition proof are written above and await formalization. No solver is used, and the certified global interval is unchanged.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_rank7_Ulive10_18/verify.py`.

- Data SHA256: `81e1b2e1fa59cd4ce255b6a8c84d77e8a28e4be9331c24c44a7421982cad3d03`.
- Verifier SHA256: `db9fa9ac6117383e382c9565045b04757a54411afb1bddbf53fe063b429cf127`.

Local replay and Agent2's [independent mathematical and finite review](ANALYTIC_INDEPENDENT_REVIEW.md) pass. Its separate packed-matrix audit checks all 336 quotient geometries, 2,295 absorptions, 4,518 retained-slot witnesses and 226 markers without importing the primary verifier. Lean formalization remains pending.
