# Independent review of the union of four existing output flags

The exact packet requires at least eleven of fifteen tails to have a true
flag among the existing queries `65,72,80,96`. It adds 3,003 positive clauses
with twenty existing flag literals each, totaling 60,060 literals, and
allocates no variable or XOR gate. The ceiling remains 12,352. The immutable
[packet binding](agent4_packet_binding.json) authenticates the mathematical
scope, actual flag meanings, completed joint theorem, and compiler objects.

The [mathematical proof](proof.md) concerns the actual residual tensor with
two independent six-coordinate inputs and all seven output coordinates.
Its entry is one exactly when the integer sum `i+j=k`, for input indices
zero through five and output indices zero through six. Degree six is
retained and degrees above six vanish. The fixed two canonical full terms
vanish when both inputs are restricted to these six coordinates, so the
same fifteen original tail triples compute this actual residual product.
No output projection is taken here.

For output covector `q`, the contraction matrix is
`Kq(i,j)=bit_q(i+j)` when `i+j≤6`, and zero otherwise. Contracting an exact
ordinary formula expresses it as a sum of rank-one matrices over the
summand indices where `q(c)=1`. Its rank is at most the number of these
indices. An actual invertible minor of size `n` therefore proves that at
least `n` of the original summands have this true evaluation. This argument
allows independent first and second factors, zero factors and outputs,
and repeated summands.

The four covectors are independent because their distinct low coordinates
are zero, three, four and five. In nonzero four-bit coefficient order their
fifteen combinations are

```text
65,72,9,80,17,24,89,96,33,40,105,48,113,120,57
```

The corresponding actual inverse-minor lower bounds are ten sixes, four
fives, and one four, summing to 84. These are unchanged witnesses from the
[original residual certificate](../normalized_residual_support/certificate.json).
For each actual output `c`, put `e=(Q0(c),Q1(c),Q2(c),Q3(c))`. Linearity
identifies the fifteen evaluations with `h·e`. If `e=0` they all vanish;
if `e≠0` exactly eight of the fifteen nonzero four-bit `h` evaluate to one.
Pairing all sixteen `h` by translation at a nonzero coordinate proves this
count. Summing over the same tail indices gives `84≤8·union_support`, hence
integer union support at least eleven.

[Union.lean](../../../lean/T_7_2/residual_output_contractions/Union.lean)
uses exactly those fifteen actual query addresses, each `q−1`, in
`combinationMask`. `threshold_sum` checks their exact bound sum. The
existing universal `all_counts` applies the accepted inverse-minor support
theorem at each address to the same normalized exact formula.
`pointwise_count` kernel-checks the eight-count identity on every actual
seven-bit output word. `combination_count_sum` interchanges the finite sums;
`union_support` derives the integer lower bound. The formal theorem needs
the fifteen lower bounds, rather than an exact-rank or classification premise.

The old small-output XOR clauses fix each flag uniquely as the output bit
at zero, three, four or five XOR its bit six. These are precisely the four
actual evaluations in their existing order. `existing_flags_exact` derives
this fact from the retained XOR clauses, and the new union is explicitly
`out 0 s || out 1 s || out 2 s || out 3 s`. Thus the theorem constrains the
already assigned flags. It makes no new selection of flags or change to any
primary, comparator, coefficient gate or previous auxiliary variable.

Union support at least eleven means at most four tails have all four flags
false. It is equivalent to every five-tail subset containing a true flag.
The existing closed subset-cardinality theorem proves this equivalence.
Numerically the subsets are lexicographic increasing five-tail subsets.
Inside each clause, tail is the outer index and query is the inner index.
The actual flag variable is `12293+15*query+tail`. All sixty IDs from 12,293
through 12,352 occur, each as an existing positive flag. There are no primary
output literals, negative literals or fresh allocation in this packet.

The read-only [independent native/literal checker](verify_union_literals.py)
rebuilds all 127 actual contraction matrices and compares the saved minor
records to the original certificate. It checks all 7,354 two-order inverse
scalar entries, 534 kernel-vector equations, and each complete 64-word kernel.
This independently corroborates the exact rank table using both lower and
upper witnesses. Those extra upper/kernel witnesses are native mathematical
corroboration and are not hypotheses of the accepted Lean union theorem.
The exact-rank table does not enlarge this packet's clause scope to other
individual output queries.

The same checker compares all fifteen combination addresses, checks all
sixteen four-flag evaluation patterns, and checks the actual old XOR gate
clauses for every existing flag on all 128 output words and both candidate
flag values: 15,360 actual gate cases. It checks 1,920 actual output linearity
cases, every ordered clause against the unchanged candidate and public
certificate, and all 32,768 tail-union patterns. Exactly 1,941 patterns have
union support at least eleven. The production generator is not imported.

[Packet.lean](../../../lean/T_7_2/residual_output_contractions/Packet.lean)
constructs one final assignment satisfying shape, all fourteen first
comparators, the original coefficient circuit, projected-output triplets,
all nineteen monomial families, input caps four through seven, all four
old small-output XOR supports, the input caps eight through 63, and the
new union clauses. The production query function is fixed as the identity
on `Fin 4`. `output_union_same_final_formula_extension` derives every
condition from the same exact normalized primary words and the same `out`
flags. `ordinary_bound_iff_output_union_packet` zero-pads any original
ordinary formula of length at most seventeen and applies this extension.
The reverse implication uses the retained original circuit. All six
preceding packets are retained; input factor families stay independent,
and arbitrary outputs and original zero/repeated terms remain permitted.

The decisive [clean Root audit](../../../results/T_7_2/rank17/output_union_formal_verification.json)
has SHA-256 `c17531e6fcb41f26bcbb755b65ee094739e6bed64ca9227b1d5599189132b9c7`.
It records the full 149-source closure, 147 exact accepted original reuses,
and two fresh successful Union/Packet commands. The independent
[physical compiler checker](verify_union_bindings.py) rehashes every source,
every original accepted object, every copied reuse, the unique original
before-command manifests, and every actual imported source/object tuple.
The accepted original 149-source joint audit and 50-source universal Union
audit are checked separately. Object equality is physically compared,
with no inference from matching source hashes. Only `propext`,
`Classical.choice` and `Quot.sound` occur in the actual successful axiom
reports. The binding records the complete original tuples and object-version
commitments and distinguishes them from native corroboration.

The public [nine-field certificate](packet_literal_certificate.json) has
byte SHA-256 `c926d385eef859274a436e778f064a9318dc34d4951a005b73f711b1731cf92d`
and sorted compact mathematical SHA-256
`78d92a666eb0ec8711800e33857583d0c970105df39a8f0080d8ab3f8682575c`.
The unchanged unapproved candidate has byte SHA-256
`3f13e80409294a7a6f7426b36f31500745a4fe9548f5e5e652725f43824dacf2`.
The actual final Union object is
`29639c0864640cee1d22c140e3333e42853f58b3d5e0f33c2d1f3516f4dfa7c8`;
the actual final Packet object is
`6603c4a2a941530b1b20e422318f1f965fa0b4e1889a7f6839dcd806752be663`.

Lean is 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`; mathlib is
`d13f23b723b8a846827a245b89c10fc7d3f11612`.
[The semantic correspondence](../../../lean/T_7_2/residual_output_contractions/semantics.md)
includes fresh-source reproduction. This independent review runs neither
Lean nor a solver and makes no insertion, SAT/UNSAT, or exact-rank claim.
Every prior binding remains unchanged.
