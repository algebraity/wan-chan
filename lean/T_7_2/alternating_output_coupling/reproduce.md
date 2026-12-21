# Reproduce the alternating-output coupling verification

Run from the repository root, choosing a new empty build and audit path:

```sh
python3 -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/alternating_output_coupling/Packet.lean \
  --build .work/reproduce_T7_coupling/olean \
  --output .work/reproduce_T7_coupling/verification.json
```

This checks the complete 160-source public import closure. The pinned toolchain is Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, with mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. The verifier records source hashes before commands, exact imported regular objects before each command, and unchanged source/object hashes after each command. Accepted original audits can be supplied through `--reuse-audit`; the verifier authenticates both the original source and object hashes before copying an object. The checked [original packet audit](packet_verification.json) compiled `Packet.lean` freshly and reused 159 exact accepted dependencies. No audit or before-command manifest is synthesized after compilation.
