# Check ordered codeword weights by literal payloads

Let `O` and `W` be a representative's saved arrays of original domain points
and ordered weights. The original predicate requires both array lengths to be
256, the original point and weight bounds, and, for each `q < 256`,

\[
O[q]=D(q),\qquad W[q]=\operatorname{wt}(G(D(q))).
\]

Here `D` and `G` are the same actual saved binary linear maps as in the
[representative transport proof](representative_code_transport.md). Weight
counts all thirteen actual code coordinates. No point or coordinate is omitted.

A payload predicate retains the same length and element-bound checks, forms
`O.toList.zip W.toList`, and checks its indexed entries once. At its natural
index `q`, the pair `(o,w)` must satisfy exactly `o=D(q)` and
`w=wt(G(D(q)))`. Since both input arrays have length 256, their zip has length
256; the zip neither truncates a mismatched array nor loses a final label.
For each `q < 256`, the indexed zipped pair is exactly `(O[q],W[q])`.
Therefore acceptance of the payload conjunction proves both original
equalities at every bounded label. Conversely, those two original equalities
imply acceptance of every payload entry, and hence of the whole conjunction.

This gives equivalence with the original ordered-weight predicate by the
generic meaning of Boolean conjunction and indexed list zip. A complete fast
representative predicate must retain all the other original conjuncts: actual
syndrome and generator bounds and minors, zero syndrome, transpose identities
and two-sided domain inverse checks. Replacing only the equivalent ordered-
weight conjunct consequently preserves acceptance of the entire actual
representative certificate. Formal verification must prove the stated zip and
predicate equivalence before using this evaluation optimization; literal native
binding remains corroboration of the unchanged data.
