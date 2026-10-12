# Concrete code-cover integration

The [complete import audit](concrete_finite_integration_formal_verification.json)
checks 2,035 Lean source and object records: three fresh compilations and
2,032 authenticated compilations. The per-record reuse fields identify the
successful producer audit and exact copied object for each reused source.
Every accepted source matches its recorded hash; all reported proof axioms
are standard Lean logical axioms.

The 49 coordinate-map sources reuse the objects from the
[normalized coordinate audit](../output_graph_raw_syndrome_cover_verification/coordinate_maps_normalized_verification.json).
The [transport and evaluator closure](transport_swap_formal_verification.json)
contains fresh compilations of those same source bytes with different
serialized object hashes. Both successful object versions remain recorded;
this integration audit identifies the version it actually imports.

The fresh sources are the generic hierarchical stream assembly, the exact
adjacent-list evaluator, and the
[concrete fixed-field constructor](../../../lean/P_6_2/final_code_cover_composition/ConcreteFiniteFields.lean).
The [semantic explanation](../../../lean/P_6_2/final_code_cover_composition/concrete_finite_fields_semantics.md)
identifies the actual getters and index conventions used by that constructor.

The constructor closes the heavy-shape, coordinate-map, direct-transport,
representative, address, and natural-weight fields. Its remaining inputs
are precisely complete raw-stream acceptance and exclusion of all 2,431
saved-weight graphs. This audit does not assert either input or an
unconditional rank conclusion.
