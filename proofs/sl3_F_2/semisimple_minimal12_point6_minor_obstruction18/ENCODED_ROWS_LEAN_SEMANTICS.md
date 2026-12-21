# Packed Boolean coefficient-row semantics: Lean verification

`EncodedRows.lean` generates each of the256 source coefficient rows as a300-bit Boolean mask. A bit at the original slot/left-coordinate/right-coordinate position is the AND of the selected four-coordinate profile bit, the full original left basis bit and the full original right basis bit. The full source array uses the proved4x8x8 row-index bijection. Right-hand sides are the corresponding bits of a supplied packed256-coefficient target.

The kernel proof identifies every packed bit with the exact F2 scalar coefficient in the full physical coefficient source equation. It then proves `FullRowsGood` for every possible literal profile family, full five-vector basis family and target bits. Thus each later static case can establish its source rows by packed equality, sharing this generic semantic proof instead of rechecking all256x300 field products separately. All eight physical opposite coordinates remain present.

The new source imports the frozen original300-coordinate full-factor/source-row proof. Its fresh isolated run `2026-10-16T08:54:55.458921+00:00` to `2026-10-16T08:54:58.890681+00:00` passed in 3.431765 seconds, rebuilding one source and checking six exact public gates. Five gates have standard logical axioms only; the generic list lookup identity uses propext alone. No new native or rank-certificate premise occurs. Frozen receipt SHA256: `0a8904985bc988ab2266216519e7eadb7bfd7274894a5c0da6f8e0727d2cc610`.

Actual target matching, finite case exports, selected-profile normalization/count cover, static minor chains, whole SEM12 point-six exclusion and global rank remain separate obligations. The theorem asserts source-generation semantics rather than satisfiability. No solver or production state was changed, and no extension-field rank bound is claimed.

Reproduce with `python code/sl3_F_2/verify_sem12_encoded_source_rows_lean.py --output .work/agent3/CHOOSE_FRESH_DIRECTORY --result results/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/CHOOSE_FRESH_RECEIPT.json --cpu 56`. Preserve all frozen bytes.
