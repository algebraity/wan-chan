# Independent review: PASS

Both conditional binary Cartan refinements are sound with their stated full-coordinate premises. Neither supplies a global tensor-rank, SEM12 or FLAG premise, and neither is asserted over extension fields.

Data: `722725923339d31b575a3900be0f27ebf500c6501af1fd1372a94996e54aba0c`.
Primary source: `a11400f74b96f0ea17816d7c25641b10e3095aa3e47b5b4fbef4a3d91ce45f0c`.
Independent audit: `276c35597ad31b00556c25595259680bdb934f02b24bae8bde17a2f6d6da56df`.
Independent receipt: `480bc67dd626ed1e728a13702d10479ca0273b198131a516cd778c470e77fe43`.

The first lemma uses the ACTUAL weights r=C_H(x), s=B_H(z). Its slice identities put r-times-B(W_x) and s-times-C(W_z), rather than the unweighted maps, in the original full A-column kernel. Their rank-four maps are injective, so the weighted anchor word r*s is nonzero and the graph through (z,x) is valid. Support coverage excludes the both-zero coordinate case. The independent audit checks every one of the six possible covered coordinate assignments and checks explicitly that the raw-product implication fails without coverage. On matching words the raw product is exactly the common binary word, so the actual H-only cross output is zero. The anchored quotient argument from the reviewed predecessor then excludes the forced dimension-three graph.

For the second lemma, H10 and full A rank six make the kernel dimension exactly four. The two rank-four unweighted codes inside it therefore coincide. Their matching graph has dimension four; quotienting by the anchor gives an invertible graph between the actual three-dimensional quotient spaces. The H contribution vanishes by the binary square identity. The residual remains in its stipulated fixed full first-image space of dimension at most two for every graph point; no restriction of this full output is substituted.

The independent implementation enumerates all 512 binary three-by-three matrices, recovers the exact 168 invertible maps, and uses complete point spans to verify the output-rank distribution 3:1,4:18,5:87,6:62. It supplies a positive independent output triple for every map and carries each triple through every one of the 168 actual six-image embeddings, checking 28,224 physical triples. The actual bases and all 12,096 cross coefficients are rebuilt independently from the flat three-by-three tensor helper. It imports no subject or predecessor verifier.

Thus each quotient graph spans at least three full physical output dimensions and cannot be hidden in the allowed residual. The finite GL3 calculation is a complete binary graph cover derived from the actual code maps, not a normalization of arbitrary tensor factors. Individual full A columns are never equated from missing weights.

Primary source, data and receipt remain unchanged. Replay took 0.801 seconds. Applications must separately prove the weighted slice and support-cover hypotheses or the full residual-image bound. Lean composition remains pending; the certified global ordinary F2 interval remains18--19.
