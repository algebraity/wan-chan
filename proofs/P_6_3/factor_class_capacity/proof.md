# Eight first-factor classes have total capacity twelve

Status: complete conditional analytic and Boolean mapping argument, independently reviewed by Agent 4. The generic eight-class counting and Boolean label extension helper passed a complete scratch Lean check with standard axioms only. The tensor-specific finite hyperplane and same-color support premises below, their Lean closure, actual finite row/class completeness, and final packet calibration remain pending. The [generator](../../../code/P_6_3/factor_class_capacity.py) is unapproved and this proof does not declare an exact rank or an applied packet.

The tensor is actual full multiplication

\[
\mathbb F_3[x]_{<6}\times\mathbb F_3[x]_{<6}\longrightarrow\mathbb F_3[x]_{<11}.
\]

An ordinary fourteen-term formula has independent input covectors \(\alpha_s,\beta_s\in\mathbb F_3^6\) and output vectors \(\gamma_s\in\mathbb F_3^{11}\), with

\[
ab=\sum_{s=0}^{13}\alpha_s(a)\beta_s(b)\gamma_s
\]

for every pair of inputs. No equality between the two input covectors is assumed. The [checked polynomial semantics](../encoding_semantics/proof.md) identify this equation with all 396 actual ternary tensor coefficient equations. Zero-padding and the [checked four-evaluation existence construction](../four_evaluation_product_normalization/proof.md) turn any hypothetical ordinary formula of length at most fourteen into such a formula whose input rows are all nonzero and projectively normalized. The current [scalar normalization](../projective_factor_normalization/proof.md), [four-evaluation exchange](../evaluation_product_exchange/proof.md), and [ten-tail sorting](../tail_sorting/proof.md) concern actual formula reconstruction or whole-triple permutation. They do not restrict the two input lists to coincide.

A nonzero row is normalized by scaling its highest nonzero coordinate to 1. Its unsigned base-three word is

\[
\operatorname{word}(h)=\sum_{i=0}^{5}\operatorname{val}(h_i)3^i,
\qquad \operatorname{val}(h_i)\in\{0,1,2\}.
\]

There are \(1+3+9+27+81+243=364\) such rows. They form a scattered set of integer words, rather than the interval from 1 through 364. Distinct normalized rows represent distinct projective classes. The genuine ternary one-hot coefficient representation gives a unique actual row for each primary assignment satisfying its domain clauses.

Four of these rows are rational evaluations, with words

\[
1,\quad243,\quad364,\quad455.
\]

They are respectively the constant coefficient, the leading input coefficient, evaluation at 1, and the normalized row \((2,1,2,1,2,1)\) for evaluation at 2. Scaling evaluation at 2 by 2 changes its row to this normalized representative. The other 360 rows have the fixed color in \(\{0,1,2,3\}\) specified by the [retained color certificate](../factor_compatibility_rank_15/color_certificate.json). The color classes have sizes 103, 91, 91, and 75. The mathematical requirement is the actual same-color support witness for every pair, not the correctness or completeness of an ambient graph algorithm.

Define eight classes of first-factor rows. Labels 0 through 3 are the four nonevaluation colors. Labels 4 through 7 are the four singleton evaluation classes, in the displayed order. These eight classes partition the 364 normalized nonzero rows.

The conditional finite premises are precisely the following support theorems for arbitrary exact ordinary formulas, where support on a list of inputs means the number of positions whose first covector is nonzero on at least one vector in that list.

1. The [compact nine-seed certificate](../compact_support_averaging_lower_bound/proof.md) gives support at least 12 on each evaluation-row kernel and at least 13 on every nonevaluation-row kernel. Its explicit field minors, incidence caps, transports, and kernel containments must all be formally checked.
2. For each pair of distinct nonevaluation normalized rows of the same color, the [same-color certificate](../same_color_support_rank_15/proof.md) gives a transported explicit four-vector list of support at least 13 annihilated by both rows. There are exactly 16,218 unordered pairs, covered by 492 explicit support-thirteen seeds and actual polynomial substitutions. The actual field minor and embedding identities, activity caps, compensated transport theorem, pair-cover scope, and both annihilation identities must all be formally checked.

These support statements are about arbitrary full formulas with independent factors. They do not assume symmetry, a restricted tensor extension, minimality of the formula, nonzero outputs, or a literature lower bound. The native checks and typed data elaboration are supporting evidence while the Lean finite closure is pending; they are not substituted for that closure here.

Each evaluation class can occur at most twice among the fourteen first factors. If it occurred at three distinct positions, all three would be inactive on its kernel. At most eleven positions could then be active, contradicting the kernel support at least twelve. The same argument with support thirteen shows that any one nonevaluation row can occur at most once.

Each nonevaluation color can occur at most once. Indeed, suppose two distinct positions have that color. If their rows are equal, the nonevaluation kernel bound just proved contradicts them. If their rows differ, their explicit pair witness supplies a four-vector list annihilated at both positions and requiring support thirteen. At most twelve of the fourteen positions could be active on this list, a contradiction. A transport of a seed is legitimate because the checked field substitutions satisfy \((Pa)(Pb)=Q(ab)\); applying the formula to \(Pa,Pb\) and compensating outputs by \(Q^{-1}\) preserves the actual full product and independent input factors.

Thus labels 0 through 3 each have capacity 1 and labels 4 through 7 each have capacity 2. Since every first row belongs to exactly one label, a length-fourteen formula would require

\[
14\le4\cdot1+4\cdot2=12.
\]

The contradiction excludes ordinary length at most fourteen once the stated finite support premises are closed. The separately checked fifteen-term witness would then give exact ordinary rank fifteen. No such certification is asserted by the present pending packet.

The generator allocates fresh Boolean labels \(L_{s,c}\), for fourteen positions \(s\) and eight classes \(c\). For each position it adds the positive eight-literal clause and all 28 pairwise negative clauses, imposing exactly one label. For each actual normalized row word \(h\), its digits \(h_i\), and each position, it adds

\[
\bigvee_{i=0}^{5}\neg A_{s,i,h_i}\ \lor\ L_{s,\operatorname{class}(h)},
\]

where \(A_{s,i,t}\) is the existing primary atom saying that the first-input coefficient at position \(s\), coordinate \(i\), has ternary value \(t\). This is the implication from the exact six-digit row match to its actual class. The code enumerates all 364 normalized nonzero rows and validates that the color table covers exactly the 360 nonevaluation rows with colors in 0 through 3. Together with the approved nonzero normalized-row existence theorem and the primary one-hot domains, the match clauses force the unique correct label. The implication alone would not classify a zero or unnormalized row; the normalization premises explicitly supply completeness.

For labels 0 through 3 the generator adds \(\neg L_{s,c}\lor\neg L_{t,c}\) for every distinct pair of positions. For labels 4 through 7 it adds a negative three-literal clause for every triple of distinct positions. Their directions are exactly the capacities at most one and at most two proved above.

To extend an actual normalized exact formula to the new Boolean variables, retain every existing primary and auxiliary assignment and set \(L_{s,c}\) true exactly when \(c=\operatorname{class}(\alpha_s)\). This satisfies every exactly-one clause and every row-match implication. The support capacity theorems ensure that every negative pair and triple clause is satisfied. All 112 label variables are fresh, so their extension changes no earlier auxiliary definition. Combining this extension with the already approved old packet extensions must use the same reconstructed formula and disjoint variable intervals; no new mathematical normalization or incompatible global ordering is introduced by this packet.

Conversely, on an existing primary-domain assignment with nonzero normalized first rows, an exact six-digit match and the exactly-one clauses identify its label. The pair and triple clauses then impose precisely the stated class capacities. This is a semantic explanation of the actual generator, rather than a claim that a Boolean parity representation implements ternary arithmetic; all existing coefficient equations remain the checked genuine \(\mathbb F_3\) equations.

There are 112 fresh variables and 7,322 new clauses:

| Clause family | Count |
|---|---:|
| Fourteen exactly-one label families | \(14(1+\binom82)=406\) |
| Exact six-digit match implies class | \(364\cdot14=5096\) |
| Four color classes, all position pairs | \(4\binom{14}2=364\) |
| Four evaluation classes, all position triples | \(4\binom{14}3=1456\) |

The total literal count is 41,664. The packet contains no empty clause. Its authorization requires a matching closed Lean field/support theorem, normalized-row completeness and exact Boolean extension theorem, plus independent equality checks for the generated literal list and variable numbering. Until those are complete, it remains unapproved and unused.
