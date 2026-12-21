# Fresh upper-witness verification

The current [public checker](../../../code/T_7_2/verify_formalizations.py) selects an additional complete public dependency closure with `--target`. With the pinned Lean 4.34.1 and built mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`, run from the repository root using new scratch paths:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/rank_18_upper_bound/Witness.lean \
  --build .work/reproduce/T_7_2/upper18-current/olean \
  --output .work/reproduce/T_7_2/upper18-current/verification.json
```

Omit `--reuse-audit` to recompile every actual public dependency. The checker records genuine source pins and actual imported objects before each compiler command and rehashes them afterward. The existing [ten-source accepted audit](verification.json) records its own successful original compiler commands and remains unchanged. The `--extra` invocation in its original [semantic correspondence](semantics.md) described the producer interface then used; this additive note supplies the current `--target` spelling. No theorem, witness or accepted object was changed by that interface update.
