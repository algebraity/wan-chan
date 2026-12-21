# Two small normalized lift-completeness CNFs

These two conditional UNSAT queries can replace the twenty-million-prefix
finite enumeration in the complete triangle-free minimum-six classification.
Each query has exactly35 mathematical lift bits for one already completely
covered residual [12,7,4] type, expresses the normalized full-code conditions,
and blocks the168 explicitly verified valid lifts of that type. A verified
negative proves that the list is complete. The queries are not solved here;
Agent1 owns RAM proof replay and Agent3 exact CNF/normalization semantics.
No physical GL8 coordinate map is fixed or enumerated.

## Every relevant code has these normalized35 bits

The residual reduction from
[triangle_free_min6_residual18](../triangle_free_min6_residual18/README.md)
chooses a weight-six codeword c, puts its six support positions first and
puts one of the two explicit7-by-12 residual generators G in the last
positions. The original full code has generators

    c=(111111,000000000000),
    (L_i,G_i), i=0,...,6.

Adding c to each lifted row separately fixes its sixth L bit to zero.
The first five coordinate columns of L are seven-bit forms f_0,...,f_4,
exactly the35 free bits. Nonzero and distinct full factor columns make these
forms nonzero and distinct, since the sixth first-block form is zero. The
last-block generator columns are explicitly nonzero/distinct and cannot
coincide with the first block, whose c coordinate is one. A permutation of
the first five support coordinates sorts these forms in strict numerical
order, preserving every code property and leaving the sixth zero. These
normalizations retain every relevant full-support projective code; projectivity
and oddness follow from the already proved no-six-triple moment bounds.
They do not assume correctness of the168-lift output list.

## Code weight and minimum-six semantics

For a residual message x in F2^7, evaluate the first five forms, with one-count
j. The sixth bit is zero. The residual codeword has fixed weight w_G(x).
Its two full lifts have weights

    w_G(x)+j and w_G(x)+6-j.

Both residuals have minimum four and even weights. If w_G(x)=4, minimum six
is exactly 2<=j<=4. If w_G(x)>=6, minimum six is automatic. The two messages
with residual x=0 are the zero word and the chosen word c of weight six.
Thus the formula's explicit forbidden five-bit patterns for each weight-four
residual message are EXACTLY the full-code minimum-six condition.

## Exact weight-six flags and exclusion of six-triples

Index full messages by z=2*x+cbit. The codeword weight-six flags are:

* z=1 is true; z=0 is false.
* For residual weight four, z=2*x is six iff j=2, and z=2*x+1 is six iff j=4.
* For residual weight six, z=2*x is six iff j=0; z=2*x+1 is never six.
* Higher residual weights never give a weight-six lift.

Each equality j=k is encoded by its complete32-row Boolean truth table on
the five evaluated bits. The flag is forced true on the satisfying rows and
false on every other row. Hence negative use of these flags is legitimate;
no one-direction cardinality threshold is misused as an equivalence.

For every full input plane {a,b,a+b} whose three flags might be true, add
NOT flag_a OR NOT flag_b OR NOT flag_(a+b). Known-false flags are removed
at generation time. These clauses are exactly absence of a six-triple.
They check code-input identities, not literal codeword enumeration.

Both residual generators are even. Consequently oddness of the full code
is exactly that some lifted generator row has odd first-five parity. A
seven-literal disjunction of those five-bit XOR outputs expresses it. This
condition is already necessary for the triangle-free class by the exact
moment argument; it is included explicitly for propagation.

## Listed-lift exclusion and proof interpretation

All168 stored ordered forms for a residual type give35-bit assignments.
The blocked query appends one35-literal clause differing from that assignment
for each stored case. Therefore SAT would produce a NEW normalized odd,
projective, minimum-six, triangle-free lift outside the list. Conversely every
such omitted lift satisfies the CNF with its intended XOR/equality auxiliary
values. Independently replay-verified UNSAT consequently establishes that
ALL normalized lifts are among the168 cases.

The verifier checks each listed code's256 words directly and constructs all
intended auxiliary gates. In the unblocked formula every listed lift satisfies
every clause. In the blocked formula each listed lift fails exactly its own
one blocking clause. This checks the exclusion convention and gives336
positive formula controls without relying on enumeration completeness.
`build(type,blocked=False,control_index=i)` additionally fixes one selected
listed35-bit assignment for a RAM-SAT positive control.

## Formal dependencies and ownership

The formula uses complete AND/XOR truth gates and strict numerical form sorting.
Sorting is only within the first five chosen weight-six support coordinates.
It has no generic24-bit factor-row lex order and no physical tensor constraints.
The two residual representatives and their complete affine cap cover remain
inherited prerequisites. The already explicit336 code equivalence witnesses
can be checked separately after these two UNSAT queries replace the large
lift-completeness leaf.

Frozen source: `.work/analytic/triangle_free_min6_blocked_lifts18.py`, promotable
byte-for-byte to `code/sl3_F_2` by Agent1. API `build(residual_type,blocked,
control_index)` returns CNF,35 raw IDs and metadata. `decode` and `verify`
check a candidate lift. Source/input identities and exact counts are in
`input.json`; positive finite checks in `verification.json`. No solver proof
history is written to disk and no new rank bound is claimed here.
