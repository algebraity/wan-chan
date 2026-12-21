# Matrix-space literature reviewed 14 October 2026

Three primary papers received separate reviewed digests and metadata:

- [de Seguins Pazzis: binary upper-rank-two spaces](deSeguinsPazzis2015_upper_rank_two/REVIEW.md)
  has a genuinely F2 classification, with additional binary cases absent over
  larger fields. Its hypotheses require primitivity and an upper bound on
  every matrix in the linear space.
- [Byrne–Cotardo: rank-one generation and tensor codes](Byrne_Cotardo2021_tensor_codes/REVIEW.md)
  confirms the slice-generation formulation over arbitrary fields. Its useful
  explicit companion-pencil constructions have field-size restrictions. An
  overly general printed distinct-eigenvalue statement is excluded by a
  displayed elementary binary counterexample.
- [Ye–Lim: structured matrix products](Ye_Lim2016_structured_matrices/REVIEW.md)
  puts its skew-symmetric and commutator sections over algebraically closed
  fields and supplies no exact ordinary binary lower bound from those sections.

No redistribution permission was established for these arXiv PDFs beyond
arXiv's own nonexclusive distribution license. The repository stores precise
digests, links and permission metadata; it omits new PDF copies. Previously
saved CC-licensed papers remain unchanged.

The review produced two independently proved local candidates:

- [Alternating upper-rank-two support dichotomy](../../proofs/sl3_F_2/alternating_upper_rank2_structure/README.md):
  a characteristic-two alternating linear space with every matrix rank at
  most two has a common bivector factor or a common image of dimension at
  most three. Its potential near-tight use requires establishing the upper-rank
  premise, not merely checking the generators.
- [Exact binary rank five of the 3-dimensional alternating space](../../proofs/sl3_F_2/alternating_three_rank5_F2/README.md):
  an explicit five-term decomposition and a49-matrix quadratic-image argument
  give matching upper/lower bounds. This supplies a local positive control;
  assigning rank six to this semisimple quotient would be incorrect.

A separate source-inspired pencil candidate is the elementary field-independent
tightness criterion: a pencil with an invertible m-by-m slice has ordinary rank
m exactly when the slice ratio is diagonalizable over the base field. Before
using it, identify the same invertible quotient and its actual common basis;
do not import the large-field m+1 constructions as binary statements.

These candidates are proposed only for independent review and Lean semantics.
They close no remaining rank-four weight 4/5/6 branch and are not admitted as
outside-source constraints. The exact F2 goal remains first and the certified
ordinary interval remains 18–19.
