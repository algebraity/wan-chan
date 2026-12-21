# Verified epoch-nine input for independent T_7(2) RAM replay

The independent input review extends exact reconstruction to all nine
applied packets. Public receipts and literal certificates reconstruct
12,352 variables and 161,469 ordered clauses, with DIMACS SHA-256
`5799c377c8e358c23b656cc1fe2f72a216f3bf575570d3a1184f41df0e23c050`.
Comparison with the retained original approved packet bytes gives the
same result. The [ninth insertion receipt](input_union_injection.json)
identifies the actual input-union addition and its joint mathematical
extension theorem.

The [independent review](../../../proofs/T_7_2/ram_replay_verification/agent4_prefix_nine_review.md)
and [immutable binding](../../../proofs/T_7_2/ram_replay_verification/agent4_prefix_nine_binding.json)
authenticate the baseline closed-index reconstruction, every ordered
packet literal, all nine immutable insertion receipts and the accepted
formal and semantic records. The [read-only checker](../../../proofs/T_7_2/ram_replay_verification/verify_prefix_nine.py)
reconstructs the original clauses independently of the production emitter
and confirms the public reconstruction result against that sequence.

The earlier [native replay preparation](ram_replay_preparation.md)
and [prefix-six-through-eight review](ram_replay_prefix_extension.md)
remain frozen. The native adapter, checker, build receipt and protocol
tests retain their accepted identities. This extension reviews new
original inputs; it executes no production replay and claims no actual
SAT, UNSAT or rank result. The [live search record](status.json) contains
any subsequent terminal evidence.

Public-only reconstruction works in a fresh checkout with the referenced
public certificates:

```sh
python3 -B code/T_7_2/reconstruct.py --epoch 9 \
  --output .work/reproduce/T_7_2/replay/epoch9_reconstruction.json
```

The complete historical extension check also needs the retained original
native build, source inputs, build receipt and binaries named in its binding:

```sh
python3 -B proofs/T_7_2/ram_replay_verification/verify_prefix_nine.py
```

Its optional `--packets` argument additionally compares the retained
original approved packet bytes. An actual UNSAT result still requires
independent RAM replay of its recorded decisive prefix and the complete
joint mathematical extension argument before an exact rank is released.
The [common instructions](reproduce.md) describe that terminal verification
boundary. All derived proof clauses remain in RAM.
