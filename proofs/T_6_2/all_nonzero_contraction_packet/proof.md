# All nonzero ordinary contraction evaluations and CNF counts

**Status: CHECKED public field, Boolean evaluation, exact XOR and full packet closure.** The accompanying public semantics and verification audit bind the current successful sources and objects. This explanation was independently manually reviewed. Root separately performs fresh public-source compilation and verifies actual literal allocation before publication/application. This packet is necessary for every exact ordinary length 13 formula for F2[x]/(x^6); it uses no canonical-label or symmetry hypothesis.

## Actual tensor and support bounds

An ordinary formula has thirteen independent triples (alpha_s,beta_s,c_s), with alpha_s and beta_s arbitrary scalar covectors and c_s arbitrary six-coordinate output vectors. It computes the actual monomial tensor T(i,j,k)=[i+j=k] for 0≤i,j,k≤5. The quotient and coefficient semantics are established in [Quotient.lean](../../../lean/T_6_2/encoding_semantics/Quotient.lean). No equality of alpha and beta is assumed.

For each nonzero six-bit input vector m, let d be its least active coordinate. The [complete contraction proof](../all_nonzero_contraction_weights/proof.md) and checked [Weights.lean](../../../lean/T_6_2/all_nonzero_contraction_weights/Weights.lean) give

- at least 6−d indices with alpha_s(m)=1;
- at least 6−d indices with beta_s(m)=1.

For each nonzero output covector m, let e be its highest active coordinate. The same checked theorem, using the actual truncated output-slot reversal, gives at least e+1 indices with m(c_s)=1. These are ordinary support bounds on arbitrary full formulas, not symmetric decomposition bounds.

The three slots use thresholds L(m)=6−d for the two input covector families and L(m)=e+1 for the output family. Every threshold lies between 1 and6. Nonzero masks are represented exactly once by inputMask m=m+1 for m in Fin 63; the least/highest tables are kernel-checked against actual six-bit masks.

## Selected-bit parity equals field evaluation

Given a primary word w and an evaluation mask m, select precisely those primary coordinates whose mask bits are1, in ascending coordinate order 0,...,5. If the resulting Boolean list is b0,...,b_(k−1), its XOR is

p=b0 XOR b1 XOR ... XOR b_(k−1).

The mask is nonzero, so k≥1. [Evaluation.lean](../../../lean/T_6_2/all_nonzero_contraction_packet/Evaluation.lean) proves symbolically that Boolean XOR mapped to F2 equals field addition. Filtering the complete coordinate list then gives

value(p)=sum_i w_i m_i=linearEval(mask(w),mask(m)).

Consequently p=true if and only if the actual field evaluation equals1. This equation applies to scalar input factors and to pairing an output vector with an output covector. It does not assume any particular factor word.

## Exact XOR gates and fresh extension

The first selected primary bit b0 is the initial state. For each later selected bit bj, allocate one new state zj and require zj=previous XOR bj. The four clauses for inputs x,y and state z are

(x OR y OR NOT z),
(x OR NOT y OR z),
(NOT x OR y OR z),
(NOT x OR NOT y OR NOT z).

The frozen generic [Gates.lean](../../../lean/C_6_2/encoding_semantics/Gates.lean) proves that these four clauses hold exactly when z=x XOR y. Its [Parity.lean](../../../lean/C_6_2/encoding_semantics/Parity.lean) proves the generic prefix-chain semantics; neither module imposes a cyclic-algebra premise on this Boolean identity.

[SelectedXor.lean](../../../lean/T_6_2/all_nonzero_contraction_packet/SelectedXor.lean) proves that a nonempty k-bit selection uses exactly k−1 states and that its final state is precisely the selected parity. It also proves the converse: every primary assignment extends to such a satisfying chain, by choosing each state to be its actual prefix XOR. A singleton uses no gate and no auxiliary; its output is the selected primary bit itself. There is no unconstrained evaluation flag.

Every group and summand receives fresh states after the existing variable boundary. The same newly extended primary assignment can therefore coexist with the old encoding and any already valid old auxiliary assignment: this packet adds exact evaluations and clauses that are necessary for that same formula. It does not transform the factors or require reuse of newly allocated state indices.

## Cardinality and positive clauses

For thirteen evaluation flags p_s, the actual true-set cardinality equals the field support count, by the exact parity equivalence above. At least L true flags is equivalent to at most13−L false flags. This is in turn equivalent to saying that every subset of size14−L contains a true flag. Therefore the packet emits the positive clause

OR_(s in S) p_s

for every subset S of the thirteen positions with |S|=14−L. The clause signs and subset size enforce a lower bound on true evaluations. They do not enforce an upper bound or a parity count. The existing checked [monomial clause bridge](../../../lean/T_6_2/monomial_slot_weights/Clauses.lean) proves this cardinality implication symbolically.

The complete [Packet.lean](../../../lean/T_6_2/all_nonzero_contraction_packet/Packet.lean) combines the three actual field weight theorems, Boolean/field equivalence, and cardinality bridge. `packet_extension` supplies all prefix states and every required subset clause for any exact ordinary formula. `packet_sound` proves that any satisfying chain has the actual field evaluations as its outputs and hence the same necessary clauses. Fresh auxiliary extension is unconditional on the prior canonical normalizations.

## Singleton reuse and exact emitter counts

The emitter in [constraints.py](../../../code/T_6_2/constraints.py) visits the three slots, increasing masks 1,...,63, then all thirteen labeled terms. It skips the six singleton masks in each slot because their evaluation flags are already primary bits and their exact counts are present in the applied monomial packet. The complete formal theorem covers those masks too, so this omission leaves no mathematical gap. For each remaining mask it visits selected coordinates in increasing order, emits k−1 exact XOR gates per term, and enumerates positive subsets in deterministic combination order. The retained final flags may be reused by later separately proved packets.

There are 3(63−6)=171 new evaluation groups. Since sum_(m=1)^63 popcount(m)=6·32=192 and singleton masks contribute zero to popcount(m)−1, the new-state total is 3·13·(192−63)=5031. Four clauses per XOR give 20124 gate clauses. The threshold distribution in each slot is2^(L−1) masks for L=1,...,6; one mask of every threshold is a singleton. Thus the number of new positive clauses is

3 sum_(L=1)^6 (2^(L−1)−1) binomial(13,14−L)=158613.

The complete addition is 5031 variables and 178737 clauses, consisting of 20124 exact-gate clauses and 158613 positive subset clauses. These counts concern only this packet, not the original instance or earlier additions. Root owns the starting allocation, actual source hashes and application record.

## Verification boundary

The complete public [formal semantics](../../../lean/T_6_2/all_nonzero_contraction_packet/semantics.md) and [verification audit](../../../lean/T_6_2/all_nonzero_contraction_packet/verification.json) record the final source/object bindings and printed axiom sets. Kernel-checked finite data and symbolic ordinary field/Boolean proofs supply correctness; external paper bounds, certificate-generator correctness, and native SAT solvers are not premises. The actual Python numbering and emitted literals remain separately reviewed implementation interfaces. This packet alone does not establish rank 13 SAT or UNSAT, nor exact rank 14.
