The [analytic construction](proof.md) permits every quotient rank from zero
through five. A positive-rank column basis is chosen from actual tail columns,
ordered and padded by repeating the last selected column while its extra
coordinate rows are zero. The zero matrix uses actual column zero five times.
Thus no nonzero-column, rank-five or independent-product premise is needed.
Reselecting the factor coordinates and their dependent gates preserves the
formula and all pre-Hankel variables, including every forced first quotient
XOR state; arbitrary previous factor coordinates need not remain unchanged.

The independent [literal verifier](independent_verify.py) checks all 325 old
first-XOR entries against their actual baseline input-pair atoms, and matches
all 3,957 ordered new clauses at two fresh-variable offsets. Its
[record](agent4_review.json) confirms exactly 65 fresh selectors, 125 old
factor bits and 325 old quotient states, with 11,219 signed literals.
It also checks all 8,192 one-hot assignments, both local gate truth tables,
all 169 adjacent selected-index pairs, and all 2,380 actual index-padding
scopes. Equal indices and the rank-zero choice are explicitly permitted.

The concrete field-to-clause mapping agrees with the stated selector order
and existing first-XOR allocation. Certified use still requires the generic
Lean column-basis and joint factor-reselection theorem. This native and manual
review establishes no new tensor-rank result and does not claim formal
verification of that pending theorem.
