# Explicit ordinary seventeen-term upper bound for P_6(2)

**Status: CHECKED.** [Witness.lean](Witness.lean) kernel-checks every one of the
396 actual ZMod2 coefficient identities for the seventeen literal triples in
[witness.json](../../../proofs/P_6_2/rank_17_upper_bound/witness.json).
[verification.json](verification.json) binds the successful unchanged-source
compile and object hash, together with the polynomial dependency audit. All
printed final axioms are the standard propext, Classical.choice and Quot.sound.

The literal `alpha` and `beta` rows have six coordinates each, and `gamma`
has eleven coordinates. Outputs retain degrees zero through ten.
`coefficients_exact` is the actual unrestricted coefficient predicate from
the checked [full-polynomial semantics](../encoding_semantics/semantics.md).
`all_products` computes every genuine coordinate product, and
`genuine_products` identifies its output with actual polynomial multiplication
for all inputs. `ordinary_rank_at_most_seventeen` gives the explicit ordinary
formula existence statement.

The two input tables are specified separately and happen to agree for this
one upper witness. The ordinary formula type and lower-bound circuit quantify
over independently arbitrary first and second covectors. The proof uses the
literal field identities and the complete polynomial semantics; source
authors, extraction code and numerical verification supply no correctness
premise. Agent 2's [complete proof](../../../proofs/P_6_2/rank_17_upper_bound/proof.md)
and [independent native verifier](../../../proofs/P_6_2/rank_17_upper_bound/verify.py)
corroborate the same full ordinary product. This record proves rank at most
seventeen and does not assert rank-sixteen exclusion or a CDCL event.
