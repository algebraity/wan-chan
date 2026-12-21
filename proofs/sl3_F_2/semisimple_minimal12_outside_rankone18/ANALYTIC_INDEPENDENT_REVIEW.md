# Independent analytic review

The universal extension and all finite kernel calibrations pass independent
review. The audit reconstructs the nine point-weight pairs and all thirty-one
unital binary two-planes, checking their complete 496 coordinate-product
identities without importing the primary verifier. Exact hashes and timing
are in [analytic_independent_audit.json](analytic_independent_audit.json).

Minimality confines both opposite point-active supports to the six outside
slots. A tight four support would force the other support disjoint, which
cannot fit there, so both weights lie in `{5,6}`. The three cases containing
a five correctly reuse the separately reviewed outside-block lemma, with
the two outer modes interchanged if necessary.

In the remaining case both supports occupy all six slots. The full middle
matrix has rank four and a two-dimensional kernel containing the all-ones
vector. Both families of outer `W` evaluation rows lie in that same kernel.
Every such binary kernel is closed under coordinatewise multiplication;
applying the middle matrix to these products proves the exact zero outside
double restriction. No full middle factor is projected, and no full outer
extension is fixed.

The proof explicitly uses coordinate idempotence in `F2`; it does not infer
closure of a general two-dimensional kernel over an extension field. It
uses neither an original near-five premise nor the new FLAG exclusion.
The rank-at-most-one result is a necessary completion form and does not
itself contradict a genuine local rank-twelve restriction algorithm.
