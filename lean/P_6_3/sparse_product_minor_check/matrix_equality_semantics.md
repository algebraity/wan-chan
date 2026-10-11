# NatMatrixEquality semantics

Status: complete conditional helper kernel checked in scratch, promoted byte
for byte. Source/object/command provenance and public rebuild status are
recorded in [matrix_equality_verification.json](matrix_equality_verification.json). This generic result approves no search packet and
asserts no complete finite dataset or new tensor rank bound.

[NatMatrixEquality.lean](NatMatrixEquality.lean) uses the actual full polynomial product over F3,
with six independent coordinates per input and all eleven output coordinates.

`NatProductEqual` checks every residue of A*B against C, and
`NatProductsEqual` checks A*B against C*D with independently sized intermediate
indices. The soundness lemmas cast the exact natural dot-product residues to
F3 and recover each original field matrix from its canonical representative.
They conclude the original matrix equality in precisely the supplied order.
All field values, including two, are retained. This is the conditional bridge
for original C/D embeddings and explicit transported-plane inclusions;
those numerical identities must still be proved separately.

All printed theorem dependency lists contain only `propext`,
`Classical.choice`, and `Quot.sound`; no native computation axiom or new axiom
is used. Matching full analytic proof:
[proof.md](../../../proofs/P_6_3/sparse_product_minor_check/proof.md).
