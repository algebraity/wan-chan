# Independent replay-input extension for epochs six through eight

Exact public reconstruction passed for epochs six, seven and eight,
including comparison with the retained approved packet bytes. All three
prefixes use 12,352 variables. Their original ordered clause counts and
DIMACS SHA-256 values are:

| Epoch | Clauses | Exact ordered DIMACS SHA-256 |
| --- | ---: | --- |
| 6 | 131,400 | `5d9538f20e314ee67837c623807c9257c573ff5e1bd79c3556a4e370434e8645` |
| 7 | 134,403 | `00e32f62ca2691ef81429edde662ae34d4f47b21bd6ca6cb12560a6c5552e25b` |
| 8 | 142,593 | `aef38e675ce5f3bc2436901f5c944c08d635ac6cb64ad878ae06ef7ea9846d12` |

The [additional immutable binding](agent4_prefix_extension_binding.json)
records the actual checks and public artifact commitments. The
[earlier five-packet preparation binding](agent4_preparation_binding.json),
review, check script and three implementation files remain byte-for-byte
unchanged. This extension does not start a production replay or supply a
solver or rank conclusion.

The read-only [extension checker](verify_prefix_extension.py) authenticates
the actual [sixth](../../../results/T_7_2/rank17/tail_hyperplane_injection.json),
[seventh](../../../results/T_7_2/rank17/output_union_injection.json), and
[eighth](../../../results/T_7_2/rank17/low_input_injection.json) insertion receipts.
Their byte hashes are respectively
`db57603fddc06a931e3151d971f6a2202379665cb9b36d00fb111a9804648912`,
`cf588c5b5927a387fc34a07e6ed5a5406d5fed94a5c88e0bf4731d9dae48d077`, and
`845333af0340891e8d0d0964c72d804da3d9503e4535c63dfeefb9b0809be6b1`.
Each receipt records actual addition and acknowledgment times. The checker
binds its approved packet identity to the observed manifest entry and
verifies all predecessor/current allocation and clause counts. It checks
the public nine-field certificate's exact mathematical hash, independent
passed binding, completed formal audit and generator source bytes. All
public commitments in each binding are rehashed, as are the first five
receipts and the unchanged baseline/implementation commitments.

The three additions are exactly the accepted high input caps, existing
output-flag union, and low input caps: 50,960, 3,003 and 8,190 clauses,
respectively. Their closed same-assignment mathematical semantics are
provided by the separately frozen
[sixth](../residual_hyperplane_tail_caps/agent4_packet_binding.json),
[seventh](../residual_output_contractions/agent4_packet_binding.json), and
[eighth](../residual_low_input_caps/agent4_packet_binding.json) packet bindings.
This extension authenticates those releases without rerunning Lean or
substituting a native clause check for their universal kernel theorems.

The existing independent literal checkers are run unchanged on all new
clauses. The high-cap checker validates the actual kernel covers and
every signed triple-subset row. The output-union checker validates the
actual contraction matrices, fifteen combinations, existing XOR flags
and every positive five-subset row. The low-cap checker validates the
three actual covers, both families' explicit canonical-prefix subtraction
and every signed four-subset row. These are the previously reviewed
mathematical correspondences, with no import of a production emitter
by the extension verifier itself.

The union checker requires an unapproved candidate. For this review it
was deterministically regenerated into a new ignored `.work` path by
the frozen public generator. Its exact bytes match the original
unapproved candidate hash
`3f13e80409294a7a6f7426b36f31500745a4fe9548f5e5e652725f43824dacf2`.
The actual approved seventh packet has different approval metadata and
byte hash `80c69d94f2964c1fd1f1ec3f7b08f6ae9380e3d756cc137ed2b12730cfcdf4a6`.
The checker and optional retained-packet comparison require their nine
mathematical fields to match the same public certificate exactly. The
regenerated candidate is an original input-clause artifact and is not
a solver proof trace.

For ordered input identity, the verifier reuses only the two pure routines
`independent_baseline` and `dimacs` from the unchanged prior independent
review script. This closed-index baseline builder does not import the
production emitter. It produces the exact 41,258 baseline clauses and
12,166 variables. Public certificate rows are appended in actual insertion
order; no clause, literal or term is sorted or deduplicated. Header,
spacing, terminating zeros and newlines are included in the byte identity.
The old epoch-five digest is checked at the transition. For each new
prefix, the actual unchanged `reconstruct.reconstruct` output is then
compared to the independently assembled ordered rows and exact DIMACS
bytes, rather than merely comparing counts or a digest supplied by the
same implementation.

Both public-only reconstruction and reconstruction with all retained
approved packet bytes passed for all three prefixes. Separate memory-only
manifest copies select decisive epochs six and seven while the observed
manifest includes eight packets. The default selector returns the exact
earlier originals and correct earlier counts in each case. Those copies
do not change the observed search status and do not assert a completed
solver result; they test input selection only. The observed real search
was `RUNNING` during both verification runs.

All previously reviewed native protocol source inputs, original successful
build receipt and native binaries were rehashed and remain unchanged.
The actual unlimited adapter remains
[code/T_6_2/replay_cadical.cpp](../../../code/T_6_2/replay_cadical.cpp),
the independent checker remains
[code/C_6_2/rup_check.cpp](../../../code/C_6_2/rup_check.cpp), and transport
remains the reviewed C6 sealed-original memfd and anonymous proof pipe.
No compiler, adapter, RUP checker or solver process is executed by this
extension. The earlier native protocol calibration is not repeated.
The production stream's unchanged `UNSAT_VERIFIED` entry gate and final
checked-empty/EOF acceptance requirements remain the scope of the prior
preparation review. No new T7 proof stream exists in this verification.

To reproduce the new public checks, choose a fresh candidate path under
`.work` and run:

```sh
python3 -B code/T_7_2/output_union.py \
  --output .work/reproduce_T7_prefix_extension/union_candidate.json
python3 -B proofs/T_7_2/ram_replay_verification/verify_prefix_extension.py \
  --union-candidate .work/reproduce_T7_prefix_extension/union_candidate.json
```

The read-only verifier accepts `--manifest` for another retained actual
search manifest and `--packets` for optional comparison of all eight
approved packet files. Its historical native-build authentication also
requires the retained build receipt, original native inputs and binaries
bound by the prior review. The candidate regeneration writes only an
ignored original-input artifact; the verifier emits a receipt on standard
output and writes no file. All earlier frozen review artifacts and
production state are left unchanged.
