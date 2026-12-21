# Reproduce the actual odd-output rank-ten proof

From the repository root, use a new empty build and audit path:

```sh
python3 -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/odd_output_rank_10/Packet.lean \
  --build .work/reproduce_T7_odd_rank_ten/olean \
  --output .work/reproduce_T7_odd_rank_ten/verification.json
```

This checks the complete public import closure of the standalone rank-ten theorem, the actual full-residual projection, and the joint length-at-most-seventeen packet. To check only the standalone lower theorem, choose `T_7_2/odd_output_rank_10/Lower.lean`; to include the explicit witness and exact-rank statement, choose `T_7_2/odd_output_rank_10/Projection.lean`. The standalone coefficient equations concern only the three odd outputs.

The pinned toolchain is Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, with mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. The verifier pins public sources before commands, writes actual imported-object manifests before each fresh compile, and rehashes sources and objects afterwards. Optional `--reuse-audit` inputs authenticate the original successful source and regular-object bytes before reuse.

The original Projection and Packet audits preserve one historical T₆ contraction producer lacking the before-manifest schema. The separate [independent complete gate](../../../results/T_7_2/rank17/odd_union_formal_verification.json) checks all seven new modules freshly against the 160 already accepted clean dependency versions and has actual original before-manifest provenance throughout. Historical records are preserved without retroactive manifests.

The read-only native check is:

```sh
python3 -B proofs/T_7_2/odd_output_rank_10/verify.py
```

It checks the actual coefficient witness on 108 equations and all 4,096 input pairs, together with the finite operator, inverse, minor and profile facts. The universal lower theorem is supplied by the Lean proof, rather than by a finite search failure. This result gives no exact rank for the full residual or for T₇(2).
