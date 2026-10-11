# Independent class-label emitter and actual Lean table comparison

Status: exact literal and interface review passed on 11 October 2026, 06:05:03 UTC. The concrete same-color capacity premises remain pending. This audit does not approve or inject the candidate, and launched no solver or Lean compiler. Exact source bindings and checks are in [the review record](class_capacity_lean_table_literal_review.json).

The [candidate emitter](../../../code/P_6_3/factor_class_capacity.py) was compared directly with the actual `codesArray` and `classCodesArray` in [the retained Lean data](../../../lean/P_6_3/sorted_factor_classification/Data.lean). All 364 words and class labels agree in their actual order. The field digit getter decodes coordinate \(i\) as \((\mathrm{word}/3^i)\bmod3\); all class literals are less than eight, so the class getter's modulo eight preserves them. The four evaluation words \(1,243,364,455\) have distinct labels \(4,5,6,7\), respectively. Nonevaluation class sizes are 103, 91, 91 and 75. The unnormalized alternating word 637 is absent.

At the complete old variable count 35,010, the 112 fresh label atoms are exactly indices 35,011 through 35,122, with
\[
L_{s,c}=35010+8s+c+1.
\]
The only old atoms in the packet are first-input indicators \(18s+3i+d+1\). They retain the encoder's actual primary indices. No second-input, output, old auxiliary or already allocated fresh label is overwritten.

Every ordered clause and literal was compared against the Lean table and the actual encoder primary arrays. The exact ordered families are:

| Family | Clauses | Zero-based start |
| --- | ---: | ---: |
| Positive exactly-one and all negative label pairs, position first | 406 | 0 |
| Six negative first-row match atoms and one positive class label, word then position | 5,096 | 406 |
| Negative capacity pairs, classes 0–3 then ordered distinct position pairs | 364 | 5,502 |
| Negative capacity triples, classes 4–7 then ordered distinct position triples | 1,456 | 5,866 |

The total is 7,322 clauses and 41,664 literal occurrences. Every fresh index appears, no label aliases an earlier variable, and every clause contains distinct nonzero literals. Exactly-one semantics were checked on all 256 eight-Boolean assignments. Actual row matching was checked on all 729 field rows; exactly the 364 normalized nonzero rows force their unique retained class. Zero and unnormalized rows are not classified by the match clauses alone. Every fourteen-position activity mask was checked for the negative pair and triple families: they mean capacity at most one and at most two, respectively.

The [joint extension](../../../lean/P_6_3/factor_class_capacity/JointExtension.lean) and its [complete analytic explanation](../../../proofs/P_6_3/factor_class_capacity/joint_extension_after_six.md) were independently read. They assign labels using the classifier on actual read \(\mathbb F_3\) rows and retain the identical Circuit, projective, four-evaluation, sorting, monomial-support, endpoint-plane and adjacent-tail assignments, including every old auxiliary. Projection forgets only the new labels. Independent input covectors and the full eleven-coordinate polynomial output are preserved; no symmetric-rank restriction is introduced.

Agent 1's [fresh generic formal audit](class_capacity_six_packet_generic_formal_verification.json) authenticates the helper source `75d94e80d9140e639519cacdebc89e473e052045c56f6adb854fd8f41faaf2ac`, its independently rebuilt object and 33 reused source bindings. All 34 current source bindings match. Its actual-field capacity theorem still requires the same-color support and annihilation assembly; the generic extension and the correct emitter do not discharge that obligation. The generator defaults to unapproved and the independently generated candidate remained unapproved throughout this review. No rank conclusion follows from this audit alone.
