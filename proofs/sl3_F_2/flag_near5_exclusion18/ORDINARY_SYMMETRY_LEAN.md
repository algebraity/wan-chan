# Ordinary restriction transport for the remaining finite cases

`lean/sl3_F_2/flag_near5_exclusion18/OrdinarySymmetry.lean` proves a reusable
ordinary-factor transport theorem. It maps all three families by one of the
sixteen previously checked actual stabilizer maps, applies one whole-term
permutation to all families, and optionally swaps the two opposite modes.
The canonical 4 by 7 by 7 target is preserved. Preservation of the displayed
first list is an explicit finite equality to be checked by each caller.

For each opposite mode, the caller checks that every basis vector of its
entire source domain maps into the corresponding target span. Linear span
induction then transfers every actual full factor, including zero factors
and arbitrary repetitions. No independent changes of opposite coordinates,
rank-one surjectivity assumption, or global minimum-weight premise is used.

All four exported transport lemmas compiled with exactly the standard three
axioms. The module does not close a new actual representative by itself;
its finite stabilizer, permutation and domain premises remain explicit
until instantiated in the remaining representative proofs.
