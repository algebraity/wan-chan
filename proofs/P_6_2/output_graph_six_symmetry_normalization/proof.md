# Normalize graph embeddings by six explicit linear symmetries

Status: complete finite-group analytic normalization with explicit matrix and table-invariance checks. Formal verification is required before using its exclusions in a finite failed-embedding checker. This proof concerns a necessary colored graph-embedding problem; it changes no production formula or search assignment.

Use the packed coordinates from the [graph-code bridge](../prefix_refined_output_code_bridge/proof.md). A packed word \(v=(q\ll3)\mathbin{\mathrm{or}}t\) decodes the actual output covector

\[
(q\ll1)\mathbin{\mathrm{xor}}t_0
\mathbin{\mathrm{xor}}(t_1\ll10)
\mathbin{\mathrm{xor}}(t_2\cdot2047).
\]

The low three packed coordinates span the actual evaluation subspace \(E\); the high eight packed coordinates give the quotient projection \(\pi(v)=v\gg3\). Addition of packed words is bitwise XOR, exactly actual field-vector addition.

For \(v\notin E\), let \(R(v)\) be the saved lower bound in the [complete actual minor certificate](../complete_prefix_conditional_output_support/certificate.json), at record \((q,t)\). For convenience put \(R(v)=0\) on \(E\). Every actual formula yields a linear graph embedding \(F:F_2^8\to F_2^{11}\) such that \(\pi F\) is invertible and

\[
R(F(a))\leq\operatorname{wt}(\psi(a))
\quad\text{for every }a\in F_2^8,
\]

where \(\psi\) is its transported literal representative code. Indeed the actual inverse minors give \(R(v)\leq\operatorname{rank}M(v)\), and the graph bridge gives the opposite rank upper bound by the codeword weight. We refer to this as the saved-lower-bound embedding predicate. It is necessary even if a saved lower bound were not maximal.

## The six linear maps

The [certificate](certificate.json) lists six eleven-by-eleven actual binary linear maps by their eleven packed basis-image columns. Their literal columns are:

| Map | Packed basis-image columns |
| --- | --- |
| 0 | 1,2,4,8,16,32,64,128,256,512,1024 |
| 1 | 2,1,4,2047,1024,512,256,128,64,32,16 |
| 2 | 4,2,1,1367,818,544,960,640,768,512,1021 |
| 3 | 2,4,1,2047,1021,512,768,640,960,544,818 |
| 4 | 4,1,2,1367,1633,544,480,160,96,32,25 |
| 5 | 1,4,2,8,25,32,96,160,480,544,1633 |

For a field vector \(v\), its image is the XOR of the listed columns whose input coordinates are one. Thus the maps are linear by construction. The saved multiplication table is checked on all eleven actual basis vectors, and has the identity at map zero and a two-sided inverse for every map. This proves the maps are invertible and form a group \(G\) of size six. The three low-coordinate columns of every map permute \(1,2,4\), so each preserves \(E\) and induces an invertible linear map on the quotient.

Finally, for every one of the 2,040 packed words outside \(E\), the finite certificate checks

\[
R(g(v))=R(v)\qquad\text{for every }g\in G.
\]

The check authenticates the unchanged source lower table and all 12,240 comparisons. This is a finite equality of saved lower values, not a claim derived from a native matrix-rank routine.

It follows that if \(F\) satisfies the necessary saved-lower-bound embedding predicate, so does \(gF\) for any \(g\in G\). Linearity is preserved by composition; \(\pi(gF)\) remains invertible because \(g\) induces a quotient isomorphism; and the saved lower values of every image remain unchanged. No assertion that an arbitrary postcomposed map itself reconstructs a tensor formula is needed. The finite checker excludes this necessary embedding class, which is closed under these maps.

## Lexicographic orbit normalization

Fix the literal ordered eight-vector domain basis of a representative code. For an embedding \(F\), list its eight packed basis images in order. Its finite orbit under \(G\) contains a lexicographically least tuple; choose an embedding \(F_*\) with that tuple. It still satisfies the same necessary predicate by the preceding argument.

For each depth \(d=0,\ldots,7\), let \(G_d\) be the subgroup of maps fixing the first \(d\) basis images of \(F_*\) pointwise. Its next packed image \(v_d\) satisfies

\[
v_d\leq g(v_d)\qquad\text{for every }g\in G_d.
\]

Otherwise \(gF_*\) would have the same earlier tuple entries and a strictly smaller entry at position \(d\), contradicting lexicographic minimality. This proves one simultaneous normalization for all eight depth conditions; successive normalization steps need not be assumed.

An exhaustive graph checker may therefore omit a candidate next image if some listed map fixes every current basis image and sends that candidate to a smaller packed word. Every admissible embedding has a normalized representative that avoids all these omissions. The usual projected-independence and actual lower-bound exclusions remain as specified in the graph-code bridge. Every surviving candidate must still have its exact child unless one of those other certified exclusions applies.

At depth zero, all six maps are available. The saved table has three canonical first-image orbits with lower two, nine with lower three, forty with lower four, 132 with lower five, and 188 with lower six. These counts are verification metadata; correctness follows from the explicit group orbit normalization rather than their totals.

[verify.py](verify.py) checks source binding, the actual binary basis-image maps, all multiplication and inverse identities, the evaluation-subspace and quotient meanings, and every saved lower-value equality. It imports no matrix-rank routine. Formal use must establish the same group action, quotient preservation and finite orbit-minimum argument for the actual typed graph-embedding predicate. This normalization yields no global rank consequence without the exhaustive syndrome coverage and failed-embedding checks.
