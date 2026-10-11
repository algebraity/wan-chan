# Semantic verification: summand sorting

The complete mathematical proof is [proof.md](../../../proofs/C_6_2/summand_sorting/proof.md).
`Sorting.lean` was checked successfully with the official Lean 4.34.1 release
(commit `5045d0056413266e57c625dcd7c365b10e377c52`). It imports only `Std`.
There are no `sorry` declarations or user-added axioms. `#print axioms
sorted_solution_exists` reports only the ordinary Lean axioms `propext` and
`Quot.sound`; it does not report `sorryAx`.

## Exact correspondence

A `Term` stores three integer masks `alpha`, `beta`, `gamma`. Bit `i` of
`alpha` is the coefficient of the first input linear form at basis vector
`x^i`, and the other masks have the analogous second-input and output roles.
For `i,j,k : Fin 6`, `termCoeff` is the AND of these three bits. `coeff` is
XOR of these coefficients over every complete row of the list. Therefore it
is exactly the coefficient of a sum of ordinary rank-one F₂ tensors.
The hypothesis of `sorted_solution_exists` gives all 216 coefficient
equalities with the cyclic convolution tensor: true iff `k=(i+j) mod 6`.

`sortTerms` sorts the **whole** rows by the integer first-input mask. It
never changes the matching between the three factors of a summand.
`sort_permutation` uses the library's proved merge-sort permutation theorem.
`permutation_preserves_coeff` proves that a permutation preserves the XOR
fold, using only XOR associativity and commutativity. `sort_preserves_length`
proves that the number of rows is unchanged. `sort_nondecreasing` proves
nondecreasing integer order of the first-input masks, using transitivity
and totality of the natural-number order. Equality is allowed.

The final theorem constructs a sorted list of length `r` satisfying exactly
the same 216 equations from any unsorted solution of length `r`. Zero rows,
zero factor masks, and repeated masks are allowed throughout. There is no
symmetry restriction between the two input factors. It follows that adding
adjacent inequalities `alpha[s] <= alpha[s+1]` preserves satisfiability.
For the solver these inequalities must use unsigned masks with bit `i`
weighted by `2^i`; any Boolean comparator used to implement them needs its
own implementation check. This theorem proves the mathematical reduction,
not the source-level correctness of a CNF comparator.

## Reproduce

From the repository root, run:

```
.work/agent3/lean-4.34.1-linux/bin/lean lean/C_6_2/summand_sorting/Sorting.lean
```

The compiler is scratch infrastructure, intentionally outside the tracked
proof directories. An independently installed Lean 4.34.1 can run the same
file without mathlib or other packages.

## Exact six-bit comparator

`Comparator.lean` also compiles successfully with Lean 4.34.1. Its final
`comparator_exact` theorem reports only `propext` and no `sorryAx`.
It represents a six-bit unsigned input word as `Fin 64` and reads bit `i`
with `Nat.testBit`. Its nine auxiliaries are five XOR differences at bits
5 through 1 and four conjunctions of equality prefixes. The six clauses
forbid `x_j=1,y_j=0` when all higher bits agree. The top-bit clause has no
prefix condition. This is exactly the allocation/logic implemented by
`code/C_6_2/constraints.py::ordered` at word length six: 20 XOR clauses,
12 AND clauses, and six order clauses, totaling 38.

The proof uses the independently verified gate equivalences from
`Gates.lean` to show that every satisfying auxiliary assignment gives
exactly the canonical equality prefixes. It then proves, by kernel
`decide` over all 4096 pairs, that the six primary clauses accept precisely
when the first unsigned word is at most the second. Conversely it explicitly
constructs the canonical auxiliary assignment for each ordered pair.
Therefore the theorem proves both directions, including existence of an
extension for every allowed primary assignment. Signed literals passed
into the AND gate are represented by Boolean negation in this proof.

The local reproduction command compiles the imported gates into scratch:

```
mkdir -p .work/agent3/olean/C_6_2/encoding_semantics
.work/agent3/lean-4.34.1-linux/bin/lean -o .work/agent3/olean/C_6_2/encoding_semantics/Gates.olean lean/C_6_2/encoding_semantics/Gates.lean
LEAN_PATH=.work/agent3/olean .work/agent3/lean-4.34.1-linux/bin/lean lean/C_6_2/summand_sorting/Comparator.lean
```

The correspondence with the Python source was reviewed manually against the
same nine gate definitions, and Agent 1 additionally exhaustively checked
the actual emitted clauses on all 4096 input pairs. Lean does not parse or
verify the Python source itself.
