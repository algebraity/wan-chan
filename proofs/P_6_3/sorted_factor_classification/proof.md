# Sorted ternary row matches refer to the retained actual support rows

Status: complete analytic mapping and finite native audit. The separate typed data passed public Lean elaboration, and the complete generic coefficient-word, actual-row completeness and transfer helper passed a scratch Lean check with standard axioms only. Its public promotion and the seven finite table-check premises remain pending. This is a new separate result. It does not change the immutable original row, color or support tables and approves no packet.

The pending [class-capacity emitter](../../../code/P_6_3/factor_class_capacity.py) enumerates the 364 nonzero projectively normalized first covectors in ascending unsigned base-three word order. This differs from the order of the retained compact and same-color support data. For a six-coordinate field row \(h\), its word is
\[
\operatorname{word}(h)=\sum_{j=0}^{5}\operatorname{val}(h_j)3^j,
\qquad 0\le\operatorname{val}(h_j)<3.
\]
It lies below 729, and its six decoded base-three digits recover exactly \(h\) as elements of \(\mathbb F_3\). This identity concerns actual field coefficients, including the existing ternary primary reads.

The separate mapping data contain the sorted 364 words, their class labels, and an explicit original table index for each word. The actual row at that index in both original support tables has the same six field coordinates. The inverse original-index table proves this map is bijective. Neither numerical equality of untrusted row-reduction labels nor an implicit agreement between array orders is used.

The class labels zero through three are the retained nonevaluation colors. Labels four through seven are separate singleton evaluation classes in the exact order
\[
(1,243,364,455).
\]
Their sorted table indices are \((0,121,242,333)\). The original same-color table marks all four of these words by its exceptional value four; the new mapping replaces this common exceptional tag by the four distinct labels. For nonevaluation rows, the new class label equals the original retained color. Hence equal nonevaluation classes give equal original colors, while the four evaluation classes each identify a unique original row.

The data also give a lookup table for all 729 possible coefficient words. At every normalized nonzero word, lookup returns its exact sorted table index. Values at zero or unnormalized words are irrelevant to the representation theorem. The actual checked normalization predicate states that any coefficient equal to two has a nonzero higher coefficient. Thus a nonzero row is normalized precisely when its highest nonzero coefficient equals one; the native audit checks this condition on all 729 words and finds exactly the 364 sorted table entries.

To prove actual row representation, compute a row's word, decode it using the coefficient recovery identity, and apply the checked normalized-word lookup identity. This yields a sorted table index whose actual row equals the original covector. Checked four-evaluation formula existence supplies the required normalization and nonzero premises for all fourteen input rows. There is no extra restriction on the independent second covectors or output vectors.

For the Boolean matching interface, the table's `digits` has type `Fin 364 → Fin 6 → Fin 3`. The frozen `digitsRow` converts these digits to genuine \(\mathbb F_3\) coefficients, and this vector equals the table's actual `row`. The new classifier on actual rows is the class of the lookup index of their word. Lookup recovery on each table entry proves that it agrees with every table class. Existing `Ternary.read` values are therefore classified using exactly the six digits tested by each emitter implication.

The table's kernel list is the original compact kernel list at its explicitly mapped index. Compact hyperplane support and annihilation theorems transfer to the sorted rows by the actual row equality and the checked lower-bound/class comparison. Likewise a distinct same-color sorted pair maps to a distinct same-color original pair by bijectivity and color agreement; its original support-thirteen and two actual annihilation witnesses transfer directly. These are the explicit finite bridges needed by the [generic support-classification implication](../support_classification_capacity/proof.md).

The native audit binds the literal sorted rows and classes to the actual emitter, compares all six coordinates with both original tables, checks both index-map directions, all 729 lookup cases, the four distinct evaluation-class positions and the retained color values. Formal conclusions still require checks of these exact finite scopes plus the coefficient recovery and row/class transfer theorems. This mapping result alone supplies no support lower bound or ordinary-rank conclusion.

The exact finite interfaces are `CodeLinks` (word bounds and both original code equalities), `IndexInverse`, `LookupRecovery`, `NormalizedLookup` on all 729 words, `ClassLinks`, `EvaluationIndexRecovery` and `LowerLinks` against the original compact hyperplane cover. The generic helper separately proves coefficient-word bounds, actual field recovery, bounded-code recovery and the normalized-word condition. Its completeness and support-transfer theorems take the corresponding finite interfaces as premises. A separate pending seven-theorem check module supplies the planned finite scopes; the generic check does not close them implicitly.
