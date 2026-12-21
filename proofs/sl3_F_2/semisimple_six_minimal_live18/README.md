# Five local semisimple-six rank cases and small minimal-live covers

Fix a semisimple rank-four input x in an actual ordinary eighteen-term
decomposition, put W=ker(M_x), and suppose a selected family A has weight six.
Let p and q be the ranks of the B and C restrictions to W on those six active
slots. The complete necessary local rank list is

`(p,q)=(0,1),(1,0),(0,2),(2,0),(1,1)`.

The corresponding full active ranks are
`(4,5),(5,4),(4,6),(6,4),(5,5)`.
This uses the inherited semisimple restriction floor12 and the independently
reviewed radical-live pair theorem. It assumes no global minimum six and
permits zero and repeated original factors. The support and image arguments
below are valid over arbitrary fields under the stated symmetric-tensor
hypotheses. The later code-coordinate cover is strictly a binary result.
No tensor-rank-nineteen claim or solver query is included.

## Rank zero is equivalent to a minimal twelve-live restriction

Write I for the six selected active slots. If B_I|W has rank zero, all I slots
vanish in the B restriction. Its global live count is at most18-6=12 and at
least12 by the restriction rank floor, so it equals12.

Conversely, if B is exactly12-live, its displayed restricted decomposition
is minimal. Pair-product independence and T(x,W,V)=0 force A_t(x)=0 on each
B-live slot. Thus every slot in I has B_t|W=0. This proves the equivalence;
the same proof applies to C.

The radical-live pair theorem forbids B and C both being12-live because
18<12+2*4. Consequently p and q are not both zero. The matrix radical-defect
inequality gives p+q<=6-4=2. These conditions give precisely the five listed
nonnegative rank pairs. No positivity premise from the flag theorem is
transferred incorrectly to the semisimple case.

For either full active column span, the contraction image is Ann(W), of
dimension four, and lies in that span. The restriction map on that span has
kernel exactly Ann(W). Thus its full dimension is4 plus its restricted
dimension, proving the full-rank list directly.

## A twelve-live branch confines the other point support

Suppose B is exactly12-live. Its live set is exactly the twelve slots outside
I. Minimal pair-product independence, now using T(V,W,x)=0, forces C_t(x)=0
on all those slots. Therefore the C-active point support J is contained in I.
Its matrix contraction rank requires |J|>=4. Weight four would be tight,
making every active A factor annihilate W, but each such slot lies in I and
has A_t(x)!=0 with x in W. This is impossible. Hence

`weight_C(x) in {5,6}, support_C(x) subset I`.

Symmetry gives the corresponding assertion when C is12-live. The pair theorem
also makes A and the remaining opposite family at least13-live on W.

## Binary odd-code radical images

Now additionally suppose the selected family is one of the two completely
classified triangle-free binary codes, under the established no-flag/minimum-6
branch. Use its canonical columns q_t and the four complete semisimple anchors
at physical64 and canonical s=1/6 for code19 or s=1/4 for code20. An unknown
invertible map M identifies physical selected inputs with canonical inputs.
Write U=M(W); it has dimension four and contains s.

In the B12 branch the C point support is contained in I. By symmetry its
contraction image is Ann(W), so after code transport

`Ann(U) subset span{q_t:t in I}`.

Equivalently U contains K=Ann(span{q_t:t in I}). In three anchors the six
active columns have rank six, so K has dimension two. Every four-space
containing K and s is obtained by adjoining one vector to span(K,s), yielding
exactly31 distinct candidates. In code20/s=1 the active rank is five, K has
dimension three, and U is uniquely span(K,s).

The exact finite code counts show selected radical live18 in every candidate
for code19/s=1 and both code20 anchors. For code19/s=6 its range is16 to18.
Thus the B12 escape imposes the necessary selected live floor16, stronger
than the generic pair floor13. These are full-decomposition live facts under
the binary code premise, not an intrinsic restricted tensor rank bound.

## Weight five fixes the radical from an omitted slot

If the confined C support has size five, it is J=I minus one slot. Its five
selected A columns must be independent: their span contains Ann(W), and
has a nonzero restriction because each evaluates nonzero at x. Hence its
dimension is at least five and therefore exactly five.

More generally over an arbitrary field, normalize each a_j by a_j(x).
Their restricted forms on W have rank one and all evaluate one at x, so
they are equal. The four independent differences from one reference column
therefore span Ann(W). In binary canonical coordinates this is

`Ann(U)=span{q_j+q_j0:j in J minus {j0}}`.

Each omitted slot consequently fixes U. All six omissions are valid and
give six distinct candidate spaces in the rank-six anchors. For code20/s=1,
the unique active four-relation has support positions0,1,3,4 (global slots).
Only omissions in that relation leave five independent columns. Those four
support possibilities all give the SAME radical candidate; omitting either
other slot is impossible. The finite data retains these support masks rather
than treating them as a single support case.

The selected live counts in the C5 cover are18 throughout, except for
code19/s=6 where four candidates are17-live and two18-live. No contradiction
is asserted for these cases. C weight six retains the31/1-space cover.

## Verification and scope

[verify.py](verify.py) reads the frozen two-code and four-anchor tables, checks
all active ranks and relations, enumerates the complete31/1-space candidates,
and computes every live count. It independently checks each C5 support's
five-column rank, difference span and resulting radical. [data.json](data.json)
records the finite candidates and dependencies. No earlier proof data is
modified, no solver is called, and no code statement is extended to F2-bar.

This is a necessary local cover awaiting independent and formal composition.
The unrestricted flag/semisimple weight-four and weight-five branches still
require their previously recorded frame covers, and the selected minimum-six
branch still requires global tensor coupling. The certified interval remains
eighteen to nineteen.
