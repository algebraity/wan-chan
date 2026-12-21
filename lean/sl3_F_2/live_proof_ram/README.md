# Lean rejection of the synthetic false-empty LRAT control

`FalseEmptyControl.lean` reproduces the parent-provided SAT formula with clauses `[1,2]`, `[-1]`, `[2]`, and `[3]`. Its explicit assignment makes DIMACS variable1 false and variables2/3 true. `sat_control` checks every clause in the Lean kernel.

The synthetic certificate is:

```
5 2 0 2 1 0
5 d 1 0
6 2 0 5 0
6 d 5 0
7 0 6 3 0
```

The parent measured that the legacy external `lrat-check` accepted this false empty-clause derivation. Lean's runtime `Reflect.verifyCert` returns `false`. `false_empty_rejected` independently proves that exact equality in the kernel: acceptance would imply UNSAT by the already verified `Reflect.verifyCert_correct`, contradicting the explicitly checked satisfying assignment. The exact theorem axiom set is standard3: `propext`, `Classical.choice`, and `Quot.sound`. This rejection theorem introduces no native evaluation premise.

Direct `decide +kernel` evaluation of the string entry point got stuck. The rejection theorem therefore uses the checker's proved soundness and SAT model; the separate runtime result records the measured parser/checker behavior. This control does not replay any existing solver certificate and does not alter the certified lower18 bound or the current production formula. New retained histories require the separately documented strict static checking and exact Lean replay before any rank conclusion.

`verification.json` records the exact source identity, compiler result, runtime output and axiom audit. The synthetic false certificate is a test input, not a generated proof history.
