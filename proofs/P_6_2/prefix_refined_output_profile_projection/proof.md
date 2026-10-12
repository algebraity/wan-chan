# Project an ordinary formula to a sorted prefix-refined output profile

Status: complete forward analytic projection and Boolean assignment construction. Formal verification, exact emitted-variable binding and any refutation check are required before a rank consequence. A satisfying profile has no asserted converse to an ordinary tensor formula.

Assume an ordinary formula of length at most sixteen exists for the actual full binary polynomial product. Zero-padding and the approved [three-evaluation normalization](../three_evaluation_product_normalization/proof.md) give an exact sixteen-slot formula. Its first three input-product pairs are the evaluations at zero, infinity and one. Its three prefix outputs give the identity for \(\eta_0,\eta_\infty,\eta_1\), and each of the thirteen tail outputs lies in their common kernel.

Keep the eight actual coordinates \(1,\ldots,8\) of each of the three prefix outputs as vectors \(y_0,y_1,y_2\in F_2^8\). Keep the same eight coordinates of each tail output as \(x_s\in F_2^8\), \(s=0,\ldots,12\). No input-factor variables are present in the standalone profile. The [original output-profile projection](../output_profile_projection/proof.md) proves that these tail rows satisfy all 255 quotient support lower bounds. The [prefix conditional theorem](../all_prefix_conditional_output_support/proof.md) proves, for every literal record \((j,v,q,R)\) in its unchanged certificate,

\[
q\cdot y_j=v\quad\Longrightarrow\quad
\#\{s:q\cdot x_s=1\}\geq R.
\]

These are actual field dot products and natural support counts.

## Sorting the thirteen complete tail triples

Choose a permutation of the thirteen tail positions that puts the integer masks of the output rows \(x_s\) in nondecreasing order. Apply it to each complete tail triple \((u_s,v_s,w_s)\), leaving the prefixes fixed. The tensor reconstruction sum is unchanged by a common summand permutation. The shape predicates persist: the prefix evaluation identity remains fixed, every permuted tail output remains in the common evaluation kernel, and nonzero input rows move with their triples.

For every covector \(q\), the tail support count is unchanged, because a permutation bijectively carries its set of active slots. The prefix dot products are fixed. Thus all 255 original bounds and all 342 new conditional bounds remain true. Dot-product linearity remains true on each actual output row.

The [standalone output-row sorting theorem](../output_profile_row_sorting/proof.md) supplies the corresponding Boolean comparator extension. No tail output row is required to be distinct or nonzero. This common output-based order need not coincide with the main formula's earlier first-input order. The present projection constructs a separate necessary standalone model; it does not add output sorting to the same already input-sorted main assignment and does not independently permute either input family.

## Exact variable shift and fresh prefix states

The old sorted standalone output profile, including its parity-line clauses, has 3,471 variables and 183,584 clauses. Its first 104 variables are the thirteen eight-bit tail rows. Allocate the new profile's first 24 variables to the three prefix rows:

\[
\operatorname{prefixAtom}(j,i)=1+8j+i,
\qquad j=0,1,2,\quad i=0,\ldots,7.
\]

Shift every old standalone variable index by exactly 24, including old tail primaries, tail parity states and sorting auxiliaries. For a signed literal \(\ell\), the shifted literal is

\[
\operatorname{shift}(\ell)=
\begin{cases}
\ell+24,&\ell>0,\\
\ell-24,&\ell<0.
\end{cases}
\]

This preserves each literal's sign and truth value when the old variable's value is copied to its shifted index. It therefore preserves every old clause, including the row-sort comparator clauses and existing mask-line parity clauses. The shifted tail primary for coordinate \(i\) of row \(s\) has index \(25+8s+i\). Together the prefix and tail primary bits occupy exactly indices one through 128.

The shifted old allocation ends at variable 3,495. Append the 741 new prefix parity-DAG states, at indices 3,496 through 4,236. For each prefix row, singleton masks use its corresponding new primary bit, and every nonsingleton mask uses the canonical least-set-bit XOR recurrence from the conditional proof. Assign these states their actual dot-product values. Their 2,964 XOR clauses then hold.

Use the shifted old tail flags in the 244,413 guarded cardinal clauses. For a saved record \((j,v,q,R)\), its guard is positive prefix flag \(g_{j,q}\) when \(v=0\), and negative prefix flag \(\neg g_{j,q}\) when \(v=1\). If the premise is false, this guard is true. If the premise is true, the proved support bound ensures that every subset of \(14-R\) tail slots contains a true old tail flag. This satisfies every guarded clause.

The final standalone allocation therefore has

\[
\boxed{128\text{ consecutive primary bits},\quad
4236\text{ variables},\quad430961\text{ clauses}.}
\]

The variable count is \(3471+24+741\); the clause count is \(183584+2964+244413\). Using the old sorted-plus-parity profile's 1,363,005 signed literals, the final literal count is \(1363005+8892+2388555=3760452\). The new guard and subset conventions are exactly those of the unchanged 342-condition certificate; variable shifting changes no mathematical scope or sign.

## Forward reachability and verification scope

Assign the new prefix primaries from the actual prefix outputs and the shifted tail primaries from the commonly permuted actual tail outputs. Assign shifted old tail DAG and comparator states their actual parity and comparison values. The original quotient support theorem satisfies the old cardinal clauses; actual linearity satisfies the parity-line clauses. Assign the new prefix DAG states their actual prefix dot products. The conditional support theorem satisfies all added guarded scopes.

This constructs a satisfying standalone Boolean model from every hypothesized ordinary formula of length at most sixteen. The construction uses no rank-sixteen minimality, no product-independence normalization, no focused prefix avoidance, no nonzero or distinct output-row theorem, and no fixed profile witness.

Consequently a correctly encoded, formally reachable and verified UNSAT result for this standalone problem would exclude ordinary formulas of length at most sixteen. A SAT result would establish only that these necessary output and prefix predicates are jointly feasible. It would still supply none of the two independent input factor families or their actual tensor coefficient equations.

The formal endpoint must establish the ordinary-formula-to-shaped-formula reachability, all actual prefix and tail bit meanings, the simultaneous common row permutation, every old shifted clause meaning, all 342 saved inverse-minor bounds, every new prefix parity state and guarded cardinal scope. Its literal audit must check the exact 24-index sign-preserving shift and the full consecutive allocation. A native SAT or UNSAT status without those bridges has no tensor-rank consequence.
