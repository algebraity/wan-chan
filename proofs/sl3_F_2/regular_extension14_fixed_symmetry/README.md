# Six actual-automorphism representatives of the eighteen orbit14 cases

This is a semantic symmetry reduction of
[regular_extension14_fixed_query](../regular_extension14_fixed_query/README.md).
It does not change that frozen emitter or its eighteen CNF inputs.
No refutation or new global rank bound is claimed.

Let R={27,230,253} and U=span(R,5). The actual trace-tensor
automorphisms fixing both subspaces form the three-element group
with PC.autImgs indices0,92,322. These are actual simultaneous
automorphisms of all three inputs of tau. Their invariance is
checked on every one of the512 basis tensor coefficients, and
their setwise actions on R and U are checked explicitly.

For an automorphism phi in this group, transport an actual
decomposition by replacing each factor f with f composed with phi.
The resulting tensor is still tau because

`tau(phi x,phi y,phi z)=tau(x,y,z)`.

The set of A factors vanishing on U is preserved, as is the number
vanishing on R. If a retained factor's U coordinates are
(a(x),a(y),a(5)), the new coordinates are obtained by evaluating
this linear functional on the U coordinates of phi(x),phi(y),phi(5).
The latter are explicitly recorded for each automorphism. The image
of5 may differ from5 by an R input; this is the appropriate actual
pullback, not an independent opposite-color normalization.

Applying this coordinate action to each of the thirteen retained
first-family restrictions gives a permutation of the eighteen
histograms. Its six orbits, in the frozen case-index ordering, are

`(0,8,14), (1,10,17), (2,11,15), (3,9,16), (4,7,13), (5,6,12)`.

Cases0 through5 are therefore representatives. The finite data in
[data.json](data.json) gives, for every original case, a group
element taking its first-family histogram by pullback to the
specified representative.

This transport also preserves all necessary premises of the
compressed query. R live counts and the three R weights are
permuted. Tight and near affine inputs are permuted, and their
actual radicals are transported with them by tau invariance.
Consequently transported B/C factors lie in the representative's
tight-radical domains and admit its near selectors. The weight-eight
and weight-nine rank-one R conditions are preserved. Finally,
jointly reorder complete terms within first-family restrictions
to restore the representative's fixed alpha ordering and B/C lex
ordering. All192 actual equations in that query then hold, with
their own intended auxiliary gate values.

Thus any actual decomposition covered by any of the eighteen cases
gives a model in one of the six representative cases. Verified
refutations of cases0..5, together with formal semantic coverage,
would suffice to exclude this common-kernel orbit. Other extension
orbits remain separate. The reduction relies on actual binary
automorphisms and the already frozen finite histogram partition.
