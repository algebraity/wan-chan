The checked endpoints establish ordinary tensor rank **17** for multiplication
of two polynomials of degree less than six over \(\mathbb F_2\), with the entire
product of degree at most ten. The two input linear forms in every term are
independent choices, and each output factor has eleven arbitrary coefficients.
Zero factors, repeated factors and every natural term count are allowed.

The [final proof](../../../lean/P_6_2/rank_17_certification/Complete.lean)
constructs its certificate from the unconditional fourteen-family raw getter
and the unconditional exclusions of all 2,431 representative graphs. Its five
advertised endpoints have no remaining certificate, raw-acceptance or graph
premise. They exclude length sixteen, give the lower bound for every ordinary
coefficient formula, give the same bound for genuine polynomial formulas, and
combine these bounds with the explicit seventeen-term witness in the two
corresponding exact-rank statements. The separate
[direct type guards](../../../lean/P_6_2/rank_17_certification/EndpointTypes.lean)
assign the actual constants using `@` to the complete advertised types. This
checks the unconditional propositions themselves, including all binders.

In [the coefficient model](../../../lean/P_6_2/encoding_semantics/Polynomial.lean),
the target entry is one exactly when \(i+j=k\), for all
\(i,j<6\) and \(k<11\). `genuine_polynomial_iff` proves equivalence with
actual polynomial multiplication. Every input linear functional is represented
by an arbitrary six-coordinate dot product. The
[zero-padding theorem](../../../lean/P_6_2/encoding_semantics/ZeroPadding.lean)
appends zero terms to every length at most sixteen, including length zero, so
the length-sixteen obstruction proves the universal lower bound. The
[upper witness](../../../lean/P_6_2/rank_17_upper_bound/Witness.lean)
checks all 396 target coefficients in the ordinary Lean kernel. Its symmetric
choice of input factors is sufficient for existence; the lower theorem allows
the factors to differ.

The lower-bound composition uses all thirteen tail code coordinates.
It allows zero and repeated generator rows and syndrome coloops. The finite
heavy-shape cover, all fourteen raw families, actual coordinate transports and
all representative transports exhaust the allowed cases. The same thirteen
positions are permuted together; the actual coefficient labels and codeword
weights are retained. Graph maps are \(\mathbb F_2\)-linear and have injective
quotient projection. The colour bounds are certified by actual inverse
minors, rather than an assumed native rank computation. The six symmetry maps
preserve this necessary predicate. The failed-tree argument covers every
permitted extension, with cache correctness proved along valid root paths and
earlier-child induction excluding complete embeddings. No assertion of cache
correctness for arbitrary unreachable nodes is needed.

The prior independent
[complete raw binding](../output_graph_raw_syndrome_cover_verification/agent4_complete_raw_binding.json)
authenticates all 2,731,613 raw records and the actual expected-length getters.
The prior independent
[complete graph binding](../saved_graph_case_dispatch/agent4_complete_graph_binding.json)
authenticates all 38 disjoint intervals and all 2,431 actual graph exclusions.
The final checker rehashes the exact objects consumed by both final compilers,
the genuine pre-command source pins and import manifests, and the complete
recursive public dependency closure. It records any differing serialized
objects from the earlier component audits explicitly; equal source digests do
not imply equal object digests. Historical missing import manifests are not
retroactively asserted.

The [immutable independent receipt](agent4_final_rank_binding.json) binds these
semantics to the successful final proof, five exact-type guards and full
dependency audit. All reported axioms are among `propext`, `Classical.choice`
and `Quot.sound`; no admitted theorem or trusted native Boolean reduction is
used. This review launches no new Lean or SAT process and does not claim that
the separate fresh-all-source reproduction has already run. The rank
conclusion follows from the unconditional Lean certificate and explicit upper
witness. The SAT portfolios supply no global UNSAT premise to this proof.
