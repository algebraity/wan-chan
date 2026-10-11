# Actual C-family activity alignment

Status: additional literal alignment data. Elaboration and every concrete
field identity are separate obligations in
[c_alignment_verification.json](c_alignment_verification.json).

[CFamilyAlignment.lean](CFamilyAlignment.lean) retains all492 exact natural
coefficient records, each decoding40 actual three-by-three matrices W.
The new public scaffold replaces only the nested Fin492 literal vector by an
ordered492-entry array and one bounded accessor. Exact payload comparison
is recorded; all field decoders and coefficient words remain unchanged.
The unused generic row-activity lemma retains its explicit field hypothesis.

For each original seed and every original local member, the finite proof
must establish actual `C[s,h] = W[s,h] * CompactSupportData.kernels4[h]`.
Every member index is retained identically; no permutation, inverse of W or
RREF premise is needed. The frozen row-inclusion activity theorem then
transfers the one kernel-checked canonical cap39 to each original C family.
The decoded alignment kernel list does not replace canonical kernels4 in
the actual finite predicate. No averaging threshold or seed lower bound is
established by literal data alone.

The complete matching proof is
[proof.md](../../../proofs/P_6_3/same_color_support_rank_15/proof.md),
with the generic inclusion argument in
[ActivityTransfer.lean](../activity_cap_transfer/ActivityTransfer.lean).
