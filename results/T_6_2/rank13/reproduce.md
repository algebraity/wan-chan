# Reproducing the ordinary T6 rank-13 search and certification

The [search record](result.md) records the inline-checked UNSAT result. The
[published interval](../literature_bounds/result.md) is 13–14; the repository
has a separately checked [upper-14 construction](../rank_14_upper_bound/result.md).
None of the commands below supplies an exact-rank conclusion by itself.

## Check the object, proofs and clause stream

Use Lean 4.34.1, commit
`5045d0056413266e57c625dcd7c365b10e377c52`, with mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612` and its pinned dependencies.
The public compiler driver supports explicit installations; its default
paths refer to this workspace's ignored `.work/agent3` installation.

```sh
python3 code/T_6_2/verify_formalizations.py \
  --lean /path/to/lean-4.34.1/bin/lean \
  --mathlib /path/to/pinned/mathlib \
  --recorded results/T_6_2/rank13/status.json \
  --extra T_6_2/rank_14_upper_bound/Witness.lean \
  --extra T_6_2/rank_14_certification/Bridge.lean \
  --output .work/T_6_2/fresh_formal_verification.json

python3 code/T_6_2/reconstruct.py \
  --manifest results/T_6_2/rank13/status.json \
  --write-packets .work/T_6_2/replay/packets \
  --output .work/T_6_2/reconstructed_cnf.json
```

The first command compiles all repository imports of the recorded packet
sources and the genuine quotient semantics, without reusing historical
objects. The C6 local-factor dependencies can take substantial time.
Every successfully compiled theorem audit must use only the standard Lean
axioms described in the semantic explanations. Historical audits are
available in [base_formal_verification.json](base_formal_verification.json),
[normalization_formal_verification.json](normalization_formal_verification.json),
[local_factor_formal_verification.json](local_factor_formal_verification.json),
[coupled_packet_formal_verification.json](coupled_packet_formal_verification.json),
[monomial_packet_formal_verification.json](monomial_packet_formal_verification.json),
[canonical_socle_formal_verification.json](canonical_socle_formal_verification.json),
[ker_a2_packet_formal_verification.json](ker_a2_packet_formal_verification.json),
[tail_pairs_formal_verification.json](tail_pairs_formal_verification.json),
[bilateral_socle_formal_verification.json](bilateral_socle_formal_verification.json),
and [all_nonzero_contraction_formal_verification.json](all_nonzero_contraction_formal_verification.json).
The explicit conditional final rank bridge has its own
[fresh audit](final_bridge_formal_verification.json).

The second command independently rebuilds the truncated tensor and all
recorded packets from [reviewable generators](../../../code/T_6_2/constraints.py).
It authenticates the exact recorded packet hashes, current formal artifact
hashes, ordered variable allocation and final clause counts. It checks that
the twelve-tail count packet follows the selected-first normalization.
Historical scratch packet files are unnecessary. An optional `--packets`
argument compares retained originals byte for byte. The retained
[reconstruction record](cnf_reconstruction.json) is a clause-stream check,
not a SAT or UNSAT proof.

## Run a separate reproduction

The solver uses CaDiCaL 3.0.1, commit
`c60730422e758ef1cebe7aeddf2dda31c996bf04`, built with its static library.
The target-independent C6 C++ driver is reused for the newly supplied
truncated tensor. Its inline proof checker, incremental updates and core
dump prohibition also apply to T6.

```sh
CADICAL_DIR=/path/to/cadical \
  WAN_CHAN_BINARY_PATH=.work/agent1/live_cadical_reviewed \
  bash code/C_6_2/build.sh

python3 -u code/T_6_2/search.py \
  --workers 20 --seconds 0 --dimension 6 --rank 13 \
  --scratch .work/T_6_2/replay \
  --output .work/T_6_2/replay/result
```

The original twenty-worker portfolio has finished. A new reproduction may
use up to twenty solver threads without modifying its terminal record.
The preceding reconstruction command places the approved packets in this
separate scratch directory. The new search supplies them incrementally and
then runs without a time limit. It does not alter the existing production
controller or historical C6 results. A new run may conclude at a different
time, or may remain unresolved.

## Independently certify the recorded UNSAT result

Compile the T6 replay driver and the frozen target-independent RUP checker.
The T6 driver accepts zero as an unlimited duration and builds isolated
binaries under `.work/agent1/T_6_2/verification-bin`; the older C6 replay
driver requires a positive duration. Then run:

```sh
CADICAL_DIR=/path/to/cadical bash code/T_6_2/build_replay.sh

python3 code/T_6_2/stream_verify.py \
  --manifest results/T_6_2/rank13/status.json \
  --seconds 0 \
  --seed 1 \
  --output .work/T_6_2/independent_replay.json
```

This wrapper refuses an unfinished search. Authentic original clauses live
in a sealed Linux memfd; derived proof events travel through an anonymous
pipe directly from CaDiCaL to the independent checker. The retained JSON
contains counts, hashes and verification status, never proof bytes. No
CaDiCaL proof file, raw diagnostic containing clauses or core dump is saved.
Acceptance requires solver exit 20, independent checker exit 0 and a checked
empty clause. A timeout supplies no certified UNSAT conclusion.

Before claiming exact rank fourteen, independently review the mathematical
and literal semantics of every applied packet, the upper witness, fresh
source/object bindings and the accepted replay. A future SAT witness instead
requires coefficient/product verification and its own Lean construction;
the already formalized lower thirteen must also be authenticated against
its [closed theorem](../../../lean/T_6_2/ker_a2_exclusion_packet/semantics.md)
before the repository certifies exact thirteen. Agents do not commit or push.
