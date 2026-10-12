# Coordinate-map leaves cover the original bounded getters

For each of the fourteen literal frames, every saved coordinate-map array has an accepted `coordinateMapCheck` leaf. These leaves use the exact literal frame and map values. The final composition instead asks for the original getter expression `(getRawFrame f).coordinateMaps[i]!`, with `f < 14` and `i` below that frame's actual array size.

Fix a family. Its literal map count is respectively
`120, 24, 12, 12, 24, 12, 120, 24, 6, 24, 6, 4, 6, 4`.
An exhaustive bounded index dispatch chooses the leaf at the same index. At that constant family and index, the original frame and array getter reduce to the exact frame and map values in the accepted leaf. Definitional equality therefore gives the original predicate, with no change to its inverse identities, heavy-multiplicity checks or marked-point check. The actual frame-size reduction authenticates the index bound used by this dispatch.

A second bounded dispatch chooses the same family among all fourteen. Its conclusion is exactly the universally quantified original-getter predicate required by `Certificate.mapsAccepted` in the [final composition](../../../lean/P_6_2/final_code_cover_composition/Complete.lean). It covers all 398 maps. No out-of-range getter is used, no coordinate map is omitted, and no native map-acceptance premise is introduced. This component establishes actual invertible coordinate maps preserving the frame's heavy multiplicities and marked point through the separately checked [soundness theorem](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/CoordinateMaps.lean). Exhaustive raw-domain acceptance and the rest of the final certificate remain separate obligations.
