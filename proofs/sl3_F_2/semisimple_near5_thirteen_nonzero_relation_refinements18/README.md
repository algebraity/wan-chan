# Full-span and small-defect consequences in nonzero-relation SEM13

Use the precise [SEM13 near-five normal form](../semisimple_near5_thirteen_defect18/README.md): `A_x` has support `I5`, selected `B` is thirteen-live on the radical `W` of a SEM input `x`, all `B_I` annihilate `W`, and all `A_J(x)=0` on the thirteen inside slots. The outside column map `B_I` has rank four, with unique nonzero kernel `P`; write `C_I|W=P c`, `mu=c(x)`, `h=C_J(x)` and `D=sum_J h_j A_j tensor B_j`.

If `h!=0`, the following necessary conclusions hold:

- The three full inside column spans have dimensions `7,8,8` in modes `A,B,C`.
- The full defect has rank between two and four.
- The inside relation has support at least three. Support three forces defect rank two, a common nonzero selected radical covector, and a full three-column `A` circuit.

In the `mu=1`, `C(x)=6` subcase, using certified global optimality only to exclude a unit outside kernel, the remaining support splits are exactly `(|P|,|h|)=(2,4)` or `(3,3)`. Their two rank-four-slice blocks lie in `Ann(W) tensor Ann(W)` and have complementary row and column spaces, with rank splits `1+3` or `2+2`.

These are necessary normal forms, not exclusions of either remaining split or of the whole mu-one branch. Four explicit positive **matrix-slice** controls calibrate both rank splits and both selected-line evaluations at `x`. They are not full tensor algorithms. All original full factors and lifts remain free. No global minimum-six assumption or extension-field statement is made.

## Full inside spans

The existing SEM13 full-span theorem gives `rank(B_J)=8` without thirteen-term minimality. For `A`, its full inside common kernel contains `x`. If another vector `v` independent of `x` annihilated `A_J`, then both `v` and `v+x` slices would be supported only on `I5`. Every `A_i(x)=1`, so their binary active supports partition these five slots. Both actual nonzero contractions have rank at least four. Their point weights would have sum at least eight and exactly five, a contradiction. Therefore `rank(A_J)=7`.

Suppose a nonzero `v` annihilated all `C_J`. Its contraction in mode `C` uses only five slots and hence has matrix rank four. Its active full `B_I` columns lie in `N=Ann(W)` and contain the actual four-dimensional matrix image `Ann(W_v)`. Thus `Ann(W_v)=N` and `W_v=W`.

For every actual SEM radical the only nonzero actual input with exactly that radical is `x`. This is also the elementary fact that the center of its `gl2` centralizer is `span(x)`; the data checks all255 actual point radicals literally for each of the28 SEM inputs. Hence `v=x`, impossible when `h=C_J(x)!=0`. Thus `rank(C_J)=8`. This argument does not discard an original zero column or impose minimality on a thirteen-term restriction.

## Defects of rank zero or one are impossible

For a nonzero restricted pair relation `h`, choose `p` in its support. Full absorption gives the exact identity

`sum_J A_j tensor B_j tensor C_j`

`=sum_(j!=p) A_j tensor B_j tensor (C_j+h_j C_p) + D tensor C_p`.

The old normal form gives `D in Ann(x) tensor Ann(W)`. If `D=0`, this leaves the five original outside terms and twelve inside terms. If `rank(D)=1`, write `D=a tensor b` with `b|W=0`; it leaves those same seventeen terms and one new selected-`W`-zero term. Both expressions have at most eighteen terms and selected radical-live count at most twelve, contradicting the reviewed analytic [SEM12 closure](../semisimple_minimal12_exclusion18/README.md).

This rank-at-most-one exclusion does not require a preliminary global optimality or pair-independence assumption. It is a direct consequence of the exact full-factor absorption identity and the new analytic SEM live-thirteen theorem. That theorem inherits the earlier FLAG chain and still awaits final Lean composition. Defect ranks two through four remain open.

On `H=support(h)`, the restricted matrix relation is `sum_H A_j tensor (B_j|W)=0`. The selected restrictions are all nonzero, so their column rank is at least one. Sylvester gives

`rank(A_H)+rank(B_H|W)<=|H|`.

The full defect has image contained in `span(A_H)`, hence `rank(D)<=|H|-1`. The rank lower bound two therefore forces `|H|>=3`. At equality, `rank(A_H)=2` and `rank(B_H|W)=1`; all three selected radical restrictions coincide over `F2`, so the three full `A_H` columns sum to zero. Their rank two makes them a nonzero three-column circuit. No global optimality is needed for this support-three consequence.

## The mu-one opposite-point-six subcase

Now assume `mu=1` and `C(x)=6`. Its support is the disjoint union `P` in `I` and `H` in `J`. For this paragraph only, use the certified ordinary lower bound eighteen together with the at-most-eighteen hypothesis. Every full original factor is nonzero. In particular the five `B_I` columns are nonzero, so their kernel `P` cannot have weight one. Thus `t=|P|>=2`. The preceding result gives `|H|>=3`, while `t+|H|=6`; only `(t,|H|)=(2,4),(3,3)` remain.

The rank-four six-term contraction has both active opposite radical ranks positive: the `A_P` evaluations at `x` equal one, and every selected `B_H` is `W`-live. Its defect at most two forces both ranks to be one. Let the active `A` line be `alpha`, with `alpha(x)=1`. Since every `A_H(x)=0`, all `A_H|W` vanish, and all `A_P|W` equal `alpha`. The `B_P` full columns lie in `N`, and their sum is zero by the kernel relation.

Put `E=sum_P A_i tensor B_i`. Its second factors annihilate `W`, and its first restriction on `W` is `alpha tensor sum_P B_i=0`. Hence `E in N tensor N`; then `D=M_x+E` lies there too. The kernel relation gives `rank(E)<=t-1`. The inside relation gives `rank(D)<=|H|-1`. Their sum is the rank-four `M_x`, and the two upper bounds sum to four. Therefore both bounds are attained and both their full row spaces and full column spaces are complementary in `N`. These are exact full-coordinate statements, not a projected ansatz.

The data supplies four six-term rank-four matrix controls for these equalities: the `1+3` and `2+2` splits, each with common selected active radical covector evaluating either zero or one at the distinguished input. Their full active ranks are five and five. They demonstrate that these rank and support equalities alone do not exclude the remaining cases. They are explicitly not controls for the full ordinary tensor or for all outside-five equations.

## Replay and scope

The replay directly reconstructs all255 actual matrices and all28 SEM radical-uniqueness statements, the six complementary first-point scalar cases, every support-one/two rank possibility, both surviving support-six splits and all four partial matrix controls. The generic absorption and span proofs are stated above; no solver is used and no finite negative is inferred from a partial control.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_nonzero_relation_refinements18/verify.py`.

Data SHA256: `849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861`.
Verifier SHA256: `6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317`.
Primary freezing, ordinary replay and independent full-factor review pass. The peer audit source is `fcf3d74857766f39482c9e85de5108a03dc6e90c838c6f7d1ecd46d613edf49d`; final Lean composition remains pending. The global certified interval remains18–19.
