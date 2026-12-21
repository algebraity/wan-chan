# Generic minimal pair-product independence

`MinimalPairs.lean` proves that every full pair-product family AB, AC and BC
in a minimal ordinary binary tensor decomposition is linearly independent.
It accepts an arbitrary decomposition of length r and the exact ordinary
minimality premise `r≤rank(D.eval)`. It applies to all dimensions and retains
zero factors and repeated original terms in the statement; minimality itself
rules out any resulting nonzero pair relation.

The proof writes an arbitrary binary linear relation as the sum over its
nonzero coefficient support. If that support is nonempty, the existing exact
absorption theorem removes one original term, producing an ordinary
decomposition with r−1 terms. The ordinary rank lower bound contradicts that
shorter expression. The other two pair families follow by actual whole-mode
permutations, without any symmetry hypothesis on the tensor.

This strengthens the older pairwise-distinctness result and supplies the
minimality step used in the reviewed P3/H4 pencil obstruction. The actual
nine-to-eight physical pencil embedding, actual pencil rank lower bound and
final full point contradiction remain separate Lean obligations. The complete
P3/H4 obstruction is not claimed formalized by this source.

`ZeroSlices` proves that every original factor of a minimal decomposition
vanishes at an input where its full tensor contraction is zero. `Absorption`
constructs the exact r−1-term expression from a nonzero original full AC
relation, preserving all retained A and C factors and changing only B. Its
main theorem proves that if rank(D.eval)≥r−1 and the original nonzero B(x),
C(z) words lie on zero middle/third slices, both original words are supported
at the same unique slot k and original A_k=0. This is the complete generic
minimality core of the analytic proof. Its precise scope is documented in
[TWO_ZERO_SLICES_LEAN_SEMANTICS.md](../../../proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/TWO_ZERO_SLICES_LEAN_SEMANTICS.md).

All three public theorems have exactly the standard three axioms, with no
new native premise. `minimal_pairs_verification.json` records the exact fresh
source replay and transitive pins. The separate complete generic core replay
is recorded in `two_zero_slices_verification.json`. No CNF, production formula, search state
or global rank conclusion changes. See the matching
[semantic explanation](../../../proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/MINIMAL_PAIRS_LEAN_SEMANTICS.md).


## Actual physical contexts and original slots

`Contexts.lean` kernel-checks all 144 physical pencil/radical/positive-coefficient records. `OriginalSlots.lean` constructs the actual pencil from nine original slots and proves the scoped conditional contradiction, including full coefficient, count, and tight-slice bridges. Its explicit original-factor hypotheses still require a complete normal-form coverage bridge before this can be called the complete P3/H4 obstruction. Frozen receipts are `physical_context_verification.json` and `original_slots_verification.json`; see `PHYSICAL_CONTEXTS_LEAN_SEMANTICS.md` in the matching proof directory.


`HWords`, `GWord` and `PreciseInterface` derive the original H4 count and active-term witness and the nonzero selected G word from full structural normal-form data. `structural_interface_verification.json` records their fresh composition over ten authenticated preceding fresh objects. See `STRUCTURAL_INTERFACE_LEAN_SEMANTICS.md` in the matching proof directory for the exact remaining structural and coverage hypotheses.
