# Reproduce actual inverse-pairing support

From the repository root, choose new empty build and audit paths:

```sh
python3 -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/rank_tight_inverse_pairing_support/Packet.lean \
  --build .work/reproduce_T7_inverse_pairing/olean \
  --output .work/reproduce_T7_inverse_pairing/verification.json
```

For only the generic support theorem and actual inverse/feature identities, choose `T_7_2/rank_tight_inverse_pairing_support/Core.lean`. The complete Packet target also checks the actual old pair-product gates, unchanged coupling output parities, all preceding necessary conditions, and the genuine quotient-algebra circuit.

Use Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, and mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. The verifier pins sources and imported regular objects before compilation, rehashes them afterwards, and accepts original object reuse only against exact successful source/object audit records.

The read-only actual finite check is:

```sh
python3 -B proofs/T_7_2/rank_tight_inverse_pairing_support/verify.py
```

It checks both orders of all four inverse tables, all 16,384 query/input-word-pair feature identities, 512 actual output parity cases, and the twelve reusable pair coordinates. The arbitrary-length rank-tight proof is verified in Lean; a finite search failure is not a rank premise. This theorem supplies necessary conditions without a SAT, UNSAT, or exact full-rank conclusion.
