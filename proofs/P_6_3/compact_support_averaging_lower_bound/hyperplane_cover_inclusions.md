# Explicit source-image inclusions for all original hyperplane rows

Status: native field checks and an independent saved-data audit passed. Lean verification of the new inclusion data and resulting hyperplane support theorems remains pending. The original compact cover, point list, kernel lists, seeds and transforms are unchanged. This note approves no packet or rank conclusion.

Use actual ordinary full polynomial multiplication over F3 with six input coordinates and eleven output coordinates, as in the [complete compact argument](proof.md). For each original index `i : Fin 364`, retain exactly the original `CompactSupportData.cover i`. Let its selected four-vector seed be \(S_i\), its input/output matrices be \(P_i,Q_i\), and its assigned lower bound be \(b_i\). Let \(K_i\) be the five-vector list `CompactSupportData.kernels6 i`, and \(h_i\) the actual coordinate row `CompactSupportData.projective6 i`.

The additional field data supply a four-by-five matrix \(W_i\) with
\[
P_i(S_{i,a})=\sum_{j=0}^{4}(W_i)_{a,j}K_{i,j}
\qquad (a=0,1,2,3).
\]
These are twenty-four actual input-coordinate identities per row. They have been checked for every one of the original 364 indices, giving 8,736 field equations. No group-orbit or row-reduction completeness assertion is used.

Suppose the separately verified source seed theorem gives support at least \(L_i\) for every exact ordinary length-fourteen formula. The actual compensated product transport gives support at least \(L_i\) on the image list \(P_iS_i\) in the original formula. By the displayed inclusion, a covector vanishing on all five target vectors also vanishes on all four image vectors. Thus image support is at most target support. If the separately verified numeric comparisons are
\[
L_i\ge b_i\ge
\begin{cases}
12&\text{if the original row word is }1,243,364,\text{ or }455,\\
13&\text{otherwise},
\end{cases}
\]
then support on \(K_i\) has exactly the lower bound required by the compact hyperplane argument. This is the [checked generic transported-inclusion implication](../../../lean/P_6_3/plane_support_transport_cover/PlaneTransportCover.lean), with source dimension four and target dimension five. The source seed bounds, actual product transports and output left inverses retain their own verification obligations.

The required field annihilation \(h_i(K_{i,j})=0\) is also explicitly checked for all five target vectors of every row. Therefore any formula position whose first covector equals the actual normalized row \(h_i\) is inactive on \(K_i\). At length fourteen, support twelve gives multiplicity at most two for each of the four evaluation rows, and support thirteen gives multiplicity at most one for every other row. These conclusions only need the support bound and annihilation of the explicit target list. A separate theorem that this list spans the full kernel is unnecessary for this part of the obstruction. No symmetry between independent first and second factors is assumed.

The original numerical compact certificate lists hyperplane records in increasing integer-word order. Its immutable typed source uses a different coordinate enumeration for `Fin 364`, with the first difference at index five (typed word 12, numerical-list word 10). The new export preserves the actual original typed order and matches each numerical record by its unique row word. Every record retains both indices, the same original seed/transport choices, the same assigned lower bound, the original kernel word, and the new inclusion matrix. The mapping between the two orders is checked to be a bijection; no array order is silently identified with the other.

The new typed namespace is `TanukiP63.CompactHyperplaneCoverData`. Its embedding words are decoded by the original `CompactSupportData.fieldMatrix 4 5`, and its index has exactly the original `Fin 364` domain. The required-lower predicate uses the four original integer row words listed above. The native check and independent reload audit verify the original choices, actual source basis words, actual target kernel words, every inclusion entry, every target and image annihilation, every lower comparison, both index orders and the complete typed word-array payload.

The original compact numerical source is bound to SHA-256 `8cf2999bd7459649795da92de0c86326f5f98e0dabba8f87844bbbc0a2cca6d7`, and its typed source to `a379ec1f53690b91cf346d7e8440d71722f8e5e7167c6189999cf145fd8d12ef`. The new numerical inclusion export is bound to `8b22dcfe4a7ee7fed6d6d01bf784956a286b2be16bf6a8f69ee7ac933c0264e5`, and its initial typed scratch source to `0928f58249c3c027aa0cf9ea9c1f38650066ccf7448e8b0c410337d8ff02fcd1`. Public promotion requires a fresh binding of the promoted source and object. The final support theorem must still prove the actual field interfaces and full original index scope; literal data definitions and native checks alone do not establish it.
