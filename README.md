# WAN-CHAN

WAN-CHAN is a research pipeline for finding and verifying tensor ranks of
bilinear maps over finite fields. It uses a Boolean satisfiability (SAT)
solver to search for short formulas and the Lean proof assistant to check
mathematical arguments about them.

The name comes from the Japanese work わんちゃん (wan-chan), which is an
affectionate term for a puppy. The idea is that WAN-CHAN fetches exact
tensor ranks upon request like a puppy fetches a stick.

## What tensor rank measures

The ordinary tensor rank of a bilinear map `μ` is the smallest number `r`
of scalar products in a formula of the form

```text
μ(a, b) = sum_{i=1}^r α_i(a) β_i(b) w_i
```

Here `α_i` and `β_i` are independently chosen linear forms on the two
inputs, and `w_i` is a fixed output vector. An explicit formula with `r`
terms gives an upper bound. A proof excluding every shorter formula gives
the matching lower bound.

Write `F_q` for the field with `q` elements. For input polynomials of degree
less than `n`, `C_n(q)` reduces the product modulo `x^n - 1`, `T_n(q)`
reduces it modulo `x^n`, and `P_n(q)` retains the full product.

## Released results

Here are the results that have been produced by WAN-CHAN so far and are
recorded in this repository.

| Target | Ordinary rank | Verification |
| --- | ---: | --- |
| `C_6(2)` | 12 | Lean proof and an independently checked rank-11 refutation. [Result](results/C_6_2/SUMMARY.md) |
| `T_6(2)` | 14 | Lean proofs of the mathematical constraints and an independent clause check of the rank-13 refutation. [Result](results/T_6_2/SUMMARY.md) |
| `P_6(3)` | 15 | Lean proof and an independently checked rank-14 refutation. [Result](results/P_6_3/SUMMARY.md) · [Reproduce](results/P_6_3/rank_15_certification/reproduce.md) |
| `P_6(2)` | 17 | Lean proof that checks a finite case analysis and a 17-term formula. [Result](results/P_6_2/SUMMARY.md) · [Reproduce](results/P_6_2/rank_17_certification/reproduce.md) |

The catalogue gives the definitions and bounds for other study targets.
[Algebra catalogue](ALGEBRAS.md).

## Quick start

From the repository root, use Python 3 to check the 17-term formula for
`P_6(2)`.

```sh
python3 proofs/P_6_2/rank_17_upper_bound/verify.py
```

A passing run checks all 396 tensor coefficients and all 4,096 ordered
input pairs. This establishes the upper bound of 17. To check the exact
rank, follow the release instructions to also verify the lower bound.
[Rank-17 reproduction guide](results/P_6_2/rank_17_certification/reproduce.md).

Baseline encoding, search and native witness checks can run from the
compact checkout. For a Lean build or a certificate replay that uses
archived files, restore the relevant verification packs in a scratch checkout
first. Each reproduction guide gives the toolchain and commands for that
result. [Verification pack guide](lean/README.md).

## How a search becomes a rank result

1. **Encode a proposed formula.** The encoder represents a fixed number
   of terms as a set of Boolean clauses. A satisfying assignment gives
   coefficients for a formula, which a witness checker evaluates against the
   original bilinear map.
2. **Justify any added constraints.** Mathematical arguments can help the
   solver by deriving properties of all candidate formulas or choosing
   representatives among equivalent formulas. The verification record
   explains why these constraints preserve the existence of a formula for
   the stated target.
3. **Check the lower bound.** A SAT-based lower bound combines the link from
   formulas to clauses with a replayable proof that the clauses cannot all
   be satisfied. A direct Lean proof can establish a lower bound by checking
   a mathematical argument and its finite cases. Each result report records
   the methods it uses.

The research workflow assigns search, mathematical proofs, Lean
verification and literature review to separate roles.
[Research process](PROCESS.md).

## Repository guide

| Directory | Contents |
| --- | --- |
| `code/` | Encoders, search drivers and certificate replay tools |
| `proofs/` | Mathematical arguments, explicit formulas and native checkers |
| `lean/` | Formal proofs, generated source packs and restoration instructions |
| `results/` | Per-algebra results, verification records and reproduction guides |
| `references/` | Literature used in the research |

WAN-CHAN is pre-release research software developed by TANUKI-CD.
[TANUKI-CD](https://tanuki-cd.com).

## License

The repository contents outside `references/` are released under the
[MIT License](LICENSE). The references carry their own licenses.
