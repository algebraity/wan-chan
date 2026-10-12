# Exact loaded object versions in the 320-case checkpoint

The [original 320-case compilation audit](../../../results/P_6_2/output_graph_branch_cover_verification/grouped_rows_kernel_000320.json)
records 2,638 unique frozen project imports for its five accepted grouped
proofs. The separate [2,643-module recursive closure audit](../../../results/P_6_2/output_graph_branch_cover_verification/grouped_rows_formal_000320.json)
authenticates accepted source/object pairs for the complete current dependency
closure. Four selected object hashes in the latter differ from the historical
object hashes actually loaded by the grouped compilations. Their public
source hashes agree; this alone does not assert equality of their object bytes.

The [additive exact loaded-version audit](../../../results/P_6_2/output_graph_branch_cover_verification/grouped_rows_loaded_versions_000320.json)
authenticates all 2,638 versions in the original frozen input union. For 2,634
modules, the exact source/object pair agrees with the accepted recursive
closure. For the remaining four modules it authenticates their original
successful compiler records and rehashes the retained original objects,
checked sources and identical public source bytes:

- `ConcreteNumeric`, from the preserved original pilot compilation;
- `SpanPoolChunks`, from the preserved concrete-mask compilation;
- `RepresentativeSmallPart000` and `RepresentativeSmallPart002`, from their
  preserved successful representative acceptance compilations.

The supplement records both the historical loaded and separately selected
object hashes. It performs provenance authentication without compiling new
mathematical declarations. The original proof and closure audits remain
unchanged, and their distinct scopes remain explicit. Historical private
source addresses are matched to public module paths by identical source
bytes; this normalization changes neither the Lean declarations nor the
loaded object commitments.

This supplement closes the object-version provenance distinction for the
320-case checkpoint. It does not extend that checkpoint's mathematical case
coverage or establish an exact tensor rank.
