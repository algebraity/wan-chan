# Exact replay-input review through the eighth T_7(2) packet

The independent replay-input review now includes the three additions
after the [frozen five-packet preparation](ram_replay_preparation.md).
The [extension review](../../../proofs/T_7_2/ram_replay_verification/agent4_prefix_extension_review.md)
and [immutable binding](../../../proofs/T_7_2/ram_replay_verification/agent4_prefix_extension_binding.json)
authenticate all eight actual insertion receipts, their mathematical
fields and 300 public artifact commitments. The earlier preparation,
three replay implementation files and native build retain their original
bytes and verification scope.

| Recorded epoch | Variables | Clauses | Addition |
| ---: | ---: | ---: | --- |
| 6 | 12,352 | 131,400 | [High input caps](tail_hyperplane_injection.json) |
| 7 | 12,352 | 134,403 | [Existing output-flag union](output_union_injection.json) |
| 8 | 12,352 | 142,593 | [Low input caps](low_input_injection.json) |

For each row, an independent closed-index baseline builder and the
accepted mathematical packet certificates reconstruct every ordered
original clause. The existing independent literal checkers separately
recheck all three additions. Public-only reconstruction and comparison
with retained approved packet bytes give the same exact DIMACS bytes.
The complete circuit digests are recorded in the linked receipts.

The [read-only extension checker](../../../proofs/T_7_2/ram_replay_verification/verify_prefix_extension.py)
also checks that selecting an earlier decisive epoch would reconstruct
its actual prefix, using memory-only copies with epochs six and seven.
Those test fields are separate from actual solver observations. The
review authenticates the original native build receipt, source inputs
and binaries; its previously passed protocol tests are retained rather
than repeated. Root separately ran the complete extension checker with
the actual approved packet directory and authenticated every commitment
in the independent final binding.

The search began at 2026-10-12T04:36:58.460552+00:00. The reviewed manifest
was RUNNING, with no stop event or solver conclusion. This preparation
checks replay input identity and the unchanged verification tools; it
starts no production replay and supplies no tensor-rank exclusion.
Derived CaDiCaL proof bytes remain subject to the original RAM-only
verification procedure.

The [reproduction instructions](reproduce.md) distinguish public clause
reconstruction from the extension review's authentication of the retained
original native build. Any later UNSAT certificate must use the actual
decisive prefix, its reviewed joint ordinary-formula extension and a
genuine independent production replay in RAM.
