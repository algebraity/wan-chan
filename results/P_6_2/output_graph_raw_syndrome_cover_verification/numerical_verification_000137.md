# Partial raw census numerical acceptance

[The scoped audit](numerical_verification_000137.json) authenticates 274 Lean source/object records: 137 literal data modules and their 137 numerical acceptance modules. They check 1,114,343 of the 2,731,613 raw singleton choices in the [complete census certificate](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/proof.md).

| Family | Accepted parts | Actual records |
| --- | --- | ---: |
| 0 | 0–79 | 655,360 |
| 1 | 0–55 | 458,752 |
| 13 | 0 | 231 |

Every exported `rawFrameFFBlockBBBB_checked` theorem concludes the original `blockCheck` predicate in [Checks.lean](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/Checks.lean). Its record checks certify either the saved coordinate transport to an actual normalized singleton set, a true forbidden triple sum, or seventeen distinct actual zero-syndrome triples. The acceptance modules also prove each literal block's exact size and the adjacent strict-order comparisons, including comparisons across consecutive blocks in the same stream. The [family-13 module](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/Frame13Part000Acceptance.lean) checks the actual final partial block of 231 records.

Some numerical modules evaluate an equivalent swap and adjacent-list predicate. [WordSwapAccepted.lean](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/WordSwapAccepted.lean) and [AdjacentListEvaluation.lean](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/AdjacentListEvaluation.lean) prove equality with the original predicate before exporting the original `blockCheck` conclusion. This changes evaluation only. The literal records, rejection witnesses, target sets and order conditions are unchanged.

Each published source is byte-identical to the source accepted by its recorded ordinary Lean kernel command. The audit preserves the exact first-consumed source/object version and records successful compilation, unchanged source bytes, object digest, Lean version and mathlib revision. It allows only the standard logical axioms. This is a partial numerical scope, not a complete import-closure audit or a proof of exhaustive acceptance for all fourteen frames. The complete `AcceptedFrame` assembly and the unconditional rank conclusion require their separate certificates.
