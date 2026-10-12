# Complete composition of the thirteen-slot code cover

This proof gives the final mathematical assembly of the binary full polynomial
product obstruction. Its finite premises are the accepted heavy-shape cover,
raw-choice covers and coordinate maps, direct transports, actual representative
records, and representative failed-tree conclusions. Acceptance of every
concrete finite premise remains a separate verification obligation. No outside
rank theorem, native matrix-rank computation, SAT result, distinct generator-row
condition or minimality assumption is used.

All spaces and maps below are over the actual field `F_2`. Put
`V = F_2^8`, `C = F_2^13`, and `Y = F_2^5`. An arbitrary original model consists
of an injective linear map `phi : V -> C`, a linear syndrome map
`sigma : C -> Y` with `ker(sigma) = range(phi)`, and every saved labelled lower
bound on the ordinary thirteen-coordinate Hamming weight of `phi(q)`.
These are precisely the fields of `ThirteenSyndrome.Model`.

The result assembled here is: for every such model there are a permutation
`e` of the same thirteen positions and an injective actual representative map
`G : V -> C` such that

\[
 S_eG(q)\in\ker\sigma\quad\text{for all }q,
 \qquad
 \neg\exists F:\ V\to\mathbb F_2^{11},\
       \operatorname{Necessary}(\operatorname{wt}\circ G,F).
\]

Here `(S_e z)_i = z_(e^{-1}(i))`; thus `S_e(e_i)=e_(e(i))`.
`Necessary` means that the graph's quotient projection is injective and every
actual saved contraction color is at most the indicated true codeword weight.
This is exactly the hypothesis consumed by
`OutputCodeObstruction.no_ordinary_bound_of_complete_code_cover`.

## The exact finite premises

The following are required with their actual getters and bounded indices.

* `AcceptedShapes` supplies the complete unmarked and marked heavy covers.
* For each `f < 14`, `AcceptedFrame` supplies the raw records for that exact
  literal frame. Every record passes the unchanged `recordCheck`; its singleton
  words are strictly increasing; and the actual record count equals the
  frame's binomial domain cardinality. Block checks must be assembled with their
  exact lengths and boundaries to obtain these global premises.
* Every coordinate map selected by a raw transport record passes
  `coordinateMapCheck` at its exact frame and index. Any faster getter equals
  the original `frame.coordinateMaps` getter on these bounded indices.
* For every family-local normalized index `i < N_f`, the direct predicate is
  accepted at global vertex `O_f+i`, using the exact normalized target word,
  forward witness, inverse witness and compact destination address.
* For every global representative index `j < 2431`, the compact address equals
  the three corresponding fields of the full record at `j`; its `caseIndex`
  equals `j`; `representativeAddressCheck` binds its singleton word and actual
  thirteen syndrome columns to its own family frame; and `representativeCheck`
  binds its actual matrices, inverse domain basis and all true ordered weights.
* The failed-tree theorem at that same global representative index excludes
  `Necessary` with its actual case-weight getter. That getter equals the full
  record's `orderedWeights` getter for every bounded eight-bit word.

The family-local lengths and global vertex offsets are the literal values:

| `f` | `N_f` | `O_f` |
| --- | ---: | ---: |
| 0 | 15031 | 0 |
| 1 | 30493 | 15031 |
| 2 | 16244 | 45524 |
| 3 | 3363 | 61768 |
| 4 | 334 | 65131 |
| 5 | 195 | 65465 |
| 6 | 18 | 65660 |
| 7 | 13 | 65678 |
| 8 | 43 | 65691 |
| 9 | 1520 | 65734 |
| 10 | 2788 | 67254 |
| 11 | 1228 | 70042 |
| 12 | 191 | 71270 |
| 13 | 63 | 71461 |

Their intervals are disjoint and cover exactly the 71,524 vertices. A
representative's `normalizedIndex` is family-local. A direct inverse witness's
`normalizedIndex` authenticates the global vertex. The two fields are used in
their respective roles; equality between them is not a premise.

## Canonical heavy shape without changing the original code

Apply `canonical_model_exists` to the arbitrary original model `m`. The checked
heavy shape and occupied-basis extension give `f < 14` and a canonical model
`n` on the same thirteen positions. Its heavy set is exactly the literal
family's heavy set. An unmarked family has no triple class; a marked family's
unique triple point is the unit with packed value one. Every complement unit
from the family's heavy rank through coordinate four is an actual singleton.

The transformations producing `n` are actual invertible syndrome maps. They
postcompose the syndrome map and leave `phi` unchanged. In particular

\[
 n.\phi=m.\phi,\qquad \ker n.\sigma=\ker m.\sigma.
\]

The current endpoint returns these two equalities. They suffice for the final
join; its proof also constructs the syndrome maps themselves. No permutation,
deletion or compression of the thirteen positions occurs in this step.

For a point `p`, let `mu_n(p)` count its actual position fiber. Let `S` be the
canonical singleton point set, namely occupied points minus heavy points.
The checked multiplicity bound and unique triple imply that the actual heavy
multiplicities equal the frame's literal `actualMass`. Therefore the complete
actual histogram is

\[
 \mu_n(p)=\operatorname{actualMass}_f(p)+1_S(p)
 \quad\text{for every }p\in Y.
\]

Indeed a heavy point has the specified multiplicity, a singleton has
multiplicity one, and any other point is unoccupied and has multiplicity zero.
The position fibers partition all thirteen positions. Counting them gives
`13 = sum(actualMass_f) + |S|`, so `|S|` is the frame's literal singleton count.

Encode `S` as a finite set of five-bit points. Its cardinality is unchanged.
It contains every required complement unit, excludes zero, excludes heavy
points, and excludes sums of distinct heavy points by `heavy_sum_absent`.
The exact frame identities put its optional remainder inside the available
point set. `choice_domain_member` therefore places this finite set in the
frame's raw domain. It is unnecessary to construct a new membership word.
`frame_exhaustive` supplies an existing checked record whose singleton word
encodes exactly `S`. The complete counting and mask argument is also given in
[canonical_singleton_domain.md](../thirteen_syndrome_normalization/canonical_singleton_domain.md).

## A checked raw record yields a normalized target

Write `w` for this record's word. Its `recordCheck` gives the actual domain
predicate and exactly one of the three allowed tags. Other tags are rejected.

If its tag is the triple violation, the checked nonzero frame triple is the
canonical point of multiplicity three. The record identifies another occupied
point `q`, different from that triple, and the occupied point `q+p`. The
occupied mask is exactly the union of the actual heavy and singleton sets by
the preceding histogram. Thus `triple_sum_absent` contradicts the record.
Unmarked families cannot enter this case because their triple mask is zero.

If its tag is the seventeen-triangle violation, `trianglesCheck` supplies the
actual thirteen-entry literal column list and seventeen distinct three-position
support words, each with zero actual column sum. The histogram supplies a common
permutation from these literal columns to the actual columns of `n`, by
`permutation_from_histogram`. Apply `permuteModel` with that permutation; its
`column_permute` theorem identifies each actual column with the literal one,
and it preserves every labelled weight bound. `triangles_check_false` then
contradicts the checked sixteen-triangle bound. Its supports refer to actual
thirteen-coordinate positions, including repeated syndrome classes.

Consequently the record has the transport tag. The accepted coordinate map at
its exact selected index supplies an actual `U in GL(5,2)` preserving every
heavy multiplicity and the marked point. The record's image equality and bound
give a family-local index `i < N_f` with

\[
 U(S)=\operatorname{syndromeSet}(\operatorname{target}_f(i)).
\]

No canonical-minimum algorithm or orbit count is invoked in this implication.
Raw domain cardinality and a checked witness for every raw record give the
coverage. The normalized target need only be the actual bounded entry named by
this surviving record.

## The direct witness reaches the globally addressed actual representative

At global vertex `v = O_f+i`, apply the accepted direct predicate with source
word `target_f(i)`. Its forward witness chooses `j < 2431`. The inverse
authenticates `v`, not the family-local index. Let `a` be the compact address
at `j` and `r` the full representative record at `j`. The compact-field binding
gives

\[
 a=(r.\mathrm{familyIndex},r.\mathrm{normalizedIndex},r.\mathrm{singletonWord}).
\]

`direct_transport_sound` gives an actual `T in GL(5,2)` preserving the frame's
heavy multiplicities and marked point, together with

\[
 a.\mathrm{familyIndex}=f,\qquad
 T(\operatorname{syndromeSet}(\operatorname{target}_f(i)))
       =\operatorname{syndromeSet}(r.\mathrm{singletonWord}).
\]

Hence `r.familyIndex=f`; its separate representative-address check uses exactly
this frame. That check gives the equality of actual array values

\[
 r.\mathrm{syndromeColumns}
   =\operatorname{literalColumns}(f,r.\mathrm{singletonWord}).\mathrm{toArray}.
\]

This is indispensable. Compact destination agreement alone would not identify
the actual check matrix or its position order. The representative's accepted
array check additionally gives length thirteen and bounded five-bit entries.

Put `W = T U` and `n' = rebase(n,W)`. This is again an actual thirteen-position
model with the same code and kernel. Since both factors preserve `actualMass`,
so does `W`. Its singleton set is the representative singleton set. For any
target point `p`, invertible fiber transport gives

\[
\begin{aligned}
 \mu_{n'}(p)
 &=\mu_n(W^{-1}p)\\
 &=\operatorname{actualMass}_f(W^{-1}p)+1_S(W^{-1}p)\\
 &=\operatorname{actualMass}_f(p)
        +1_{\operatorname{syndromeSet}(r.\mathrm{singletonWord})}(p).
\end{aligned}
\]

The last line is precisely the checked representative column histogram.
`literal_columns_count` and the actual length thirteen permit
`permutation_from_histogram` to choose one permutation `e` with

\[
 \operatorname{column}_{n'}(e(i))
  =\operatorname{decode}(r.\mathrm{syndromeColumns}[i])
  =H_r(e_i),
\]

where `H_r` is the actual linear syndrome map of the representative. Thus
`columns_transport` gives, with the stated orientation,

\[
 H_r=n'.\sigma\, S_e=W\,n.\sigma\,S_e.
\]

This single permutation moves all thirteen positions together, including
every occurrence of a repeated syndrome point. No independent ordering of
generator coordinates is used. [The constructive transport proof](../prefix_refined_output_code_obstruction/representative_code_transport.md)
describes the equivalent inverse orientation for the representative kernel.

## The ordered representative map and the failed-tree weights

The accepted full record gives its actual kernel generator `K_r : V -> C` and
its actual domain-basis map `D_r : V -> V`. Define

\[
 G=K_rD_r=\operatorname{orderedGenerator}(r).
\]

`representative_structural_sound` proves all the needed meanings:

\[
 G\text{ is injective},\qquad H_rG=0,\qquad
 r.\mathrm{orderedWeights}[q]=\operatorname{wt}(G(q))
 \quad\text{for every actual eight-bit word }q.
\]

The generator's identity minor gives injectivity, the actual binary column
equations give zero syndrome, and the two-sided domain-basis identities give
injectivity of the ordered map. Its field evaluations and actual position
counts give the weight equality. A proof that saved generators exhaust
`ker H_r` is not necessary for this assembly: injected `G` with `H_rG=0` is
sufficient.

The displayed column identity and zero-syndrome equation imply
`S_eG(q) in ker(n'.sigma)` by `representative_kernel_membership`, using the
identity syndrome equivalence on `n'`. Rebase kernel equality and the canonical
kernel equality give

\[
 S_eG(q)\in\ker(m.\sigma)\quad\text{for every }q.
\]

At the same global address `j`, the case-array binding gives its weight getter
equal to `r.orderedWeights` for all 256 actual labels. The accepted tree theorem
excludes `Necessary` with that getter. `no_true_representative_graph` substitutes
the true ordered weight equality and therefore excludes `Necessary` with
`wt(G(q))`. Together with the preceding permutation, kernel membership and
injectivity, this proves exactly the complete-code-cover statement at the
start of this document.

## Final contradiction for the original polynomial tensor

Suppose an ordinary full-product formula has at most sixteen terms. Padding,
three-evaluation normalization and `ordinary_bound_implies_full_model` supply
an original model `m` and a necessary actual covector graph `F_0` on its labels.
Apply the assembled code cover to obtain `e,G` and the failed representative.

The original kernel has a genuine inverse label map because `phi` is injective
and its range is exactly that kernel. Therefore

\[
 Q(q)=\phi^{-1}(S_eG(q))
\]

is linear and injective. It is a genuine equivalence on the same
eight-dimensional label space. `transfer_image` says `phi(Qq)=S_eG(q)`.
The common position permutation preserves Hamming weight, so

\[
 R(F_0(Qq))\leq\operatorname{wt}(\phi(Qq))
       =\operatorname{wt}(S_eG(q))=\operatorname{wt}(G(q)).
\]

Its quotient projection is still injective, by composition. This is the
representative's necessary graph, contradicting its accepted failed-tree
conclusion. `transfer_necessary` and
`no_ordinary_bound_of_complete_code_cover` express exactly this contradiction.
The separately checked seventeen-term full-product witness supplies the upper
bound. Thus the complete acceptance and composition of the stated premises
give ordinary rank seventeen for `P_6(2)`; neither this assembly proof nor a
partial collection of numerical leaves alone constitutes that final kernel
release.
