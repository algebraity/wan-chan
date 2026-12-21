# Tail input hyperplane caps for the ordinary T7 formula

The checked endpoint extends an arbitrary ordinary coefficient formula of length at most 17 to one length-17 assignment satisfying the baseline circuit, bilateral socle shape, joint comparators, projected-output support, all nineteen monomial supports, the earlier four input multiplicity caps, the four small-output XOR supports, and the new tail input caps. Both input factors remain independent. Zero output vectors and repeated summands remain allowed.

For each mask `q = 8,...,63`, the actual root-199 hyperplane certificate has an earlier child of support bound 15. The full actual seven-dimensional tensor transport and coordinate containment are already proved by the closed internal lower-bound certificate. `high_first_support` therefore gives at least fifteen first-input covectors outside `{0,q}` in any coefficient-exact formula. Commutativity gives the corresponding second-input statement.

The root basis is the actual ordered coordinate basis `[1,2,4,8,16,32,64]`. `root_forms` checks its 49 scalar entries and proves symbolically that evaluation against this basis is the original input covector. No orbit census or external rank premise is used.

In the same bilateral formula, both canonical input masks are `64` and `1`, hence outside `{0,q}`. Every tail input lies in `1,...,63`. Splitting the actual seventeen-position count removes the two canonical positions and leaves at least thirteen of fifteen tails different from `q`. Thus no three tail positions can all equal `q`.

`different_word_exact` identifies `differentLow(word,q)` with the six-literal disjunction expressing `word != q` on the normalized input range. The subset-cardinality equivalence turns the support count into every three-tail clause. This yields `2 * 56 * choose(15,3) = 50,960` signed clauses and `50,960 * 18 = 917,280` literals, with no new variables. The scope uses all three-tail subsets in both input families; masks 2 and 3 and consecutive-window alternatives are outside this packet.

`tail_same_final_formula_extension` constructs all retained predicates on the same final primary assignment, comparator witnesses, original circuit auxiliaries, and existing small-output flags. `ordinary_bound_iff_tail_packet` proves both directions. Its production specialization uses `chosen = (fun q : Fin 4 => q)`, so the four output-flag families are precisely those already used by the preceding packet. The reverse direction follows directly from the retained original circuit.

The matching mathematical proof precedes the Lean implementation: [proof.md](../../../proofs/T_7_2/residual_hyperplane_tail_caps/proof.md) and [full subset scope](../../../proofs/T_7_2/residual_hyperplane_tail_caps/full_subset_scope.md). The exact numeric rows are the [literal certificate](../../../proofs/T_7_2/residual_hyperplane_tail_caps/packet_literal_certificate.json). The native literal review and any solver insertion are separate from this Lean compilation.

The successful complete dependency audits are [core_verification.json](core_verification.json) and [packet_verification.json](packet_verification.json). They pin the actual sources before commands, record the exact imported regular objects, rehash sources and inputs afterward, and preserve the original successful producer versions for every reused object. All reported theorem axioms belong to `propext`, `Classical.choice`, and `Quot.sound`.

A fresh check using only the public sources is:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_hyperplane_tail_caps/Packet.lean \
  --build .work/reproduce_T7_tail_caps/olean \
  --output .work/reproduce_T7_tail_caps/verification.json
```

Use a new empty build and output path. The verifier pins Lean 4.34.1 (commit `5045d0056413266e57c625dcd7c365b10e377c52`) and mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. This mathematical endpoint does not itself assert solver insertion or a rank-17 obstruction.
