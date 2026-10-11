# Explicit transported three-vector lists inherit the retained support bounds

Status: complete analytic proof with native finite checks and a separate saved-data reload audit. Lean verification of this new cover remains pending. This document approves no search packet or rank conclusion. All original compact and same-color tables are unchanged.

The object is ordinary full polynomial multiplication \(\mathbb F_3[x]_{<6}\times\mathbb F_3[x]_{<6}\to\mathbb F_3[x]_{<11}\), with all six input and eleven output coefficients. The input covectors in an exact length-fourteen formula are independent. For an explicit input list \(E\), write \(\operatorname{supp}_\alpha(E)\) for the positions of first covectors nonzero on at least one listed vector, as in the [checked support definitions](../../../lean/P_6_3/compact_support_averaging_lower_bound/Support.lean).

The original [SameColorSupportData.threes](../../../lean/P_6_3/same_color_support_rank_15/SameColorSupportData.lean) has exactly 13,800 three-vector witnesses. Each has an actual basis list, thirteen original plane indices, thirteen two-by-three field embedding matrices, and an assigned support lower bound. The new certificate selects 1,510 of these original indices as source representatives. It supplies a transport and a three-by-three inclusion matrix for every original target index, including source indices themselves. The source indices refer directly to the immutable original witnesses; copied numerical records are retained only for auditing.

## Establishing a selected source bound

Fix a selected original source list \(S=(s_0,s_1,s_2)\). For each member \(t\in\{0,\ldots,12\}\), its original plane index identifies a pair \(E_t=(e_{t,0},e_{t,1})\). The required actual field identities are
\[
e_{t,a}=\sum_{b=0}^2 D_S(t,a,b)s_b
\qquad(a=0,1).
\]
These are thirteen times twelve input-coordinate equations for each selected source. They show that the source's embedded plane lists are exactly the corresponding original plane lists; no basis classification or span inference is needed.

Each indexed original plane has the support bound \(b_t=\max(8,q_t)\), obtained through the [separate representative-plane cover](../plane_support_orbit_cover/proof.md) once its finite obligations are closed. The source's actual embedding family equals the canonical thirteen-plane coordinate family, in the original order, through the [D-family alignment](../d_family_activity_alignment/proof.md). Consequently it has activity cap twelve, including the zero coordinate functional. The [checked averaging theorem](../../../lean/P_6_3/compact_support_averaging_lower_bound/Averaging.lean) gives
\[
\sum_{t=0}^{12}|\operatorname{supp}_\alpha(E_t)|
\le12\,|\operatorname{supp}_\alpha(S)|.
\]
If the separately checked integer threshold is
\[
12(L_S-1)<\sum_{t=0}^{12}b_t,
\]
then \(|\operatorname{supp}_\alpha(S)|\ge L_S\): otherwise the support integer is at most \(L_S-1\), contradicting the two displayed inequalities. This proof applies to every exact ordinary length-fourteen formula. Independence of the three vectors is not a premise of the averaging implication.

The selected source lower bounds are distributed as follows:

| Lower bound | Selected original sources |
|---|---:|
| 9 | 5 |
| 10 | 29 |
| 11 | 209 |
| 12 | 1,267 |

Only these 1,510 sources need their thirteen original plane embeddings and sum thresholds verified along this replacement route. Their embedding equations contain 235,560 actual field entries. The plane bounds remain separate proved premises; neither the discovery routine nor an external elimination algorithm supplies them.

## Transferring the source bound to every original target

Let \(T=(t_0,t_1,t_2)\) be an arbitrary original target list. Its new record supplies a selected source \(S\), one of the same forty-eight actual input/output transforms, and a field matrix \(W\). Write \(P\) for the six-by-six input matrix, \(Q\) for the eleven-by-eleven output matrix, and \(J\) for its compensated output inverse. The required transport identities are
\[
(Pa)(Pb)=Q(ab),\qquad JQ=I_{11}.
\]
The [checked formula transport](../../../lean/P_6_3/compact_support_averaging_lower_bound/Transport.lean) precomposes the independent first and second covectors by \(P\) and applies \(J\) to outputs. It preserves the actual full product and gives support at least \(L_S\) on the image list \(PS\) in the original formula.

The target inclusion is exactly
\[
Ps_a=\sum_{b=0}^{2}W_{a,b}t_b
\qquad(a=0,1,2).
\]
This direction matters. A covector vanishing on the three target vectors vanishes on their displayed linear combinations. Therefore
\[
|\operatorname{supp}_\alpha(PS)|
\le |\operatorname{supp}_\alpha(T)|.
\]
Finally the required integer comparison \(L_T\le L_S\), between the actual original assigned lower bounds, gives target support at least \(L_T\). These are the [generic transported-inclusion implications](../plane_support_transport_cover/proof.md) with three-vector source and target lists. Invertibility of \(W\), a complete orbit catalog, and correctness of a row-reduction procedure are unnecessary.

Every target has eighteen actual inclusion entry equations. The new domain is exactly `Fin 13800`, so all 248,400 field entries and all 13,800 lower-bound comparisons must be covered. The representative table has type `Fin 1510 → Fin 13800`; the original source and target records are retrieved using these bounded indices. Cover records have a `Fin 1510` representative index, a `Fin 48` transport index, and a genuine three-by-three \(\mathbb F_3\) matrix decoded in row-major order.

## Binding and scope of verification

Native checks and a separate saved-data reload audit verify every original source index, each source's thirteen plane indices and actual embedding equations, its canonical D-family words and integer threshold, every target's actual inclusion and lower comparison, and all original hashes. The reload audit uses no orbit discovery or row reduction. It also compares the typed original-index and cover arrays with the saved numerical records. These checks are evidence for the new export; formal conclusions still require Lean proofs of the actual field interfaces over the exact original domains.

The immutable same-color numerical data are bound to SHA-256 `7faf39ea81b1db19a9a6db99e4963cf7f7ae1e77c8379551f612243090c385c4`; their typed original source is bound to `d31234678ee2c82a5f10567ca34c498f6599af5950dfe32474e00d7912bdf3b6`. The separate plane-cover numerical data used by this route are bound to `5b55f6fd900f0ae91eb4e9cd157886af29920effcf23f4b0828275f4e8d216b3`. The new three-cover numerical export is bound to `81695b2fb7a16e49aba084f705cf2cb28578d956a5b58f4acb2b71b74ab047d8`, and its initial typed scratch source with the original-index API to `91f3278f352a938682941500187730e1990ae89cb2c46b1d7ccb412bdcef4b3e`. Public promotion requires a fresh binding for the promoted source and object.

The conclusion is the assigned support lower bound for every original three-vector list. It does not assert that all unused target plane-reference embeddings or target averaging thresholds were separately kernel-checked: their target support is inherited from selected sources and the explicit transport inclusions. The original target tables remain in place and provide the same basis/lower interface to later four-space averaging. Its four-space embeddings, activity caps, pair containments, and any eventual factor-class capacity argument retain their own independent verification obligations.
