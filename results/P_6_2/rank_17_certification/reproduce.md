# Reproducing the ordinary rank certificate for P_6(2)

Run commands from the repository root. Generated objects, logs and new audit files belong in a new directory under ignored `.work`.

In a scratch checkout, restore the generated Lean sources, proof data
and audit records first. [Verification pack guide](../../../lean/README.md).

```sh
for tree in lean proofs results; do
  python3 lean/source_packs.py restore P_6_2 --tree "$tree" --into .
done
```

## Fresh public Lean verification

[The release entry point](../../../code/P_6_2/verify_rank17_release.py) freshly compiles every transitive public repository dependency of [Complete.lean](../../../lean/P_6_2/rank_17_certification/Complete.lean). It uses no retained project objects or private proof audits. It requires Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, and a matching built mathlib at revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. `--lean` and `--mathlib` can select matching installations.

```sh
python3 code/P_6_2/verify_rank17_release.py \
  --build .work/reproduction/P_6_2/rank17/olean \
  --output .work/reproduction/P_6_2/rank17/formal_verification.json
```

Choose a new empty build directory and a new output path for each run. The complete finite certificate is substantial; fresh compilation rechecks all raw census and failed-tree record predicates. The audit records the pinned toolchain, every successful compiler command and source/object digest, a fresh scratch Lean check assigning all five actual theorems to their exact unconditional types, their axiom reports, and a final check that the sources and output objects stayed unchanged. Only `propext`, `Classical.choice` and `Quot.sound` are accepted.

The underlying fresh checker can also be invoked directly:

```sh
python3 code/P_6_2/verify_extended_formalizations.py \
  --extra P_6_2/rank_17_certification/Complete.lean \
  --build .work/reproduction/P_6_2/rank17-direct/olean \
  --output .work/reproduction/P_6_2/rank17-direct/formal_verification.json
```

## Exact endpoint types

The five declarations in `TanukiP62.RankSeventeenCertification.Complete` have no finite-certificate arguments. Here `VecIn = Fin 6 → F2`, `VecOut = Fin 11 → F2`, and `coefficientExact` is exact reconstruction of the ordinary coefficient tensor. The two input-factor families `u` and `v` are independently quantified.

```lean
no_sixteen :
  ¬ ∃ (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut), coefficientExact u v w

ordinary_coefficient_rank_at_least_seventeen {r : Nat}
  (u v : Fin r → VecIn) (w : Fin r → VecOut) :
  coefficientExact u v w → 17 ≤ r

ordinary_full_polynomial_rank_at_least_seventeen {r : Nat}
  (u v : Fin r → VecIn) (w : Fin r → VecOut) :
  (∀ x y : VecIn, outputPolynomial (reconstructed u v w x y) =
    inputPolynomial x * inputPolynomial y) → 17 ≤ r

ordinary_rank_exact_seventeen :
  (∃ (u v : Fin 17 → VecIn) (w : Fin 17 → VecOut), coefficientExact u v w) ∧
  (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut),
    coefficientExact u v w → 17 ≤ r)

full_polynomial_rank_exact_seventeen :
  (∃ (u v : Fin 17 → VecIn) (w : Fin 17 → VecOut),
    ∀ x y : VecIn, outputPolynomial (reconstructed u v w x y) =
      inputPolynomial x * inputPolynomial y) ∧
  (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut),
    (∀ x y : VecIn, outputPolynomial (reconstructed u v w x y) =
      inputPolynomial x * inputPolynomial y) → 17 ≤ r)
```

The actual accepted raw-stream getter and all 2,431 saved-weight graph exclusions instantiate the [complete code-cover composition](../../../proofs/P_6_2/final_code_cover_composition/proof.md). The [endpoint corollary](../../../proofs/P_6_2/rank_17_certification/rank_endpoint_corollary.md) supplies arbitrary-length zero-padding, the genuine full-polynomial equivalence and the matching seventeen-term witness.

## Independent upper-witness corroboration

[The public Lean witness](../../../lean/P_6_2/rank_17_upper_bound/Witness.lean) proves all 396 coefficient identities and consequently the polynomial product for all inputs. Its independent native verifier checks those 396 identities and all 4,096 pairs of six-bit input vectors:

```sh
python3 proofs/P_6_2/rank_17_upper_bound/verify.py
```

The release entry point runs this verifier after the full Lean check and records it as native corroboration. The formal upper bound is the imported public Lean theorem.
