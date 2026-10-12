# Independent same-assignment and literal review

The [independent verifier](independent_verify.py) and [record](agent4_review.json) identify all 325 old first-XOR atoms from the actual equal-degree pair-product gates, using the complete twenty-five-row quotient order. All 1,625 old factor-AND scopes identify the 125 left-factor atoms. The emitted clauses match exactly at two starting variable counts: thirteen nonzero quotient-column clauses followed by five nonzero selected-factor-column clauses, with zero fresh variables, eighteen clauses and 450 signed literals.

The [analytic proof](proof.md) is a same-assignment implication. Focused avoidance and actual nonzero input rows force every actual quotient column to be nonzero. The existing selector guards identify each factor column with a selected actual quotient column. Repeated selections therefore remain valid, and no independence or rank-five equality is needed. Every primary and auxiliary value is retained.

The complete formal import closure and joint ordinary-formula correspondence are authenticated in the separate [formal binding](agent4_formal_binding.md). This literal review makes no satisfiability or tensor-rank claim.
