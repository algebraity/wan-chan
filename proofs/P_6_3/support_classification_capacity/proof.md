# Actual first-factor support bounds imply eight class capacities

Status: complete conditional analytic implication. The complete generic support/counting, actual-classifier and Boolean-extension helper passed a scratch Lean check with standard axioms only. Public promotion remains pending. Every tensor-specific finite row, kernel, pair and class premise remains explicit. This result approves no packet and asserts no exact rank.

Consider an actual list of fourteen first-input covectors \(u_s\in\mathbb F_3^6\). Let a finite table of actual field rows \(h_i\) represent every \(u_s\), and assign each table row a class in \(\{0,\ldots,7\}\). Classes zero through three are the four nonevaluation colors; classes four through seven are respectively the evaluation words \(1,243,364,455\). The final Boolean table uses the exact sorted 364 normalized nonzero words, with their six genuine ternary digits. The generic proof does not assume that this finite representation or order is correct: the closed finite bridge must prove it.

For every table row suppose an explicit five-vector list \(K_i\) is annihilated by \(h_i\). Suppose its support among the fourteen positions is at least thirteen for a color class and at least twelve for an evaluation class. For every distinct same-color pair \(h_i,h_j\), suppose an explicit four-vector list has support at least thirteen and is annihilated by both rows. Finally suppose each of the four evaluation classes has a unique table index. These are precisely the field support and finite classification premises; no symmetric input-factor premise occurs.

Two distinct positions inactive on a support-thirteen list are impossible: the checked disjoint support/inactive inequality gives \(13+2\le14\). Three distinct positions inactive on a support-twelve list are likewise impossible, because \(12+3\le14\) would be required. The generic helper proves both facts directly with the actual position sets.

Fix a color class and two positions in it. If their table indices agree, their common kernel list has support thirteen and both positions are inactive. If their indices differ, the same-color pair list has support thirteen and both positions are inactive. Both alternatives contradict the preceding count. Hence each color class has at most one position.

Fix an evaluation class and three distinct positions in it. Uniqueness of the class's table row makes all three covectors equal to that row. Its kernel list has support twelve, with all three positions inactive, giving a contradiction. Hence every evaluation class has at most two positions.

The eight class fibers partition all fourteen positions, so the [checked eight-class counting helper](../../../lean/P_6_3/factor_class_capacity/FactorClassCapacity.lean) gives
\[
14\le 4\cdot1+4\cdot2=12,
\]
which is impossible. This implication needs neither nonzero output factors nor the tail order. In the final tensor proof, checked zero-padding and four-evaluation normalization supply the actual normalized nonzero row representation; the closed compact and same-color certificates supply the support premises.

For the Boolean extension, let `classify` be a function on actual \(\mathbb F_3^6\) rows whose value agrees with every table row's class. Evaluating it on the actual reads of the existing six one-hot ternary coordinates yields the same class fibers just bounded. The [frozen label extension](../factor_class_capacity/proof.md) therefore sets each of the 112 fresh label variables according to that class. It satisfies exactly-one labels, all six-digit match implications, and the pair/triple capacity clauses, while preserving every old primary and auxiliary value. The matching digit rows enter through `digitsRow`, and existing primary atoms enter through `Ternary.read`; no integer row word is substituted for a field covector.

To close the actual packet, the finite bridge must bind the sorted digit table and class order to the emitter, prove actual row representation from its normalization premises, prove the row/class agreements and four evaluation-class uniqueness, and provide the kernel and same-color support premises on those exact rows. A parameterized classification helper alone does not certify any such finite table or an ordinary-rank lower bound.
