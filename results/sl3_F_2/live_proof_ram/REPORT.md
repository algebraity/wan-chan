# Retained future proof streams and checker controls

The certified ordinary rank remains **18–19**. The two current full searches
are unchanged. The new [driver](../../../code/sl3_F_2/tensor_rank_search_ram.py)
retains future incremental streams in compressed anonymous RAM, authenticates
original clauses, and normalizes a checked negative stream to positive LRAT
against the exact final static CNF. [The strict checker](../../../code/sl3_F_2/check_positive_lrat.cpp)
requires an actual propagation conflict for each derived empty clause. The
[controls](verification.json) test interleaved axioms, restoration, reused IDs,
unauthorized clauses, false refutations, SAT decoding and RAM limits.

A measured flaw in the legacy lrat-check accepts false empty-clause additions
on a satisfiable input. [Independent source/binary review](../../../proofs/sl3_F_2/live_proof_ram/INDEPENDENT_CHECKER_REVIEW.md)
confirms it. The strict live and static checkers reject the controls. The
[Lean rejection theorem](../../../lean/sl3_F_2/live_proof_ram/README.md)
uses only the three standard axioms; root's
[fresh parent compile](../triangle_free_min6_residual18/parent_audit.json)
passes. All three retained classification histories also pass
[strict positive-LRAT replay](classification_strict_audit.json). This finding
does not replace or invalidate the existing independent Lean lower18 replay.
Legacy acceptance alone is insufficient evidence for a new refutation.

The finalized negative driver control uses one term, 8,040
variables and 26,527 clauses. Its solver started at
2026-10-14T19:04:07.807696+00:00 and stopped at 2026-10-14T19:04:07.942205+00:00, elapsed
0.129 seconds. The exact final CNF and normalized certificate
passed [strict replay](negative_driver_control_v2/retained_proof.json) and
[Lean replay](negative_driver_control_v2/lean_verification.json). The formal
encoder emits byte-identical DIMACS. Native replay adds exactly one explicit
control premise, while production9 retains its original 124-axiom set.
The test history was released after [parent review](negative_driver_control_v2/parent_release_audit.json);
its recorded /proc handles are historical. The first control exposed a
text-spacing mismatch with Lean's parser; the corrected control supersedes it.
No new tensor-rank bound follows from these workflow controls.

Future negative histories remain in RAM until their release marker is
explicitly created after review. Default limits are 8 GiB compressed and
16 GiB normalized; a capture or replay failure records no rank claim.
[The Lean reproducer](../../../code/sl3_F_2/verify_live_proof_control_lean_ram.py)
checks the tested one-term/no-packet control. Full production negatives will
still require their own exact final formula semantics, Lean replay and full
rank implication audit. Current seed7/8 histories cannot be recovered
retroactively from this future retention tool.

The post-control driver update also preserves directly verified positive
models and ordinary timeout status when stopping interrupts proof capture.
A real base-formula timeout control has 225,133 variables / 667,195 clauses;
[its status](timeout_driver_control/status.json) records start/stop and an
elapsed 15.761 seconds with UNKNOWN_TIMEOUT. All three processes are absent.
This tests termination handling and supplies no refutation.
