# Reproducing the explicit representative reduction

The accepted compiler is Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, with Mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. The byte-identical original successful audits retain actual commands, source/object pins, before-compilation imports and standard-axiom reports:

| Source | Original producer audit |
|---|---|
| `Transport.lean` | [transport_verification.json](transport_verification.json) |
| `Maps.lean` | [maps_verification.json](maps_verification.json) |
| `Global.lean` | [global_verification.json](global_verification.json) |

The final original scope includes all 27 project sources with one fresh final check and 26 exact accepted reuses. Each selected dependency producer has an actual original before manifest. The finite map producer checks both directions of every coefficient identity and both orders of every inverse matrix equation. Accepted sources and successful producer audits remain frozen.

An independent fresh reproduction uses a new empty private build:

```sh
python -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_constant_slice_isotopies/Global.lean \
  --build .work/reproduce_constant_isotopies_001/olean \
  --output .work/reproduce_constant_isotopies_001/verification.json
```

The literal kernel checks can take several minutes. For exact reuse, provide accepted original producer audits with repeated `--reuse-audit` arguments; the verifier requires the same source bytes and original regular object bytes before reuse. The final audit names its exact selected original producers. Reused records are not fresh checks, and no retained before manifest may be overwritten or reconstructed.

The separate read-only finite corroboration is:

```sh
python -B proofs/T_7_2/residual_constant_slice_isotopies/verify.py
```

It verifies all literal maps and inverse matrices, their tensor identities on all input pairs, and the additional analytic family calculations. Its finite receipt does not replace generic Lean transport or establish a solved representative or a full rank conclusion.
