# Explicit transported plane inclusions cover the retained support bounds

Status: complete conditional analytic route. The generic transported-list inclusion helper passed a complete scratch Lean check with standard axioms only; its public promotion and the new finite cover remain pending. All old compact and same-color data remain unchanged. No ambient orbit classification or rank conclusion is asserted by this proof.

For an exact ordinary length-fourteen formula, write \(\operatorname{support}_\alpha(E)\) for the number of first covectors nonzero on at least one vector of the explicit input list \(E\). The [checked support foundation](../../../lean/P_6_3/compact_support_averaging_lower_bound/Support.lean) applies to the actual full polynomial tensor with independent input factors. If an input list \(F\) is given by explicit linear combinations of another list \(E\), every position active on \(F\) is active on \(E\). Therefore support on \(F\) is at most support on \(E\). This direction requires only the actual coefficient identities, without an inverse basis map, span equality, or dimension argument.

Let actual matrices \(P\) on the six input coordinates and \(Q\) on the eleven output coordinates satisfy

\[
(Pa)(Pb)=Q(ab)
\]

for every input pair, and let the actual output matrix \(J\) satisfy \(JQ=I\). Substituting \(Pa,Pb\) into any exact ordinary formula and applying \(J\) to its outputs gives a new exact ordinary formula for the same full product. Its first covectors are precomposed with \(P\), so their support on a source list \(S\) equals the original covectors' support on the image list \(PS\). These are the checked [transport theorems](../../../lean/P_6_3/compact_support_averaging_lower_bound/Transport.lean). No relation between the independent first and second factors is introduced.

Suppose a source plane list \(S=(s_0,s_1)\) has support at least \(b\) in every exact ordinary length-fourteen formula. Suppose explicit field coefficients \(W\) also give, for the target plane list \(E=(e_0,e_1)\),

\[
Ps_a=\sum_{j=0}^{1}W_{a,j}e_j
\]

for each actual source-vector index \(a\). The transformed-formula theorem gives original-formula support at least \(b\) on \(PS\). The displayed inclusion gives support on \(PS\) at most support on \(E\). Thus support on \(E\) is at least \(b\). Any required lower bound \(c\le b\) follows as well. Neither invertibility of \(W\) nor a complete list of group orbits is needed.

The proposed finite cover applies this argument to every one of the 946 retained compact plane indices and every one of the 10,706 retained same-color plane indices. Each target record must explicitly identify a source representative, one of the 48 actual retained input/output transports, and the two-by-two coefficients \(W\). It must prove the two actual vector identities and the numerical comparison from the representative bound to the target's assigned bound \(\max(8,q)\). The original arrays and their index bindings are retained; a finite statement quantified over all those exact target indices establishes cover completeness.

Every source representative keeps an actual input left-inverse witness and an actual output-minor right-inverse witness. Their closed field identities prove source support at least \(\max(8,q_\mathrm{source})\) through the checked plane and support foundations. The [natural modulo-three matrix bridge](../sparse_product_minor_check/proof.md) can accelerate these field checks while preserving their exact conclusions.

This route need not prove the unused original target inverse identities separately: verified source minors and verified image inclusions already establish every target's required support bound. The final semantic audit must distinguish inherited target support theorems from direct target-minor inverse theorems. Source minors, actual product-transport identities, the compensated output inverse, every explicit target inclusion, each numerical comparison, and all target-index coverage remain required premises. A native basis reduction or orbit search may find these witnesses, but its correctness is not a premise once their actual finite identities are checked.

The generic Lean interfaces are `transported_included_lower` and `transported_included_weaker_lower` in namespace `TanukiP63.Support`. Their scope is all exact ordinary length-fourteen formulas, matching the current search and final zero-padding existence bridge; they do not assert a standalone restricted tensor rank theorem.

The additional checked generic natural inclusion interface writes each source and target list as a row matrix. Its modular product identity is
\[
S P^{\mathsf T}=W E\quad\text{over }\mathbb F_3.
\]
Here `NatProductsEqual` checks equality modulo three of every corresponding natural dot product, with actual field entries represented by their values in \(\{0,1,2\}\). The checked natural matrix equality bridge gives the displayed field matrix equality. Its row and column coordinates then give exactly \(Ps_a=\sum_j W_{a,j}e_j\), using commutativity to reorder the input-coordinate products. `input_list_inclusion_of_nat_check` and `nat_included_transport_lower` apply this argument in arbitrary source and target list dimensions. They therefore cover both two-vector plane records and three-vector records. Their complete scratch Lean check used standard axioms only; public promotion and all numerical record checks remain separate obligations. No modulo comparison is treated as a field equality without this bridge.
