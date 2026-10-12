# All sixty-three binary input supports in the normalized tail

Status: complete analytic and Boolean-extension argument for Agent 3 formalization. The actual point-support theorem, recursive evaluation gates, finite thresholds, exact cardinal clause scopes and unchanged-old-model extension must be checked before solver use. Root owns the executable generator and allocation audit.

The target is genuine full \(6\times6\times11\) polynomial multiplication over \(F_2\), with independent first and second covector families. Let an exact ordinary sixteen-slot formula have the [three-evaluation shape](../three_evaluation_product_normalization/proof.md), whose first and second prefix rows at positions zero, one and two are the masks \(1,32,63\). Its thirteen complete tail triples occupy positions three through fifteen.

For every nonzero six-bit input word \(a\), the [actual nonzero contraction theorem](../nonzero_input_contraction_weights/proof.md) gives at least six active first covectors and at least six active second covectors. The three prefix evaluations, separately in either input family, are exactly \(a_0\), \(a_5\) and \(\operatorname{parity}(a)\). Count these as ordinary integers in \(\{0,1\}\), and put
\[
p(a)=a_0+a_5+\operatorname{parity}(a),\qquad L(a)=6-p(a).
\]
Removing the three specified prefix positions from each full support therefore leaves at least \(L(a)\) active tail positions in each input family. The two families remain independent. No published lower bound, minimality theorem or large hyperplane certificate is a premise.

The possible prefix counts on the sixty-three nonzero words are:

| Prefix count \(p(a)\) | Words | Tail minimum \(L(a)\) | Positive clause subset size |
| ---: | ---: | ---: | ---: |
| 0 | 7 | 6 | 8 |
| 1 | 24 | 5 | 9 |
| 2 | 24 | 4 | 10 |
| 3 | 8 | 3 | 11 |

To verify the counts, fix the endpoint bits. The four middle bits have eight choices of each parity. At endpoints zero/zero, the even-parity case contains zero and hence only seven nonzero words; every other endpoint/parity case has eight. The displayed distribution then follows by the three-bit integer sum. A full 63-case kernel check also directly authenticates every actual word's \(p(a)\) and \(L(a)\).

## Shared recursive actual parity evaluations

For one tail row of existing primary coefficient bits, define the evaluation of a singleton mask \(2^i\) to be its existing bit \(i\), with no auxiliary. For each nonsingleton mask \(m\), let \(2^i\) be its lowest set bit and let \(q=m-2^i\). Define the new evaluation state by
\[
E(m)=E(q)\mathbin{\mathrm{XOR}}\text{primary}(i).
\]
Here \(q\) is positive and smaller than \(m\). Visiting masks in increasing numeric order therefore supplies every referenced smaller evaluation before its use. The two mask supports are disjoint, so induction gives exactly
\[
\operatorname{value}(E(m))=\sum_{j=0}^5u_s(j)a_j
\]
in \(F_2\), with \(a\) the actual coordinate vector of mask \(m\). The corresponding independent second-family construction uses its own primary bits and states. Singleton reuse and all references must be bound to this precise recurrence; no unproved parity flag is permitted.

For inputs \(x,y\) and output state \(z\), the exact XOR clauses are
\[
(x\lor y\lor\neg z),\quad
(x\lor\neg y\lor z),\quad
(\neg x\lor y\lor z),\quad
(\neg x\lor\neg y\lor\neg z).
\]
Their conjunction is equivalent to \(z=x\mathbin{\mathrm{XOR}}y\), by the eight Boolean cases. Interpreting Boolean bits as actual \(F_2\) values identifies XOR with field addition. The complete DAG has a deterministic satisfying extension on every old primary assignment: choose each nonsingleton state to be its actual mask evaluation. It changes no old primary, product, sum, evaluation, comparator or other auxiliary value.

There are six singleton masks and fifty-seven nonsingletons. Across thirteen tail rows and two independent input families, the addition allocates \(57\cdot13\cdot2=1482\) fresh states and \(4\cdot1482=5928\) XOR gate clauses. An emitter must use a disjoint fresh interval beyond the entire old variable range and calibrate each predecessor, singleton primary and gate literal sign/order.

## Necessary positive cardinality clauses

By the exact evaluation meaning, \(E_s(a)\) is true exactly when the corresponding actual row evaluates to one at \(a\). Among thirteen tail bits, at least \(L(a)\) true evaluations is equivalent to every subset of \(14-L(a)\) positions containing a true evaluation. The emitted clause is the positive disjunction of the retained primary or fresh evaluation atoms for each such subset. Its signs impose a lower support count, not a parity count or upper bound.

For both families and all sixty-three masks, the exact cardinal clause total is
\[
2\left(7\binom{13}{8}+24\binom{13}{9}
+24\binom{13}{10}+8\binom{13}{11}\right)
=67314.
\]
Together with the 5928 exact XOR clauses, the packet has **73242 clauses and 1482 new variables**. Its singleton mask clauses specialize exactly to the [monomial tail minima](../monomial_input_tail_support/proof.md), while their evaluations remain existing primary bits. If a concrete emitter omits already applied singleton cardinal families, its exact reduced counts and retained prior-packet bridge must be audited separately; the numbers here refer to the complete all-63 family.

For every model of the old baseline and three-evaluation shape, circuit soundness gives an exact ordinary formula, the prefix mask identities give \(p(a)\), and the genuine contraction theorem gives the residual support minima. Extend only the 1482 fresh states by their actual evaluations. Every gate and every necessary cardinal clause then holds simultaneously on the identical old assignment. Existing sorting or other prior necessary packets are preserved because no old value changes. Conversely, projecting away the new states retains the old model. Composing this extension/projection equivalence with the checked normalized ordinary-polynomial bridge and zero padding proves the corresponding existence equivalence for every ordinary formula of length at most sixteen.

The full finite check must cover all sixty-three masks, all twelve singleton-family row mappings, every nonsingleton predecessor relation, both independent slot circuits, all thirteen tail indices and each complete subset family. Root must compare every actual emitted literal and the precise fresh-variable interval with those mathematical definitions. Native calibration alone does not authorize injection, and this necessary packet does not itself claim rank-sixteen UNSAT.
