# Explicit representative planes cover all retained plane-support bounds

Status: complete analytic proof with native finite checks and a separate reload audit. Lean verification of the new literal cover is pending. This document does not approve a search packet or assert a new tensor rank. The original compact and same-color data remain unchanged.

The object is ordinary full polynomial multiplication
\[
\mathbb F_3[x]_{<6}\times\mathbb F_3[x]_{<6}
\longrightarrow\mathbb F_3[x]_{<11}.
\]
The six input coordinates are degrees 0 through 5; the eleven output coordinates are degrees 0 through 10. An exact length-fourteen formula consists of independent first covectors \(\alpha_s\), second covectors \(\beta_s\), and output vectors \(c_s\), with
\[
ab=\sum_{s=0}^{13}\alpha_s(a)\beta_s(b)c_s
\]
for all input polynomials. No equality between the two input covectors is assumed. The [polynomial semantics](../../../lean/P_6_3/encoding_semantics/Polynomial.lean) identifies this coefficient formula with actual polynomial multiplication.

For a list of input vectors \(E\), define \(\operatorname{supp}_\alpha(E)\) to be the set of positions whose first covector is nonzero on at least one listed vector. Its size is the [checked support count](../../../lean/P_6_3/compact_support_averaging_lower_bound/Support.lean). Adding vectors from the span of a list cannot increase support beyond that list: a covector vanishing on the list vanishes on every linear combination of it.

## A representative's actual minors give its bound

Each representative is a pair \(S=(s_0,s_1)\) of actual six-coordinate field vectors. Its input witness is a two-by-two coordinate matrix
\[
A_{i,j}=(s_j)_{r_i}
\]
with an explicit left inverse \(L A=I_2\). Thus the map \((z_0,z_1)\mapsto z_0s_0+z_1s_1\) is injective. In particular, the four projective directions
\[
s_0,\qquad s_1,\qquad s_0+s_1,\qquad s_0+2s_1
\]
are nonzero. Multiplication by any nonzero polynomial is injective on the six-dimensional second-input space, so each direction activates at least six terms of any exact formula. A nonzero linear functional on a two-dimensional plane is nonzero on exactly three of its four projective directions; a zero functional activates none. Summing the four direction inequalities gives
\[
24\le3\,|\operatorname{supp}_\alpha(S)|,
\]
and hence support at least eight. This is the [checked plane-eight argument](../../../lean/P_6_3/compact_support_averaging_lower_bound/Planes.lean), including zero restricted covectors.

The representative also has an actual output-product minor. Form the eleven-by-twelve matrix \(M_S\) whose column \(6a+j\) is the full polynomial product \(s_a x^j\), for \(a\in\{0,1\}\) and \(0\le j<6\). Its entries are
\[
(M_S)_{k,6a+j}=
\begin{cases}
(s_a)_{k-j}&0\le k-j<6,\\
0&\text{otherwise}.
\end{cases}
\]
The supplied \(q\)-by-\(q\) submatrix \(B\) and explicit inverse \(J\) satisfy \(BJ=I_q\). Therefore the matrix rank is at least \(q\). Restricting an ordinary formula to the first plane expresses all twelve product columns through the output vectors of its active first terms, so the matrix rank is at most the number of these terms. Consequently
\[
\max(8,q)\le |\operatorname{supp}_\alpha(S)|.
\]
The precise finite field obligations and the generic implication are [CompactPlaneValid and compact_plane_bound](../../../lean/P_6_3/compact_support_averaging_lower_bound/FiniteInterfaces.lean). A numerical rank found by an external elimination routine is not needed: the actual inverse identities prove the bound.

## Correct direction of transport and inclusion

Let \(P\) be an actual six-by-six input matrix, \(Q\) an actual eleven-by-eleven output matrix, and \(R\) an output left inverse. The required field identities are
\[
(Pa)(Pb)=Q(ab),\qquad RQ=I_{11}.
\]
Their basis-coordinate scope is all \(6\cdot6\cdot11=396\) actual product coefficients for each matrix pair. The [checked transport proof](../../../lean/P_6_3/compact_support_averaging_lower_bound/Transport.lean) upgrades these identities to all inputs by bilinearity. Applied to an exact formula, it replaces its factors by
\[
\alpha'_s=\alpha_s\circ P,\qquad
\beta'_s=\beta_s\circ P,\qquad c'_s=Rc_s.
\]
This remains an exact ordinary formula. Its first support on \(S\) equals the original formula's first support on the explicit image pair \(PS\). Thus a universal representative bound \(b\) gives original support at least \(b\) on \(PS\).

For each target pair \(E=(e_0,e_1)\), the new record supplies a representative, one of the original forty-eight actual transports, and a two-by-two field matrix \(W\). Its checked inclusion is specifically
\[
Ps_a=\sum_{j=0}^1 W_{a,j}e_j
\qquad (a=0,1).
\]
These are twelve actual field entry equations per target. If the original covector vanishes on both target vectors, it vanishes on each displayed image vector. Hence
\[
|\operatorname{supp}_\alpha(PS)|
\le|\operatorname{supp}_\alpha(E)|.
\]
Combining the source bound, transport, inclusion, and the separately checked numerical inequality
\[
\max(8,q_{\rm target})\le\max(8,q_{\rm source})
\]
proves the assigned target bound. The [generic transported-inclusion proof](../plane_support_transport_cover/proof.md) gives this exact direction. It requires neither invertibility of \(W\) nor any theorem that the discovery routine enumerates group orbits correctly.

## Exact finite scope and verification obligations

The separate export has 526 representative pairs, with selected minor sizes distributed as follows:

| Minor size | Representatives |
|---|---:|
| 7 | 14 |
| 8 | 21 |
| 9 | 57 |
| 10 | 138 |
| 11 | 296 |

Its target arrays have the exact original domains `Fin 946` for [CompactSupportData.planes](../../../lean/P_6_3/compact_support_averaging_lower_bound/CompactSupportData.lean) and `Fin 10706` for [SameColorSupportData.planes](../../../lean/P_6_3/same_color_support_rank_15/SameColorSupportData.lean). They cover all 11,652 original entries, including entries that describe the same ambient plane. No deduplication of these quantified domains is inferred. The new inclusion equations contain 139,824 field entries in total. The representative index has domain `Fin 526`; each transport index has domain `Fin 48`.

The additional data use the same base-three field decoding and `makePlane` constructor as the original compact source. Their cover matrices are decoded in row-major order. A separate reload audit checks every saved numerical code against the typed literal export, the representative minors against actual products, all target indices in their original order, every field containment entry, every numerical bound comparison, and the original source hashes. That audit uses no orbit discovery or row reduction. Native checks are evidence for the export, while the eventual Lean finite declarations must prove the actual field interfaces.

The original compact numerical certificate is bound to SHA-256 `8cf2999bd7459649795da92de0c86326f5f98e0dabba8f87844bbbc0a2cca6d7`; the original same-color numerical export is bound to `7faf39ea81b1db19a9a6db99e4963cf7f7ae1e77c8379551f612243090c385c4`. The new numerical export is bound to `5b55f6fd900f0ae91eb4e9cd157886af29920effcf23f4b0828275f4e8d216b3`, and its typed scratch source with bounded array accessors to `15154cc175c53c7f35b9b7e33a2757b4e76dca4a6bd271c513dd644540ba3ecd`. Public promotion may change a typed source's import path or module name; its fresh public audit must bind the promoted file separately.

The required formal closure consists of all representative input and output inverse identities, the actual forty-eight product transports and compensated output inverses, every target inclusion and dominance comparison, and complete coverage of both exact target domains. The conclusion is an inherited support theorem for every retained plane. It does not claim that the unused original target minor inverses were independently kernel-checked by this replacement route. Once the inherited support bounds are established, later averaging proofs may consume the same original plane-bound interface without changing the original data or relying on a native orbit catalog.
