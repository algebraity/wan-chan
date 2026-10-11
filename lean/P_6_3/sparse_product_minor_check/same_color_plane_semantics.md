# SameColorPlaneNatCheck semantics

Status: complete conditional helper kernel checked in scratch, promoted byte
for byte. Source/object/command provenance and public rebuild status are
recorded in [same_color_plane_verification.json](same_color_plane_verification.json). This generic result approves no search packet and
asserts no complete finite dataset or new tensor rank bound.

[SameColorPlaneNatCheck.lean](SameColorPlaneNatCheck.lean) uses the actual full polynomial product over F3,
with six independent coordinates per input and all eleven output coordinates.

`sameColorCompactPlane` copies every original witness field,
including both actual input vectors, q, selected rows and columns, output
minor inverse, input rows, and input inverse. No original export or binding
is edited. `SameColorPlaneNatValid` uses the compact natural-residue checker
on that explicit structure. Its soundness lemma proves original actual
plane validity, and `same_color_plane_bound` derives support at least max(8,q)
on the original two-vector list for every exact ordinary formula length,
with independently chosen factors, zero terms and repeated terms allowed.
No finite plane table is asserted by this conditional helper. Explicit
transported support cover proofs may instead establish the assigned target
support without asserting each unused target inverse identity.

All printed theorem dependency lists contain only `propext`,
`Classical.choice`, and `Quot.sound`; no native computation axiom or new axiom
is used. Matching full analytic proof:
[proof.md](../../../proofs/P_6_3/sparse_product_minor_check/proof.md).
