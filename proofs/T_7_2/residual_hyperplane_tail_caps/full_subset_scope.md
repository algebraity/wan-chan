# Full-subset scope for masks eight through 63

This scope specializes the complete
[tail-cap proof](proof.md) to the 56 rows with \(8\le q\le63\)
in [caps_table.json](caps_table.json).
For each q, and for each of the first and second input families,
use every three-element subset of the fifteen actual tails.
The tail indexed s occupies full-formula position s+2.

For each subset \(\{i,j,k\}\), the clause is the disjunction
of all six actual bit inequalities of each of the three
input words to q. Equivalently it says that at least one of
those words differs from q. This is precisely the cap of
two occurrences, without using first-family sortedness to
reduce the subset scope.

There are two families, 56 masks and
\(\binom{15}{3}=455\) subsets per family and mask:

\[
2\cdot56\cdot455=50,960\text{ clauses}.
\]

Each clause has eighteen primary input literals, giving

\[
50,960\cdot18=917,280\text{ literals}.
\]

There are zero new variables. All literal coordinates
are the low-six coordinates of existing tail input words.
The existing shape, first comparators, coefficient gates,
projected-output counts, monomial counts, input caps four
through seven and selected small-output XOR flags keep
their exact original assignments.

The proof's additional q=2,3 bounds and its consecutive
first-family window specialization are independent possible
specializations. This full-subset scope uses only the
56 high-mask rows and all subsets in both families.
Allocated variable IDs and emitted clause ordering still
need their own executable binding; these mathematical
counts do not supply such a binding by themselves.
