# Generic centralizer-13 search with necessary diagonal compatibility

This is a frozen conditional query, not an admitted tensor-rank bound. It searches all binary rank-13 algorithms of the flag-centralizer restriction that meet a necessary condition for an 18-term completion.

Let x=e0, W=ker τ(x,−,−)=span(e0,e1,e5,e6), and S=τ restricted to W in its first mode. Assume the separately certified ordinary rank lower bound rank(S)≥13 (the existing 12-term E12 centralizer refutation). The known 13-term witness supplies the matching upper bound. Suppose an arbitrary length-18 decomposition of τ has exactly 13 first factors whose restrictions to W are nonzero. These thirteen surviving terms form a minimal rank-13 decomposition of S; the other five first factors annihilate W.

## Opposite lifts and the five added terms are forced

In any minimal r-term tensor decomposition, the r pair columns obtained from two factors are linearly independent. If ∑λ_t a_t⊗c_t=0 and λ_j=1, then a_j⊗c_j=∑_(t≠j) λ_t a_t⊗c_t. Substitute this into the original decomposition and replace b_t by b_t+λ_t b_j for t≠j. Term j disappears, leaving at most r−1 simple tensors, contradicting minimality. This works for any pair of modes and permits zero values in the replacement factors.

Since S(w,x,y)=S(w,y,x)=0 for all w∈W, evaluating one opposite argument at x gives a zero linear combination of the thirteen other pair columns. Their independence forces every original opposite covector to vanish at x. These covectors therefore have unique coordinates in the seven-dimensional annihilator of x, with the project's quotient basis [128,16,8,4,32,192,2].

The contraction M=τ(−,x,−) has rank4 and is alternating, with x in its radical. Only the five remaining terms can contribute at x in either opposite mode. Matrix rank forces at least four active terms in each such mode. If one mode has exactly four active terms, its matrix factorization has four columns and rank4, so both sets of active columns are independent. Multiplying by the radical x then forces the other opposite covectors at those four slots to vanish at x. Thus the other mode can be active in at most the single remaining slot, contradicting rank4. Consequently all five added opposite factor pairs have b_s(x)=c_s(x)=1.

We are now exactly in the setting of ../centralizer_diagonal_compatibility18/README.md, without fixing the thirteen restricted factors. Its full argument gives one common δ with δ(x)=0 and, for each v∈{e2,e3,e4,e7},

∑_(t=1)^13 α_t(v)β_t(y)γ_t(y) + M(v,y)δ(y) = M(v,y).

Over F2 these equations have 112 diagonal/off-diagonal Boolean polynomial coefficients, linear in 52 extension bits and seven δ bits once the restricted factors are fixed. Every putative eighteen-term decomposition with exactly thirteen terms live on W supplies a solution to this query. No distinctness or global nonzero-factor premise is used.

## Frozen query and possible conclusions

The scratch encoder .work/analytic/centralizer13_compatible.py first calls the existing generic centralizer tensor encoder at shape4×7×7 with thirteen terms, including its proved coefficient equations, lexicographic term sorting, contraction floors and tight/near-tight radical implications. It then adds all 112 diagonal equations using the exact quotient lift and actual trace tensor M. It returns build() as (encoder, restricted_factors, alpha_extension_ids, delta_ids, metadata). The actual query has 32,155 variables and 94,349 clauses. No bound on the first flag weight and no prescribed rank-13 factors are imposed.

A SAT model is decoded with decode(model,...) and checked by verify(...): all196 restricted tensor coefficients and all112 diagonal equations are checked directly. Such a model is only a necessary-compatible restricted algorithm; full eighteen-term resynthesis remains necessary.

A RAM-verified UNSAT result would exclude exactly-thirteen-live-on-W completions once the encoder semantics and preceding composition have been formally proved. Combined with rank(S)≥13, it would imply live(W)≥14 for any eighteen-term decomposition. Until that composition is checked, the result remains a conditional query refutation. An UNSAT result alone does not establish a global tensor-rank lower bound19.

## Positive circuit control

positive_control() fixes the known exact rank-13 restricted algorithm after sorting the raw factors, draws deterministic extension and δ bits, and replaces only the diagonal right sides with their directly computed values. It adds293 raw-bit units. The control has32,155 variables and94,642 clauses. Its base restricted tensor remains actual S. The custom right sides are intentional and are passed to verify(...,rights_override). A SAT model must satisfy every clause, all196 restricted coefficients and all112 custom equations. This checks the new gate arithmetic independently of whether the actual compatibility query is satisfiable.

The encoder and input hashes are frozen in input.json. Agent1 owns all CDCL execution and result reporting. No new global premise is admitted from this prepared query.
