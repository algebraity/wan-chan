# Independent replay-input extension for epoch nine

The [additive immutable binding](agent4_prefix_nine_binding.json) passes
independent reconstruction of the actual nine-packet input: 12,352 variables,
161,469 ordered original clauses and exact DIMACS SHA-256
`5799c377c8e358c23b656cc1fe2f72a216f3bf575570d3a1184f41df0e23c050`.
The unchanged production reconstruction matches every independently built
ordered clause and every serialized byte. Public-only reconstruction and
optional comparison with all nine retained approved packet files both pass.
No native protocol test, compiler, solver or production replay is run.

The authoritative [ninth insertion receipt](../../../results/T_7_2/rank17/input_union_injection.json)
has SHA-256 `a455526669a5ab20ebdec1a65599e31c8e36997ab585d34e8a89e9b0eac87502`.
It records actual addition at `2026-10-12T13:04:00.585952+00:00` and
acknowledgment at `2026-10-12T18:35:15.395682+00:00`. Its preceding input
has 12,352 variables and 142,593 clauses. The new packet adds 18,876 clauses,
270,270 positive literals and no variables or flags. The applied packet
byte digest is `8a404ae39931e0ac80c3f7065163bfa68a81c0243ef50670271ede3487c8e532`;
its canonical mathematical nine-field digest is
`936bad54d7a1a2e6c5909aafedf052a84a83e3b14c348b7334bbc3e1027a37c3`.
Approval metadata is outside those mathematical fields.

The separately frozen [ninth packet binding](../residual_input_flag_unions/agent4_packet_binding.json)
authenticates its actual contraction bounds, exact literal correspondence
and complete same-assignment kernel equivalence. Each input family has
low-two-bit union support at least nine and low-three-bit union support
at least eleven. Clauses use existing positive input bits directly:
first family then second, all lexicographic seven-tail subsets with two
bits per tail, then all lexicographic five-tail subsets with three bits
per tail. The endpoint retains all eight preceding predicates on the
same normalized assignment, including every unchanged output flag,
output union and low/high input cap. No query parity gate is introduced.

The [read-only epoch-nine checker](verify_prefix_nine.py) rehashes the
frozen [five-packet preparation](agent4_preparation_binding.json) and
[six-through-eight extension](agent4_prefix_extension_binding.json), their
public commitments, and all nine exact insertion receipts, independent
packet bindings, nine-field certificates, completed formal audits and
generator sources. It verifies each mathematical digest, allocation
transition, clause count, approved manifest identity and insertion/acknowledgment
time order. The unchanged independent packet-nine literal checker runs on
the public certificate. Earlier clause semantics remain those of the
frozen accepted packet releases; no earlier checker is modified.

For input identity, only the pure `independent_baseline` and `dimacs`
routines are reused from the frozen preparation checker. The baseline
comes from closed integer formulas without importing the production
emitter: 12,166 variables and 41,258 clauses. All nine public certificate
rows are appended in actual insertion order, without sorting or removing
repetitions. Every prefix digest is checked, including the frozen epoch-five
and epochs-six-through-eight digests. The final comparison includes the
DIMACS header, literal order, spaces, terminating zeros and newlines.
Original clauses are assembled in memory and are not a solver proof trace.

A separate memory-only manifest copy marks epoch eight decisive while
the observed real manifest contains nine packets. The unchanged default
selector returns the exact earlier 142,593-clause input. This exercises
selection only and asserts no actual terminal result. The real manifest
was `RUNNING` during these verification runs and is recorded as an observed
snapshot rather than a frozen mathematical artifact.

The earlier actual native build receipt, source/dependency inputs and
both retained binaries are rehashed and unchanged. Their already reviewed
sealed-original memfd, anonymous proof pipe and `UNSAT_VERIFIED` production
entry gate remain the scope of the frozen preparation review. Native
protocol calibration is not repeated, and no new T7 proof stream or accepted
replay is claimed. No proof clauses are saved to disk.

From the repository root, run the public mathematical reconstruction:

```sh
python3 -B proofs/T_7_2/ram_replay_verification/verify_prefix_nine.py
```

Optional exact approved-byte comparison in the retained workspace is:

```sh
python3 -B proofs/T_7_2/ram_replay_verification/verify_prefix_nine.py \
  --packets .work/agent1/T_7_2/rank17_portfolio/packets
```

The verifier accepts `--manifest` for another actual retained manifest and
emits its receipt only on standard output. No candidate regeneration is
needed for this addition: the ninth literal checker accepts the public
certificate directly, while the prior union review remains frozen.
Historical native-build authentication requires the retained inputs,
build receipt and binaries already bound by the earlier preparation.
All earlier review artifacts, implementations and production state remain
unchanged; this is an input verification, not a rank or witness result.
