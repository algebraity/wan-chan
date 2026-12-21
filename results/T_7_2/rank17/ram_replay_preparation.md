# Independent RAM replay preparation for T_7(2)

**The replay implementation and its concrete five-packet input reconstruction
have passed independent review.** This certifies preparation for a future
clausal verification. No production T_7(2) replay or UNSAT result has occurred,
and this record supplies no tensor-rank bound.

The [independent review](../../../proofs/T_7_2/ram_replay_verification/agent4_preparation_review.md),
[immutable binding](../../../proofs/T_7_2/ram_replay_verification/agent4_preparation_binding.json)
and [read-only review checker](../../../proofs/T_7_2/ram_replay_verification/verify_preparation.py)
record the actual code, native build inputs, binary versions and protocol
checks. The binding SHA-256 is
`8f7d63cf6398ad56134d05e9397bcbc15291c306b81c81d3501edcbe18e0e5d6`.
Its 32 public artifact commitments and all actual native inputs and binaries
were separately rehashed against the retained files.

[reconstruct.py](../../../code/T_7_2/reconstruct.py) rebuilds the authenticated
original clauses from public insertion receipts and their exact literal
certificates. Independent closed-index reconstruction, without importing the
baseline emitter, matched every ordered clause and every DIMACS byte at all
six recorded stages:

| Epoch | Variables | Clauses |
| --- | ---: | ---: |
| 0 | 12,166 | 41,258 |
| 1 | 12,292 | 41,892 |
| 2 | 12,292 | 42,347 |
| 3 | 12,292 | 64,548 |
| 4 | 12,292 | 68,188 |
| 5 | 12,352 | 80,440 |

The epoch-five DIMACS SHA-256 is
`ca0675c297470518d8c9900257fae94735fd18ec2a903def767ed0e318b35629`.
Reconstruction uses the recorded decisive epoch when a solver terminates;
it does not silently substitute a later packet prefix. A memory-only
selection test correctly chose epoch four from a manifest copy containing
five packets. Seven malformed reconstruction cases were rejected.

[build_replay.py](../../../code/T_7_2/build_replay.py) freshly built the
independent [RUP checker](../../../code/C_6_2/rup_check.cpp) and the
[unlimited replay adapter](../../../code/T_6_2/replay_cadical.cpp) between
2026-10-12T05:40:57.265622Z and 2026-10-12T05:40:59.210481Z. Both compiler
commands succeeded, and their pinned inputs were unchanged afterward.
The checker is compiled without linking CaDiCaL. Its observed binary SHA-256
is `65f11a908551e981abcbbf38fed627eb30d85019bf929c612ad89754144d351d`;
the adapter binary SHA-256 is
`21eccedc715d93c720cdf4775a69ff8da91c44c75e79ff629c59759c3ef0885d`.
The binding preserves the actual build receipt, commands, compiler version,
header and static-library hashes. A fresh rebuild records its own binary
versions rather than assuming equality with these historical binaries.

[stream_verify.py](../../../code/T_7_2/stream_verify.py) accepts a production
replay only after an actual inline-verified UNSAT terminal. Three actual
entry tests rejected other statuses before any process launch. Original
clauses enter the independent checker through a sealed memfd; proof events
travel directly through an anonymous pipe. Every original must match the
authenticated input, every derived clause must pass RUP, and any saved
restoration must equal a previously accepted saved clause. An accepted
conclusion requires a checked empty clause, all originals and the end of
the event stream. Unsupported RAT events are rejected.

Ten synthetic native protocol cases passed, including malformed hints,
omitted originals, invalid restorations and events after the conclusion.
Actual seals and rejection of writes were checked. A separate one-variable,
two-clause synthetic adapter roundtrip passed with solver exit twenty and
checker exit zero. All synthetic proof events were generated and consumed
in RAM. These tests are explicitly separate from the T_7(2) search.

The [reproduction instructions](reproduce.md) give reconstruction, fresh
native build, calibration and eventual production replay commands. A future
accepted CNF replay still needs its own actual receipt and complete reviewed
ordinary-formula extension argument before any tensor-rank conclusion.
