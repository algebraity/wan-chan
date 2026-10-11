# Ordinary rank at most fourteen for the genuine truncated quotient

**Status: CHECKED.** `Witness.lean` passed Lean 4.34.1 with mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`. The successful source/object
binding and four axiom audits are in [verification.json](verification.json).
The concluding theorems use only standard `propext`, `Classical.choice`, and
`Quot.sound`; no custom axiom, `sorry`, or native decision oracle is used.

The object is ordinary multiplication in F2[x]/(x^6), with basis
1,x,x^2,x^3,x^4,x^5. The imported
[genuine quotient semantics](../encoding_semantics/semantics.md) proves the
actual `AdjoinRoot (X^6)` basis equivalence, nilpotent quotient relation, and
coefficient/multiplication equivalence. Every quotient input and output is
represented uniquely, and every ordinary input linear functional is a
coefficient dot product.

`alphaMasks`, `betaMasks`, and `gammaMasks` record fourteen explicit triples.
Bit i is coefficient i in the monomial basis. First and second masks define
independent scalar linear forms; the third mask is an actual output vector,
without reversal. This witness is asymmetric and has repeated first forms,
both allowed by ordinary tensor rank.

`coefficients_exact` checks all 216 actual-field equations

    sum_s alpha_s(i) * beta_s(j) * gamma_s(k) = [i+j=k]

by ordinary kernel `decide +kernel`. The mode skips duplicate elaborator
evaluation and still checks the decision proof in the kernel. Correctness
therefore does not depend on an external certificate parser, its notation,
or the algorithm that originally found the witness: the literal field
coefficients in this file are checked against the requested tensor.

`all_products` invokes the proved coefficient expansion to reconstruct every
pair of coordinate inputs. `quotient_products` combines this with genuine
quotient multiplication. These are universal proofs, not claims based only
on sampled inputs. `ordinary_rank_at_most_fourteen` supplies the resulting
explicit ordinary fourteen-term formula. This is an upper bound only; it
does not exclude thirteen terms or establish a lower bound.

The authenticated MIT-licensed source certificate and independently checked
coefficient/product data are documented with the matching analytic witness
under `proofs/T_6_2/rank_14_upper_bound` and reference provenance under
`references/T_6_2/wang_2026`. Independent Python coefficient checks and all
4096 input pairs corroborate the Lean proof; they are not trusted premises.
No published rank theorem or cyclic quotient/CRT result is used.

Compile the imported truncated quotient object first, then this file with
that object directory and the pinned mathlib/package objects on `LEAN_PATH`.
The audit gives the actual one-thread invocation, source hashes before and
after compilation, compiled-object hash and timestamps. Toolchain and
generated objects remain scratch infrastructure.
