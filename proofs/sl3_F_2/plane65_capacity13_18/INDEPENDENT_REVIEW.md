# Independent review of plane65 live-thirteen and point-weight-eight

The primary proof is sound for ordinary decompositions with at most
eighteen terms, allowing zero and repeated factors. It correctly
composes the pending live-twelve and tight-companion theorems and the
generic matrix radical-defect lemma. It does **not** assume the two
opposite families have live count exactly twelve.

If A-live=12, no-seven and the conditional companion-weight theorem
exclude weights seven and six respectively. The exact point profile is
8,8,8. On each A-active eight-slot group I_x, the product is the actual
rank-six slice and annihilates R on both sides. Each opposite family
has at most six zero restrictions, so its restriction matrix on I_x has
positive rank. The radical-defect bound forces both ranks to be exactly
one.

Any two A-live slots have nonzero A covectors on a binary plane; their
two-point supports inside the three nonzero points intersect. They lie
in a common I_x. Consequently any two nonzero opposite B restrictions
in the entire A-live set are equal, since they lie in one rank-one
binary space. The same applies to C. A nonzero B restriction exists
there because B-live≥12 but at most six slots lie outside A-live.
Its kernel point y therefore has all B-active slots outside A-live,
giving weight_B(y)≤6. The actual rank-six floor forces equality.
The analogous C construction gives another tight occurrence in a
different mode on the same common-radical plane, contradicting the
already written cluster theorem. Neither uniqueness of a term nor a
global lower-bound theorem entered the argument.

Thus live12 is impossible, establishing live≥13. Tight weight six
would make both opposite modes live at most12; near weight seven
would make one live at most11. Both contradict the new live13 bound.
All point weights are therefore at least eight.

The independent audit reconstructs the actual packed3x3 tensor,
exhaustively rebuilds all common-radical planes, verifies the complete
24-point irreducible characteristic-polynomial/order-seven class,
all512 possible subsets of nonzero opposite restriction values on the
three A colors, all9 pairwise support witnesses and all actual512
coefficients and proposed bounds on the six genuine19 controls.
It checks exact equality of all24 live and72 point threshold units,
as well as the frozen input hash. The rank-one propagation check is
strictly about binary restrictions; the generic matrix lemma and
universal composition still require matching Lean proofs.

Run `PYTHONDONTWRITEBYTECODE=1 python3
proofs/sl3_F_2/plane65_capacity13_18/independent_audit.py` from the root.
All new theorem dependencies and packet admission remain pending.
The currently certified global interval remains18–19.
