# Basis-input contractions forbid nine zero coordinates

Status: complete analytic proof using the checked arbitrary-input rank-six contraction theorem; the separate exact 1140-clause packet remains pending Agent3 Boolean/model-extension closure.

Consider any exact ordinary length-fourteen formula for the genuine full product of degree-below-six polynomials over F3. For each i=0,...,5, multiplication by x^i sends the six basis polynomials 1,...,x5 to the six independent output monomials x^i,...,x^(i+5). All these degrees are at most ten and all outputs are retained. Therefore this actual input contraction has rank six.

Fix the first input to x^i. The ordinary formula factors this rank-six linear map through positions whose first coefficient u_s(i) is nonzero. Thus at least six of the fourteen first coefficients are nonzero. Both values one and two count as nonzero. In particular no set of nine distinct positions can all have first coefficient zero, because its complement has only five positions. This necessary condition holds for every exact fourteen-term formula, with arbitrary independent first and second functionals, zero or repeated factors, and no selected-product shape assumption.

The same condition holds for the second coefficients. One may either contract in the second input directly, obtaining the same six independent monomials, or exchange the independent input lists: tensor(i,j,k)=tensor(j,i,k) because i+j=j+i. This exchange uses commutativity of the target map and of scalar multiplication; it does not impose equality of the two factor lists.

For a set S of nine distinct positions the primary Boolean clause is therefore

OR_(s∈S) NOT[coefficient(s,i)=0].

Under the verified one-hot ternary scalar semantics, the positive zero atom is true precisely when that actual coefficient is zero. Negating it expresses either value one or value two. Thus the clause is exactly the impossibility of all nine zero coefficients. It uses no XOR or parity convention, no auxiliary flag, and no output functional contraction.

In the approved four-evaluation shape, the first four normalized input rows are e0,e5,(1,1,1,1,1,1),(2,1,2,1,2,1), in both input slots. Hence among the selected positions the known zero positions for coordinate i are

Z_0={1}, Z_5={0}, Z_i={0,1} for i=1,2,3,4.

For i=0,5 choose every eight-element subset B of the ten unselected positions 4,...,13 and use S=Z_i∪B. For each middle coordinate choose every seven-element subset B and use S=Z_i∪B. These are nine distinct positions: Z_i lies in the fixed prefix and B lies in the suffix, and the subset enumeration contains no repeats. Each emitted clause retains all nine zero-atom literals, including those at selected positions. Consequently the universal no-nine-zero result proves every clause even without invoking the canonical shape; the shape only makes the pruning strength transparent.

Within that shape, the selected zero literals are false after negation. The endpoint clauses prohibit eight zero suffix coefficients and therefore require at least three active suffix positions. The middle clauses prohibit seven zero suffix coefficients and require at least four active suffix positions. These are the residual minima obtained by subtracting the three active selected positions at an endpoint, or two active selected positions in a middle coordinate, from the full minimum six.

The same construction applies independently to both input slots. Its exact counts are

2·(2·C(10,8)+4·C(10,7))=2·(2·45+4·120)=1140 clauses.

Every clause has nine literals, so there are 10260 literal occurrences. The packet adds zero variables and leaves all existing auxiliary gates unchanged. Every actual exact formula already satisfies these primary clauses; applying them after the approved shape therefore requires no further reparameterization and preserves a satisfying assignment's earlier circuit, scalar, four-evaluation and sorting auxiliaries.

For formal closure Agent3 should prove the generic no-nine-zero statement from point_support≥6 and the elementary cardinal inequality fourteen<6+9, bridge basis contraction evaluation to the single input coordinate, verify both first and second zero-atom meanings, and compare the actual enumerated position lists and exact literal IDs with the generator. No published lower bound is a premise, and this packet by itself does not exclude rank fourteen.
