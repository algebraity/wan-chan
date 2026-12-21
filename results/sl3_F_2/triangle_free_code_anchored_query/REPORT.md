# triangle_free_code_anchored_query controls and conditional search

The certified ordinary rank remains18–19. The two reviewed code classes
cover a selected-family branch avoiding rank-four weight-six inputs.
Coverage still awaits Lean composition. Negative results here alone would
not establish unrestricted rank19.

The [query proof and frozen input](../../../proofs/sl3_F_2/triangle_free_code_anchored_query/README.md)
and independent coefficient/coupling/symmetry review explain the scope.
The [encoder](../../../code/sl3_F_2/triangle_free_code_anchored_query.py) keeps opposite factor bits
free in actual queries. Whole-term lex is omitted because canonical code-column
order need not match actual factor order. All admitted raw-bit packets precede
the fresh matrix/code variables.

The following synthetic controls fix an invertible matrix and displayed
factors with their own exact512 target tensor coefficients. Actual rank-four
branch guards and actual-tensor packets are omitted. Every control passed
verification against every full CNF clause, all512 target coefficients,
and matrix/code identities. They make no rank claim about the actual tensor.

| Control | Started UTC | Stopped UTC | Variables | Clauses | Seconds |
|---|---|---|---|---|---|
| [control00](control00.json) | 2026-10-14T13:42:47.248380+00:00 | 2026-10-14T13:42:48.199080+00:00 | 227,225 | 612,609 | 0.951 |
| [control01](control01.json) | 2026-10-14T13:42:50.767657+00:00 | 2026-10-14T13:42:51.713503+00:00 | 229,085 | 617,625 | 0.946 |
| [control02](control02.json) | 2026-10-14T13:42:54.360681+00:00 | 2026-10-14T13:42:55.307699+00:00 | 229,367 | 621,589 | 0.947 |
| [control03](control03.json) | 2026-10-14T13:42:57.910246+00:00 | 2026-10-14T13:42:58.856750+00:00 | 229,388 | 624,927 | 0.947 |
| [control04](control04.json) | 2026-10-14T13:43:01.432564+00:00 | 2026-10-14T13:43:02.379409+00:00 | 230,779 | 629,221 | 0.947 |
| [control05](control05.json) | 2026-10-14T13:43:04.991597+00:00 | 2026-10-14T13:43:05.938679+00:00 | 232,029 | 632,889 | 0.947 |
| [control06](control06.json) | 2026-10-14T13:43:08.788327+00:00 | 2026-10-14T13:43:09.738034+00:00 | 227,986 | 625,163 | 0.95 |
| [control07](control07.json) | 2026-10-14T13:43:12.441313+00:00 | 2026-10-14T13:43:13.389123+00:00 | 229,569 | 625,161 | 0.948 |
| [control08](control08.json) | 2026-10-14T13:43:15.997723+00:00 | 2026-10-14T13:43:16.947547+00:00 | 228,943 | 619,245 | 0.95 |
| [control09](control09.json) | 2026-10-14T13:43:19.582449+00:00 | 2026-10-14T13:43:20.530789+00:00 | 231,490 | 638,651 | 0.948 |
| [control10](control10.json) | 2026-10-14T13:43:23.176304+00:00 | 2026-10-14T13:43:24.123698+00:00 | 228,884 | 625,951 | 0.947 |
| [control11](control11.json) | 2026-10-14T13:43:26.892374+00:00 | 2026-10-14T13:43:27.839709+00:00 | 226,480 | 617,199 | 0.947 |

Proof streams use RAM only. Full hashes and checked model details are in
the linked control JSON files. No histories are stored on disk.

Root launched12 actual anchored queries on Oct14 against the frozen sixth
admitted prefix. Construction is serial because the encoder replaces shared
methods; six solver/checker pairs then run with180-second limits per case.
The [driver](../../../code/sl3_F_2/hold_triangle_free_code_anchored_ram.py)
checks each full formula hash and verifies any positive model on all512 trace
and512 bracket coefficients, matrix invertibility, code coupling, branch
weights and the anchor. Verified negatives are retained in RAM.

Per-case sizes, timings and outcomes appear under
[cases_prefix6](cases_prefix6/status.json) when preparation finishes.
The [prepared metadata](cases_prefix6/prepared_cases.json) pins all six stages
and each complete formula. No negative is promoted to a global bound without
the remaining semantic and coverage proof.

The actual batch stopped at 2026-10-14T14:06:59.653065+00:00. All 12 cases reached
their 180-second limits, with no SAT witness and no verified negative.
No RAM certificates were retained. These are unknown results and leave
the selected branch open.

| Case | Started UTC | Stopped UTC | Variables | Clauses | Outcome |
|---|---|---|---|---|---|
| [00](cases_prefix6/record00.json) | 2026-10-14T14:00:40.422214+00:00 | 2026-10-14T14:03:40.590060+00:00 | 553,629 | 1,668,337 | UNKNOWN_TIMEOUT |
| [01](cases_prefix6/record01.json) | 2026-10-14T14:00:41.005387+00:00 | 2026-10-14T14:03:41.322878+00:00 | 553,629 | 1,668,337 | UNKNOWN_TIMEOUT |
| [02](cases_prefix6/record02.json) | 2026-10-14T14:00:41.196722+00:00 | 2026-10-14T14:03:41.391868+00:00 | 553,637 | 1,668,369 | UNKNOWN_TIMEOUT |
| [03](cases_prefix6/record03.json) | 2026-10-14T14:00:39.544491+00:00 | 2026-10-14T14:03:39.638134+00:00 | 553,629 | 1,668,337 | UNKNOWN_TIMEOUT |
| [04](cases_prefix6/record04.json) | 2026-10-14T14:00:39.672784+00:00 | 2026-10-14T14:03:39.777294+00:00 | 553,629 | 1,668,337 | UNKNOWN_TIMEOUT |
| [05](cases_prefix6/record05.json) | 2026-10-14T14:00:40.059207+00:00 | 2026-10-14T14:03:40.283459+00:00 | 553,637 | 1,668,369 | UNKNOWN_TIMEOUT |
| [06](cases_prefix6/record06.json) | 2026-10-14T14:03:53.592688+00:00 | 2026-10-14T14:06:53.698237+00:00 | 553,637 | 1,668,418 | UNKNOWN_TIMEOUT |
| [07](cases_prefix6/record07.json) | 2026-10-14T14:03:55.808671+00:00 | 2026-10-14T14:06:55.904845+00:00 | 553,637 | 1,668,418 | UNKNOWN_TIMEOUT |
| [08](cases_prefix6/record08.json) | 2026-10-14T14:03:58.916527+00:00 | 2026-10-14T14:06:59.007385+00:00 | 553,645 | 1,668,450 | UNKNOWN_TIMEOUT |
| [09](cases_prefix6/record09.json) | 2026-10-14T14:03:59.482151+00:00 | 2026-10-14T14:06:59.567792+00:00 | 553,637 | 1,668,418 | UNKNOWN_TIMEOUT |
| [10](cases_prefix6/record10.json) | 2026-10-14T14:03:59.211971+00:00 | 2026-10-14T14:06:59.292469+00:00 | 553,637 | 1,668,418 | UNKNOWN_TIMEOUT |
| [11](cases_prefix6/record11.json) | 2026-10-14T14:03:58.366839+00:00 | 2026-10-14T14:06:58.464506+00:00 | 553,645 | 1,668,450 | UNKNOWN_TIMEOUT |
