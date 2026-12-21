# Reproducing the T_7(2) encoding and verification

Run commands from the repository root. Every generated input, object, log
and new audit belongs in a new directory under ignored `.work`.

## Fresh mathematical verification

The checker requires Lean 4.34.1, commit
`5045d0056413266e57c625dcd7c365b10e377c52`, and built mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`. Its `--lean` and `--mathlib`
options select compatible installations. Omit reuse to compile all nine
actual public dependencies freshly:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --build .work/reproduce/T_7_2/baseline/olean \
  --output .work/reproduce/T_7_2/baseline/verification.json
```

The default target is `T_7_2/encoding_semantics/ActualForms.lean`. It proves
the equivalence with arbitrary ordinary quotient-space input functionals
and outputs at every natural length at most seventeen, including zero.
Each compiler command records its actual imports before execution and
rehashes the source and object inputs afterward. Choose a new empty build
and new output path for each run.

## Executable circuit and independent literal check

```sh
python3 code/T_7_2/encode.py \
  .work/reproduce/T_7_2/baseline/T7_rank17.cnf --rank 17

python3 proofs/T_7_2/encoding_semantics/verify_baseline_literals.py \
  --cnf .work/reproduce/T_7_2/baseline/T7_rank17.cnf

python3 code/T_7_2/audit_encoding.py --rank 17 \
  --output .work/reproduce/T_7_2/baseline/numeric_audit.json
```

The baseline has 12,166 variables, 41,258 clauses and SHA-256
`d67e71b46a6c3538e5dec7675b15ee2fef21e5854252420e1f665158769ae734`.
The independent checker reconstructs every ordered clause from closed
index formulas and checks actual signed AND/XOR/parity truth cases. The
numeric audit is an implementation binding; it proves no rank bound by
itself. The [published emitter record](../../../lean/T_7_2/encoding_semantics/emitter_audit_rank_17.json)
also commits to the nine accepted mathematical source versions.

## Upper-witness check

```sh
python3 proofs/T_7_2/rank_18_upper_bound/verify.py
```

The [upper Lean reproduction guide](../../../lean/T_7_2/rank_18_upper_bound/reproduce.md)
provides the current full dependency command for the eighteen-term theorem.

## Persistent search

Build the public CaDiCaL adapter against the installed library with a new
output directory:

```sh
mkdir -p .work/reproduce/T_7_2/bin
WAN_CHAN_BINARY_PATH=.work/reproduce/T_7_2/bin/live_cadical \
  bash code/C_6_2/build.sh
```

`CADICAL_DIR` selects the CaDiCaL source/build directory. Then choose a new
scratch path for the search:

```sh
python3 code/T_7_2/search.py --workers 20 --seconds 0 \
  --binary .work/reproduce/T_7_2/bin/live_cadical \
  --scratch .work/reproduce/T_7_2/rank17-search
```

This production command requires the retained accepted object files at
the paths recorded in the published baseline audit. A fresh checkout can
reproduce the mathematical and literal checks above; objects rebuilt at
new paths do not automatically replace the historically accepted production
objects. The controller authenticates the accepted mathematical baseline,
compiled objects, numerical emitter and independent review. Zero seconds
means no time limit. Its private state and controls are kept with the
generated inputs; [the public recorder](../../../code/T_7_2/record_status.py)
publishes only mathematical search evidence and numerical statistics.
The first circuit has no socle, sorting, nonzero or symmetry restriction.
Every subsequent packet needs its own complete mathematical, formal and
literal review, and updates these same searches without restarting them.

SAT models are checked against every actual clause, all 343 coefficients
and all 16,384 ordered inputs. Inline UNSAT checking keeps every derived
proof clause in RAM. A final lower-bound certificate also needs a separate
independent replay in RAM and full model-extension review; that terminal
certificate is not claimed by these baseline instructions.

## Exact packet reconstruction and RAM replay

The [replay preparation record](ram_replay_preparation.md) and
[independent protocol review](../../../proofs/T_7_2/ram_replay_verification/agent4_preparation_review.md)
cover the recorded five-packet prefix. Reconstruct its original clauses
from public receipts and literal certificates, without needing private
approved packet files:

```sh
python3 -B code/T_7_2/reconstruct.py --epoch 5 \
  --output .work/reproduce/T_7_2/replay/epoch5_reconstruction.json
```

The command writes counts, identities and input-authentication evidence;
it does not write derived proof clauses. Omit `--epoch` to select an actual
recorded decisive epoch when present, or the latest recorded prefix otherwise.
An explicit `--packets` path can additionally compare retained approved
packet bytes.

The [sixth-packet receipt](tail_hyperplane_injection.json) records the
subsequent high input caps. Reconstruct epoch six, or omit `--epoch` to
select the latest recorded prefix:

```sh
python3 -B code/T_7_2/reconstruct.py --epoch 6 \
  --output .work/reproduce/T_7_2/replay/epoch6_reconstruction.json

python3 -B proofs/T_7_2/residual_hyperplane_tail_caps/verify_tail_literals.py

python3 -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_hyperplane_tail_caps/Packet.lean \
  --build .work/reproduce/T_7_2/tail-caps/olean \
  --output .work/reproduce/T_7_2/tail-caps/verification.json
```

The final command performs a fresh rebuild of the complete selected
147-source closure. Choose unused output paths. Epoch-six reconstruction
is separate from the frozen preparation review of epochs zero through five.

The [seventh-packet receipt](output_union_injection.json) records the
subsequent union support of the same sixty output flags. Its literal
checker compares both the public certificate and a deterministically
regenerated candidate in a new scratch directory:

```sh
python3 -B code/T_7_2/output_union.py \
  --output .work/reproduce/T_7_2/output-union/candidate.json

python3 -B proofs/T_7_2/residual_output_contractions/verify_union_literals.py \
  --candidate .work/reproduce/T_7_2/output-union/candidate.json \
  --certificate proofs/T_7_2/residual_output_contractions/packet_literal_certificate.json

python3 -B code/T_7_2/reconstruct.py --epoch 7 \
  --output .work/reproduce/T_7_2/replay/epoch7_reconstruction.json

python3 -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_output_contractions/Packet.lean \
  --build .work/reproduce/T_7_2/output-union/olean \
  --output .work/reproduce/T_7_2/output-union/verification.json
```

The fresh mathematical rebuild covers the complete 149-source closure.
The union checker checks every original signed literal, the actual output
matrices and the exact unchanged flag allocation. It launches no solver
and establishes no rank exclusion.

The [eighth-packet receipt](low_input_injection.json) records the remaining
three low input multiplicity caps. Their independent literal checker
works entirely from public files. Optional candidate comparison also
checks deterministic regeneration:

```sh
python3 -B proofs/T_7_2/residual_low_input_caps/verify_low_literals.py

python3 -B code/T_7_2/low_input_caps.py \
  --output .work/reproduce/T_7_2/low-input/candidate.json

python3 -B proofs/T_7_2/residual_low_input_caps/verify_low_literals.py \
  --candidate .work/reproduce/T_7_2/low-input/candidate.json

python3 -B code/T_7_2/reconstruct.py --epoch 8 \
  --output .work/reproduce/T_7_2/replay/epoch8_reconstruction.json

python3 -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_low_input_caps/Packet.lean \
  --build .work/reproduce/T_7_2/low-input/olean \
  --output .work/reproduce/T_7_2/low-input/verification.json
```

The fresh mathematical rebuild covers the complete 151-source closure,
including all seven preceding packets on one final formula and the
explicit canonical-prefix subtraction. The actual epoch-eight circuit
digest is recorded in its immutable receipt.

The [ninth-packet receipt](input_union_injection.json) records the
first-two-bit and first-three-bit input-union support constraints.
The independent checker works from public certificates and can compare
a deterministically regenerated candidate:

```sh
python3 -B code/T_7_2/input_flag_unions.py \
  --output .work/reproduce/T_7_2/input-unions/candidate.json

python3 -B proofs/T_7_2/residual_input_flag_unions/verify_input_union_literals.py \
  --certificate proofs/T_7_2/residual_input_flag_unions/packet_literal_certificate.json \
  --candidate .work/reproduce/T_7_2/input-unions/candidate.json

python3 -B proofs/T_7_2/residual_input_flag_unions/verify.py \
  --packet .work/reproduce/T_7_2/input-unions/candidate.json

python3 -B code/T_7_2/reconstruct.py --epoch 9 \
  --output .work/reproduce/T_7_2/replay/epoch9_reconstruction.json

python3 -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_input_flag_unions/Packet.lean \
  --build .work/reproduce/T_7_2/input-unions/olean \
  --output .work/reproduce/T_7_2/input-unions/verification.json
```

The fresh mathematical rebuild covers all 153 project dependencies
and the original circuit with all nine packets on one final formula.
Epoch-nine ordered DIMACS SHA-256 is
`5799c377c8e358c23b656cc1fe2f72a216f3bf575570d3a1184f41df0e23c050`.
The [separate construction-identity record](../ordinary_pair_transformations/result.md)
gives full fresh-source reproduction of pair transformations without
adding solver restrictions or asserting a shorter witness.
The [Frobenius-permutation record](../ordinary_frobenius_permutations/result.md)
gives the separate five-source mathematical reproduction and exact
seven-bit convention for all six global slot permutations.

The [separate extension review](ram_replay_prefix_extension.md) adds
independent exact comparisons for epochs six through eight. Its checker
also authenticates the retained original native build committed in the
preparation binding, so this complete historical review command requires
that build in the current workspace. Use the deterministically regenerated
union candidate from the earlier commands:

```sh
python3 -B proofs/T_7_2/ram_replay_verification/verify_prefix_extension.py \
  --union-candidate .work/reproduce/T_7_2/output-union/candidate.json
```

An optional `--packets` argument additionally compares retained approved
packet bytes. The public `reconstruct.py --epoch 8` and literal-checking
commands above work without the retained native build. Neither command
starts a solver or establishes a rank exclusion.

The [epoch-nine extension review](ram_replay_prefix_nine.md) authenticates
the full nine-packet input separately. Its complete historical checker
requires the same retained native build, original source inputs, build
receipt and binaries as the preparation review:

```sh
python3 -B proofs/T_7_2/ram_replay_verification/verify_prefix_nine.py
```

An optional `--packets` argument compares all nine retained approved
packet bytes. The public `reconstruct.py --epoch 9` command above needs
neither that private packet directory nor the retained native build.
Both methods reproduce DIMACS SHA-256
`5799c377c8e358c23b656cc1fe2f72a216f3bf575570d3a1184f41df0e23c050`.
This input review runs no solver, native protocol calibration or
production replay.

The [tenth-packet receipt](coupling_injection.json) records the
alternating-output coupling. A fresh public mathematical build checks
the complete 160-source closure, including all ten joint packets:

```sh
python3 -B code/T_7_2/alternating_output_coupling.py \
  --output .work/reproduce/T_7_2/coupling/candidate.json

python3 -B proofs/T_7_2/alternating_output_coupling/verify_coupling_literals.py \
  --candidate .work/reproduce/T_7_2/coupling/candidate.json

python3 -B proofs/T_7_2/alternating_output_coupling/verify.py

python3 -B code/T_7_2/reconstruct.py --epoch 10 \
  --output .work/reproduce/T_7_2/replay/epoch10_reconstruction.json

python3 -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/alternating_output_coupling/Packet.lean \
  --build .work/reproduce/T_7_2/coupling/olean \
  --output .work/reproduce/T_7_2/coupling/verification.json
```

Epoch-ten ordered DIMACS SHA-256 is
`0f2ca767c299af651042c8752606d511994c536328d229af8f98b6d96e251ea0`.
The public reconstruction and literal commands need no retained native
build or original private packet directory. The separate
[complete historical producer checker](../../../proofs/T_7_2/alternating_output_coupling/verify_coupling_bindings.py)
also authenticates the exact retained original Lean objects and actual
before-command manifests committed in the release gate. It requires
those historical inputs in the current workspace. Its review distinguishes
the older three dependency provenance gaps from the clean release gate;
the fresh mathematical build above records every input directly.

The [epoch-ten RAM input review](ram_replay_prefix_ten.md) adds an
independent comparison of every original clause and DIMACS byte through
the coupling packet. Its historical checker authenticates the same retained
native build receipt, source inputs and binaries as the preparation review,
without repeating native compilation or protocol tests:

```sh
python3 -B proofs/T_7_2/ram_replay_verification/verify_prefix_ten.py
```

An optional `--packets` argument compares all ten retained approved packet
bytes. The public reconstruction command above requires no private
packet directory or native build. Both give epoch-ten SHA-256
`0f2ca767c299af651042c8752606d511994c536328d229af8f98b6d96e251ea0`.

Build new native binaries in an empty scratch directory. `--cadical` or
`CADICAL_DIR` selects a CaDiCaL source/build tree containing `libcadical.a`:

```sh
python3 -B code/T_7_2/build_replay.py \
  --build .work/reproduce/T_7_2/replay/bin

python3 -B code/T_7_2/stream_verify.py \
  --build .work/reproduce/T_7_2/replay/bin --calibrate-checker \
  --output .work/reproduce/T_7_2/replay/checker_calibration.json
```

Calibration exercises synthetic valid and malformed proof streams in RAM;
it is not a T_7(2) refutation. The independent read-only preparation checker
also reproduces all six exact prefixes and ten native protocol cases in the
current workspace using the actual retained build committed in its binding:

```sh
python3 -B proofs/T_7_2/ram_replay_verification/verify_preparation.py
```

Only after the public search manifest reports an actual `UNSAT_VERIFIED`
terminal, run the independent production replay with the fresh build:

```sh
python3 -B code/T_7_2/stream_verify.py \
  --build .work/reproduce/T_7_2/replay/bin --seconds 0 \
  --output .work/reproduce/T_7_2/replay/production_replay.json
```

Zero seconds means unlimited. The wrapper refuses a running, SAT or
unverified UNSAT manifest before launching a replay. Original clauses remain
in a sealed memfd and derived proof events in an anonymous pipe. Persisted
reports contain statistics and authentication hashes. An accepted CNF replay
alone does not establish an ordinary tensor-rank lower bound: the actual
selected packet prefix must also have its complete joint mathematical
extension and semantic review.
