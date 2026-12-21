The checked baseline is equivalent to ordinary tensor rank at most seventeen
for multiplication in \(\mathbb F_2[x]/(x^7)\). Its two families of input
linear functionals are independently quantified, its quotient-valued outputs
are arbitrary, and zero and repeated terms are permitted. No sorting,
socle, nonzero or symmetric-factor condition is imposed. This review asserts
encoding equivalence, not satisfiability or a rank lower bound.

The [actual quotient formalization](../../../lean/T_7_2/encoding_semantics/Quotient.lean)
proves the seven-dimensional monomial basis and \(x^7=0\). Its target is
\([i+j=k]\) for every \(i,j,k<7\). Thus all 343 coefficients are checked,
including zero products when \(i+j\ge7\).
[ActualForms.lean](../../../lean/T_7_2/encoding_semantics/ActualForms.lean)
proves both directions for arbitrary actual quotient-space linear functionals
and quotient outputs. The coordinate representation omits no ordinary
algorithm. Zero padding includes every natural length below seventeen,
including zero, so the one seventeen-slot circuit covers the entire bound.

The primary IDs are \(1+7s+i\), \(120+7s+j\) and \(239+7s+k\),
partitioning IDs 1 through 357. Pair AND gates have IDs
\(358+49s+7i+j\). For \(h=49i+7j+k\), the coefficient block starts at
\(1191+32h\): seventeen successive term AND gates and fifteen XOR states.
Term zero initializes the chain; terms one through fifteen define its states;
the final two clauses add term sixteen and force \([i+j=k]\).

The [independent literal checker](verify_baseline_literals.py) reconstructs
every ordered clause directly from these closed-index formulas and checks
every gate truth case. It reproduces the exact CNF digest
`d67e71b46a6c3538e5dec7675b15ee2fef21e5854252420e1f665158769ae734`:
12,166 variables, 41,258 clauses, 833 pair AND gates, 5,831 term AND gates,
5,145 XOR states and 686 final parity clauses. Every auxiliary is fresh and
follows both operands. There are 343 coefficient equations and 28 nonzero
target bits. The exact signed clauses agree with the Lean AND, XOR and final
parity definitions. Their disjoint allocations identify all abstract circuit
variables with the emitted integers and preserve both directions of the
auxiliary-extension theorem.

The [root's fresh audit](../../../results/T_7_2/rank17/base_formal_verification.json)
checks the complete nine-source public closure. Each actual project input
was pinned before its compiler command and rehashed afterward. The
[independent binding](agent4_baseline_binding.json) authenticates these
manifests, all source/object pairs, the earlier Agent 3 audit and the exact
executable clause/source binding. All nine earlier object digests differ
from the root's selected object digests; both successful versions are
preserved, and no byte equality is inferred from equal source hashes.
Only `propext`, `Classical.choice` and `Quot.sound` are reported.

With the generated baseline available, run the independent read-only check
from the repository root:

```sh
python3 proofs/T_7_2/encoding_semantics/verify_baseline_literals.py \
  --cnf .work/agent1/T_7_2/baseline/T7_rank17.cnf
```

This review launches no solver or new Lean compiler. A verified solver result
and any additional normalized clauses require separate evidence.
