# Actual representative code semantics

`BinaryMaps.lean` interprets packed binary matrices as actual linear maps. `RepresentativeSoundness.lean` proves the saved identity minors inject the generator and the saved domain inverse is a genuine GL8 inverse; the checked H-G equations vanish on the actual kernel generator. Every saved ordered weight equals naturalWeight of the actual G∘D codeword. `RepresentativePayload.lean` is an equivalent way to check the256 literal ordered point/weight pairs, with exact lengths preventing truncation.

`RepresentativeComplete.lean` joins those true weights to a checked case's weight getter. Only the equality of the actual case weight function with the saved representative weights is required; profile row and original-point metadata are not additional logical premises. The theorem retains the complete representative-check and no-embedding hypotheses.

`SlotModels.lean` carries the full labelled model through one common permutation of the same13positions. It preserves every labelled lower bound and the exact kernel.
