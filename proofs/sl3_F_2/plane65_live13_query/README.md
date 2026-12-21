# A necessary restricted-pencil query for a thirteen-live plane65 family

The frozen encoder in `code/sl3_F_2/plane65_live13_query.py` explores
the next unresolved case of the proposed universal plane65 capacity
theorem. Its inputs are a plane index in the eight-plane finite table
and one of six ordered multiplicity triples. No negative result is
claimed in this proof specification, and no new constraint is admitted.

The canonical encoder is byte-identical to the original frozen scratch
input `.work/analytic/plane65_live13_query.py`; its SHA256 is
`b2233ab72ff7ea4cdcc1b049db49114bdf51e010ae95ab903303c977f116840f`.
The parent-owned replay driver is
`code/sl3_F_2/run_plane65_live13_query.py`. `input.json` preserves the
original encoder identity and additionally records these canonical paths.

Assume an actual ordinary eighteen-term decomposition has exactly
thirteen first-family factors live on a plane R. The candidate theorem
`../plane65_capacity13_18/README.md` forces all three first-family point
weights to be at least eight. If n1,n2,n3 are the multiplicities of
the three nonzero binary covectors on R, then their sum is thirteen
and every sum of two is at least eight. Thus each multiplicity is at
most five. The only unordered possibilities are (3,5,5) and (4,4,5).
Their three permutations each give exactly six ordered cases. The
other five first-family factors restrict to zero on R.

Order terms by these four restriction blocks, putting the zero block
last. Within each block sort the concatenated second and third raw
eight-bit factors lexicographically. Such sorting only relabels tensor
summands and preserves every equation and factor-family bound.

For each slot the encoder has sixteen raw variables for the complete
second and third factors. There are 288 raw variables in the actual
length-eighteen query. The first-family restriction on R is fixed by
the chosen multiplicity triple. It need not encode first-family
extensions outside R because they never enter the necessary equations.

Let x,y be the listed independent plane basis. For each of these two
directions the encoder imposes all64 coefficients of the actual
contraction matrix M_x or M_y:

`M_i[j,k] = sum_t a_t(i) b_t[j] c_t[k]`.

These128 equations exactly encode the restriction R x V x V. Slots
in the zero-restriction block contribute zero. The remaining clauses
require the second and third families to each be live at least
thirteen times on R and to have weight at least eight at every nonzero
point of R. These are the same candidate universal bounds already
proved mathematically for all modes. The optional `point_floors=True`
also adds all actual point-contraction rank floors in these two modes
and the candidate weight-eight floors on all24 class27 directions.

Each AND and XOR gate is an equivalence. A live literal is the OR of
the two basis evaluations, expressed as the negation of an AND of
their negations. Cardinality circuits are the established one-direction
sequential counters: the final positive literal entails its floor,
and every input satisfying that floor extends by giving all counter
variables their intended threshold values. Lexicographic gates have
the established exact gate semantics. Thus every actual decomposition
in this case extends to a satisfying assignment of the query.

A SAT model of this query is only a restricted-pencil relaxation. It
does not certify a full bracket decomposition. `verify` checks all128
restricted coefficients and every encoded family bound independently
of the auxiliary gate values. An independently verified UNSAT result
would exclude the corresponding plane/multiplicity case, conditional
on formalization of this coverage and of the preceding universal bounds.
Excluding all six cases for every plane would prove live at least
fourteen. One plane's cases can be transported through the existing
actual automorphism orbit only after that transport is included in the
formal coverage; the API supports all eight planes without this premise.

The encoder also supports actual19-term positive controls. For every
plane, `positive_control` computes restriction multiplicities from the
known D19 algorithm, sorts the actual terms by the prescribed blocks,
fixes every raw opposite-factor bit, and checks all128 actual contraction
coefficients and all family bounds. These are genuine actual-tensor
controls for the same circuit generator, with length nineteen and the
corresponding larger live multiplicities. The global certified interval
remains18–19.
