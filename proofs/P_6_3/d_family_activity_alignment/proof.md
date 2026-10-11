# One canonical thirteen-plane family supplies every D-family activity cap

Status: complete analytic proof with native coefficient checks and an independent saved-data reload audit. The new alignment's Lean scope and field-function equality checks remain pending. No search packet or new rank conclusion is approved by this document. The original compact and same-color sources are unchanged.

For each original index \(h\in\{0,\ldots,13799\}\), let
\[
D_h(t,a,b)=\texttt{(SameColorSupportData.threes h).embeddings t a b},
\]
where \(0\le t<13\), \(0\le a<2\), and \(0\le b<3\). These are actual \(\mathbb F_3\) coefficients for the thirteen two-vector lists inside the original three-vector list. The original field-valued definitions are in [SameColorSupportData](../../../lean/P_6_3/same_color_support_rank_15/SameColorSupportData.lean). Let
\[
K(t,a,b)=\texttt{CompactSupportData.kernels3 t a b}
\]
be the thirteen canonical coordinate-plane lists in [CompactSupportData](../../../lean/P_6_3/compact_support_averaging_lower_bound/CompactSupportData.lean).

For each original family the new certificate provides a permutation \(\pi_h\) of the thirteen member indices and its inverse, with both inverse laws. Its exact field identity is
\[
D_h(t,a,b)=K(\pi_h(t),a,b)
\]
for every one of the indicated original indices and coordinates. In this export the unique permutation is the identity, used for all 13,800 original family indices. Thus the original matrices are literally the canonical matrices in the original order. Neither row inclusion nor a change of basis is required.

To see how the identity gives the desired activity cap, fix any coordinate functional \(\ell=(\ell_0,\ell_1,\ell_2)\in\mathbb F_3^3\). A member \(t\) is active precisely when
\[
\exists a\in\{0,1\}:\quad
\sum_{b=0}^{2}D_h(t,a,b)\ell_b\ne0.
\]
By the field identity this is exactly activity of the canonical member \(\pi_h(t)\). A permutation preserves the number of active members, so the two families have equal activity counts. The [checked canonical theorem](../../../lean/P_6_3/compact_support_averaging_lower_bound/CanonicalKernel3Activity.lean) proves
\[
\operatorname{activityCount}(K,\ell)
\le12\begin{cases}
1&\text{if some }\ell_b\ne0,\\
0&\text{otherwise}.
\end{cases}
\]
Consequently every original \(D_h\) has the exact `ActivityCap` bound twelve. The zero functional is included: it activates no member. There is no assumption that an actual first covector has a nonzero restriction to the three-space.

The activity cap implies the required averaging statement for any ordinary formula's first covectors. Given any explicit three-vector list \(E\), a term's evaluations on that list form a functional \(\ell_b=\alpha_s(E_b)\). The term can be active on at most twelve of the thirteen embedded plane lists if it is active on \(E\), and on none if it vanishes on \(E\). Summing over terms gives
\[
\sum_{t=0}^{12}\left|\operatorname{supp}_\alpha
\left(\sum_bD_h(t,0,b)E_b,
      \sum_bD_h(t,1,b)E_b\right)\right|
\le12\,|\operatorname{supp}_\alpha(E)|.
\]
This is precisely the [generic field averaging interface](../../../lean/P_6_3/compact_support_averaging_lower_bound/Averaging.lean). The coordinate argument does not require independence of the vectors in \(E\), equal first and second covectors, or an ambient subspace classification.

The exact numerical binding is particularly small. The thirteen canonical two-by-three matrix words, with row-major base-three decoding, are

```text
246, 244, 250, 247, 82, 568, 325, 100, 586, 343, 91, 577, 334
```

Every original `makeThree` constructor has the same third argument

```text
7542320445675980234044384206710163585
```

That argument is the concatenation of the thirteen canonical six-digit words: its digit at position \(6t+3a+b\) is the corresponding matrix entry. The original `makeThree` definition decodes it using `fieldCube 13 2 3`, whereas `kernels3` decodes each listed word using `fieldMatrix 2 3`. Comparing these actual functions proves the displayed field identity. Equality of retained natural-number words alone is insufficient unless it is connected to those original field-valued definitions.

The additional alignment data have one forward/inverse permutation entry and a constant selector with domain `Fin 13800`. Their saved numerical selector arrays nevertheless bind every original index in order. The native check and the independent reload audit verify all 1,076,400 actual coordinate equalities, both permutation inverse laws, every original constructor's third argument, and the exact field decoding of the canonical words. The reload audit imports no discovery generator and performs no row reduction.

The immutable original numerical export is bound to SHA-256 `7faf39ea81b1db19a9a6db99e4963cf7f7ae1e77c8379551f612243090c385c4`; its original typed source is bound to `d31234678ee2c82a5f10567ca34c498f6599af5950dfe32474e00d7912bdf3b6`. The new numerical alignment export is bound to `9675459fdadb42a3977d027d410dd0e5a276c5b2461df8f201421a5bf10c64f5`, and its initial typed scratch source to `5c71a5067149465face246464671b8f1e262ed8cd723fdb2104a909fe3158e53`. A promoted module requires its own fresh source/object binding.

Formal verification must establish the original field family equality for every `Fin 13800` index, the actual permutation inverse laws, and the reindexing of activity counts before applying the existing canonical cap. An efficient scope proof may show that the original `threeArray` mapped to its embeddings is a length-13,800 repeated array of the common decoded field family, then project each bounded index and compare that family to `kernels3` once. Such a proof still refers to the original array and actual field functions. The resulting theorem replaces repeated activity checks; it does not prove the separate plane-bound, embedding-containment, or lower-rank obligations used elsewhere in the larger finite certificate.
