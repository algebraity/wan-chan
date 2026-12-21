# A repeated minimum-six family forces a flag weight-six input

In an actual ordinary eighteen-term decomposition of the binary sl3 trace
tensor, suppose a selected factor family has minimum weight at least six
and contains a repeated nonzero factor p. Then there is an actual flag
(rank-one nilpotent) input x with p(x)=0 and selected-family weight six.
The proof uses the certified pencil lower bounds and plane65 point-weight
eight theorem, together with a new complete small-code argument. It uses
no completeness claim about the918-code catalogue. Lean composition is
pending, and this does not exclude rank eighteen by itself.

The purely coding part gives more structure. Every binary[16,7,>=6] code
is even, has at least44 weight-six words, and has at least128 distinct
two-dimensional subcodes with all three nonzero words of weight six.
Consequently a repeated full-support binary[18,8,>=6] family has at least
44 weight-six inputs in ker(p). Its parity functional is either zero or p.
If it is odd, every weight-six input annihilates p.

## Shortening and projectivity

For a binary[16,7,>=6] code, a zero coordinate would give a forbidden
[15,7,>=6] code. A repeated nonzero coordinate functional q would allow
shortening to ker(q), dimension six, and deleting its two zero coordinates,
giving a forbidden[14,6,>=6] code. Both nonexistence arguments, permitting
zeros and repetitions, are proved in
[minimum6_column_capacity18](../minimum6_column_capacity18/README.md).
Thus the sixteen-coordinate code is full-support and projective.

Its minimum cannot be seven: radius-three Hamming balls would require
`128*(1+16+120+560)=89216 <= 65536`. Therefore choose a weight-six word c.
Puncture away its six support coordinates. The kernel is span(c), and
the residual R has length ten, dimension six and minimum at least three,
by the already proved weight-six residual identity.

A rank-four parity-check matrix for R has ten distinct nonzero columns
in F2^4. They are ten of its fifteen nonzero points, omitting five.
The omitted five span dimension three or four. In dimension three their
two-point complement inside the seven-point space gives a single GL4
type. In dimension four their unique relation has weight three, four or
five, giving three types. Explicit missing representatives are

`[1,2,3,4,5]`, `[1,2,3,4,8]`, `[1,2,4,7,8]`, `[1,2,4,8,15]`.

The complete finite table covers all3003 five-subsets by invertible GL4
maps. Their orbit sizes are315,1680,840,168. Applying the map to the
parity-check rows and reordering its ten columns is a coordinate
equivalence of R, without any physical tensor orientation assumption.

## Every sixteen-coordinate code is even

For each of the four residual representatives, its weight-three words
span all six residual dimensions. Their counts are8,9,10,10; an explicit
six-word triangle basis is recorded for each. This is checked over all
1024 potential residual words and extends to every residual by the
complete missing-set transport.

For a residual word of weight three, its two lifts differ by c and have
total weight12. Each is at least six, so both have weight six and are
even. Lift a weight-three basis of R in this way. Together with the even
word c, these six even lifts form a basis of the original code. Hence
every original word is even. This is a direct structural proof; the
ordinary moment LP alone need not force evenness.

For length16 use the exact even-weight polynomial

`P(i)=-(i-8)(i-10)(i-12)/48`
`=1/2 + 13*K1(i)/64 + K2(i)/16 + K3(i)/64`.

It has P(0)=20, P(6)=1 and is nonpositive at every even i>=8. Full
support makes the first character moment zero; the higher moments are
nonnegative by the previously proved character identity. Therefore
`20+A6 >= sum P(w) >= 128/2=64`, yielding A6>=44.

## Complete finite lift cover and triangle lower bound

Fix one of the four residual triangle bases G. After putting c's support
first, choose the unique zero-sixth-bit lift gauge. The first five support
columns are(1,f_i), followed by(1,0), where f_i are six-bit linear forms.
Projectivity makes the five forms nonzero and distinct; permuting those
five support positions sorts them. Since each residual basis word has
weight three and its chosen lift has weight six, the five evaluation bits
have weight three in every basis row. Hence

`f1 xor f2 xor f3 xor f4 xor f5 = 63`.

The finite enumerator visits every increasing four-form prefix with room
for a fifth and sets the fifth uniquely by this parity identity. There
are binomial(62,4)=557845 prefixes per type. A candidate is discarded
only if its fifth form is not larger than the fourth, or if either full
lift of any residual word has weight below six. These conditions cover
every normalized sixteen-coordinate code and are sufficient for minimum
six. No further equivalence pruning is used.

There are606 valid normalized codes:312 in residual type0,198 in type1,
none in type2 and96 in type3. All128 words of every displayed code are
checked directly. The complete signatures are:

| Weight-six words | Weight-six planes | Normalized cases |
|---:|---:|---:|
|44|128|432|
|45|136|168|
|48|160|6|

A weight-six plane is counted from pairs of distinct weight-six words
whose sum has weight six, dividing by three. Each such plane has exactly
three pairs. Thus every sixteen-coordinate code has at least128 such
planes. The606 cases are a complete cover, not a claim of606 distinct
coordinate-equivalence classes.

For any fixed weight-six word, planes through it correspond bijectively
to weight-three words in its ten-coordinate residual. The complete
four-type residual cover therefore also proves that at most ten
weight-six planes pass through any one weight-six word.

## The repeated eighteen-coordinate family

Let E:F2^8->F2^18 be the selected family's injective evaluation map,
and let two of its coordinate functionals be the same nonzero p.
Restrict inputs to H=ker(p), dimension seven, and delete those two zero
coordinates. This gives a binary[16,7,>=6] code C0. Its weight-six words
lift to weight-six words of E on H, and its weight-six planes become
distinct physical planes contained in H. Therefore there are at least
44 such inputs and128 such planes in H.

The global parity functional sigma is the sum of the eighteen coordinate
functionals. Its restriction to H is zero because C0 is even. Thus
sigma belongs to span(p), and equals zero or p. In the latter case a
weight-six word, being even, must evaluate p to zero. This proves the
parity/activation claim without an external code classification.

## Actual physical hyperplane capacity

An actual six-triple plane is nine-live in the selected family, since
its three point weights sum to18 and each live binary factor contributes
twice. Its ordinary pencil rank is consequently at most nine. None of
its points is one of the24 special plane65 points, whose inherited family
weight is at least eight.

If such a plane has no flag point, it must occur in the certified pencil
table's subset with rank floor at most nine and with neither a flag nor a
special point. There are266 such physical planes. The complete table has
all10795 binary two-dimensional planes, independently matched against
the set `{x,y,x+y}`. The actual flag set and special orbit are rebuilt
from the documented trace tensor and actual automorphisms.

For every nonzero covector p, the number of these266 planes contained in
ker(p) is checked directly. The capacity histogram is

| Nonflag candidate planes in ker(p) | Covectors p |
|---:|---:|
|28|28|
|52|56|
|64|84|
|70|24|
|82|42|
|122|21|

Thus every hyperplane contains at most122 eligible nonflag planes. The
shortened code supplies at least128 actual six-triple planes in H.
They cannot all avoid flag points. At least one actual flag input in H
therefore has family weight six, proving the stated consequence.

More precisely, if the recorded nonflag capacity of ker(p) is c(p), at
least128-c(p) required planes contain a flag weight-six input. Every such
input belongs to at most ten required planes, giving at least
`ceil((128-c(p))/10)` flag weight-six inputs in H. This bound ranges from
one to ten over the six covector classes. The independently reviewed
strict-live theorem makes both opposite families at least14-live on
each of these flag radicals. Those necessary conditions are consistent
with the present slot bound and do not yet give a contradiction.

## Verification and remaining scope

[verify.py](verify.py) checks all missing-set transports, triangle bases,
polynomial values, complete normalized lift loops and every codeword of
all606 codes. It also matches the entire physical pencil table and every
one of255 hyperplane capacities. [audit.cpp](audit.cpp) is a small finite
enumerator and invokes no SAT solver. Exact data and deterministic counts
are in [data.json](data.json); verification hashes and timing are in
[verification.json](verification.json).

The actual input uses conciseness and the certified unconditional lower18
to get an injective nonzero-column family. Its minimum-six premise is
conditional. Pencil rank lower bounds and the plane65 point floor are
inherited premises, not reproved by this geometry count. All code claims
are self-contained, and the statement remains pending Lean and independent
review before any solver admission.
