# Lean semantic verification of the nonzero-only regular-nilpotent floor

This formalization matches [the analytic proof](../../../proofs/sl3_F_2/floor8_nonzero17/README.md). It strengthens the existing regular-direction theorem by removing both its nonzero and pairwise-distinctness hypotheses. The resulting theorem is a necessary condition on every exact 17-term decomposition; the tensor-rank interval remains 17–19 until the separate contradiction chain is completed.

`Main.lean` proves

```lean
Sl3Rank.Sl3.floor8_regular17_unconditional
  (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17)
  (hD : D.eval = T) (m : Fin 3) :
  ∀ z ∈ regNilL, 8 ≤ cwWt D m (Bits.vec 8 z)
```

`floor8_all17` combines this with the previously proved order-7 floor, covering all 66 listed directions. The actual bracket tensor `T` and trace tensor `tau` are the existing tensors attached to Mathlib's `sl₃(F₂)`. The three families in `cwWt` are `a`, `b`, and `G c`; the invertible Gram matrix is explicitly handled by `famT_ne_zero`.

`minimal_factors17/Main.lean` proves that an `r`-term decomposition satisfying `r ≤ rank(D.eval)` has three nonzero factors in every term. It erases any putative zero summand and obtains rank at most `r−1`. For `r=17`, the existing rank lower bound discharges the premise. This supplies nonzero factors without assuming distinctness.

`Local.lean` re-proves the existing local MacWilliams argument with separate premises: nonzero columns are needed for dual distance greater than 1; distinctness is needed only for dual distance greater than 2. At dual distance 2, the first moment is exactly zero and all higher moments are nonnegative. Its proof uses the existing character-sum/MacWilliams and exact Farkas soundness theorems; no numerical optimizer result enters Lean.

`Data.lean` integer-scales the two rational certificates from the analytic result. `Checks0.lean` through `Checks3.lean` recompute the existing `floor8Check` at each of 42 regular directions, for proposed weights 6 and 7, dual distance 2 and flag floor 6. All 84 closed checks use `decide +kernel`. In particular they check the plane witnesses and the exact finite LP. `Main.lean` connects these checks to the existing certified pencil ranks, the flag floor, and the contraction floor, then excludes weights 6 and 7.

All modules compiled with Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, and pinned mathlib commit `d13f23b723b8a846827a245b89c10fc7d3f11612`. No `sorry` is present. `Axioms.lean` prints the precise dependency audit; `verification.json` records source hashes and the inherited native axiom names.

The final theorem uses the standard Lean/mathlib axioms and 73 inherited native-check axioms: 70 pencil certificates, the two original centralizer LRAT checks establishing rank at least 17, and the existing 12-term E12 LRAT check establishing the flag floor. The new 84 finite Farkas checks introduce no native axiom. Thus this strengthens the existing theorem within its explicitly documented native-check trust base.

The numeric direction lists are inherited from the verified pencil/floor data. The independent analytic verifier additionally recomputes their physical matrix nilpotency and confirms that they are the 42 regular-nilpotent directions in the stated matrix basis. The theorem itself quantifies over the explicit `regNilL` list; no external classification theorem is assumed for the weight inequality.
