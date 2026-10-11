# PlaneTransportCover semantics

Status: complete conditional helper kernel checked in scratch, promoted byte
for byte. Source/object/command provenance and public rebuild status are
recorded in [verification.json](verification.json). This generic result approves no search packet and
asserts no complete finite dataset or new tensor rank bound.

[PlaneTransportCover.lean](PlaneTransportCover.lean) uses the actual full polynomial product over F3,
with six independent coordinates per input and all eleven output coordinates.

`transported_included_lower` starts from the frozen actual
full-polynomial transport identity and left output compensation identity.
It transports a source-list support bound to its actual input image, rewrites
that image using the supplied actual coefficient identities, and applies
`combination_support_le` to conclude the target-list support bound.
`transported_included_weaker_lower` also accepts an explicit numerical lower
bound comparison. The source image must be included in the target list in
this direction; no reverse inclusion, inverse embedding, or orbit catalog
completeness is a premise. Both statements quantify all exact ordinary
length14 formulas with independent first and second factors. Every finite
representative, transport, target binding, inclusion and lower comparison
remains a separate proof obligation.

All printed theorem dependency lists contain only `propext`,
`Classical.choice`, and `Quot.sound`; no native computation axiom or new axiom
is used. Matching full analytic proof:
[proof.md](../../../proofs/P_6_3/plane_support_transport_cover/proof.md).
