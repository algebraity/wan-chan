# Separate mathematical review of the Cartan source-five obstruction

**PASS at the stated mathematical scope.** This review binds the complete
proposed proof in `README.md`, SHA256
`be09c9e964880d92ec27b65a023fe96c8d2f3a200a5dacfbec28463bd009a3f8`.
The reviewer read the entire specification and independently checked the
original-factor restrictions, every rank and count implication, and the
new physical block argument. This is a mathematical review before clean
finite curation. No subject verifier, exploratory negative program,
compiler, solver or decomposition search was executed for this review.

The parent developed the proposed obstruction and its new rank-one chart
lemma. The reviewer did not author that proof or its exploratory program.
Earlier separate reviews of the two-active-G argument and the tight-four
reciprocal necessary form are distinct results; neither is a negative
premise here. This report does not claim an independent finite audit.

## Exact original-factor frame and completed inputs

The hypotheses preserve the same ordinary at-most-eighteen-term expression,
original I5/H10/G3 sets, source A, selected B and other C. The source is a
SEM point x, the full B_I map has image N_x and sole nonzero kernel P,
and every outside restriction satisfies C_i|W_x=P_i c|W_x with c(x)=1.
The full A_H rank is six and B_H|W_x rank is four. Their actual common
first kernel E is the commuting Cartan plane containing x,y,z=x+y.
All three original G first factors evaluate to one at y and z. The
source-y support is precisely I_y of size two together with G; the
source-z support is precisely I_z of size three together with G.

The actual Cartan root-space decompositions in the specification are
correct. In particular Q=N_y intersect N_z is the actual full output
image of y times W_x times V, and Q intersect N_x is zero. The I terms
vanish through their original B restrictions and the H terms through
A_H(y)=0, so Q is contained in the full span U of these same three C_G
columns. Thus dim U is two or three, without assuming their independence.

The full C_I span has dimension five: it contains the actual M_x image
N_x, lies in N_x+<c>, and has a nonzero x-evaluation word P. This also
proves that every original C_I subfamily used below is independent.

The following completed analytic interfaces were reread at their exact
scopes:

* `semisimple_minimal12_exclusion18/README.md` supplies at least thirteen
  live terms in every mode on each SEM radical for an actual full
  ordinary expression of length at most eighteen. It is not an
  intrinsic one-mode restriction lower bound thirteen.
* `semisimple_near5_thirteen_mu1_H9_complete_obstruction18/README.md`
  supplies an inside other-active count of at least ten in a precise
  source-five/selected-thirteen-live mu-one orientation. It does not
  assert a selected-own point floor.
* The completed zero-mu small-support, point-eight and point-nine chain
  supplies a total other point count of at least ten. The historical
  point-nine proof includes the actual large-support reduction; a
  first-active line assumption is not substituted for that interface.

Each new orientation below has its actual selected zero set proved before
these interfaces are used. In a mu-zero orientation the outside other
point word is zero, which is exactly why a total point lower bound can
then be applied as an inside count. In a mu-one orientation the separate
inside bound is used. All roles are whole original families. Actual Lean
assembly and production status of these analytic inputs remain separate.

## The rank-four case and the physical chart lemma

At source y, C_out is the full span of the five actual columns indexed by
I_y union G. Its dimension is four or five by actual matrix rank four
and its cardinality. If its dimension is four, it is exactly N_y. These
five original C columns therefore vanish on W_y. The full-decomposition
SEM-live lower bound and length eighteen prove that they are exactly the
selected-zero set there. The new selected family is old C, and the new
other family is old B.

Every original B_Iz kills y because it lies in N_x and y lies in W_x.
Consequently the new inside other-active set contains only H slots.
The mu-one inside bound, or the mu-zero total bound with zero outside
word, forces all ten old H slots active at y. In particular every
b_h=B_h|W_x obeys b_h(y)=1.

The possibilities for U are exactly Q or Q plus one line in K_y, since
U is contained in N_y=Q direct-sum K_y and contains Q. With R=Ann U,
only H supplies V times W_x times R. At third x, the same original H
columns give A_H b_H^transpose=0: I vanishes on middle W_x, G has zero
third evaluation at x, and every C_H(x)=1. The original ranks and ten
slots give

`D=ker(b_H)=row(A_H)`, with dimension six.

For the map Psi(q)=sum q_h b_h tensor(C_h|R), the actual first-image
space is precisely Psi(D). This equality uses the surjection from full
first inputs onto row(A_H), not an independently selected code. The
physical first-image dimension six therefore makes Psi injective on D.

The new physical lemma is valid. Simultaneous actual GL3 conjugation
puts x=diag(1,1,0), y=diag(0,1,1), with Q=U_12, K_y=U_13 and
K_z=U_23. Under the trace pairing, R contains the full diagonal space
and K_z. The restricted K_y and K_z covectors have disjoint supports,
and restriction is injective on K_z. For T_a=tau(a,-,-)|W_x times R,
the middle x/y rows are (a_13+a_23)|R and a_13|R.

If T_a=b tensor f is nonzero and b(y)=1, then f=a_13|R is nonzero.
The x row forces a_23=0 and b(x)=1. For any nonzero a_13, some
w in U_12 has a nonzero K_z component in [a_13,w]. No other surviving
first component contributes a K_z component to this row. That output is
retained on R, whereas f vanishes on K_z, contradicting rank one. This
argument also covers a nonzero removed K_y direction; nonzero f is
derived from the rank-one hypothesis, not assumed for every a_13.

For the first kernel, the zero y row and then the zero x row force
a_23=0. The Q-middle rows evaluated on K_z force a_13=0 even if its
restriction initially vanished. The same rows on the retained diagonal
space force a_12=0. Diagonal first inputs conversely give zero because
their Q output annihilates R. Thus the first kernel is exactly E and
the image dimension is six in every allowed U case.

If two original b_h coincide, their difference word lies nontrivially in
D. Its Psi image is either zero, contradicting injectivity, or a
rank-one matrix whose middle factor takes value one at y, contradicting
the physical lemma. All ten b_h must therefore be distinct. There are
exactly eight binary forms on the four-space W_x with b(y)=1. This
excludes the rank-four case. No assumption on distinct C_G, nonzero
individual C_G, or full-C rank three was introduced into this route.

## The exhaustive rank-five alternatives

If C_out has rank five, its five-column map is injective. The actual
source-y matrix consequently forces the opposite full B span to have
rank four and equal N_y. The same five original slots are therefore
exactly the selected B-zero set on W_y by SEM-live thirteen. There is
one nonzero kernel P' on this five-slot B map. The three C_G columns
must be independent: otherwise their span together with two C_Iy could
not have dimension five.

Commutation of x and y makes the x word (P_Iy,0_G) a B-kernel word.
The y word is the actual new near-five point word mu' P'. These facts
give all alternatives in the specification:

* If P_Iy is nonzero, it is P'. Its relation on old B_Iy extends to
  the old I map, whose unique relation is P. Hence P_Iz=0, p<=2,
  C_G(y)=0 and mu'=c(y). The new inside other-active set is exactly
  the H slots active at y. Either completed orientation bound forces
  all ten H active there. At z=x+y all H, all G and all I_z C columns
  then evaluate to zero. Only at most p<=2 old I_y slots remain, in
  contradiction with actual matrix rank four at z.
* If P_Iy=0 and mu'=0, P is supported on I_z so p<=3. All G C
  columns vanish at y and z. The original I point words and the ten
  equations C_H(x)=1 give the exact integer sum C(y)+C(z)=p+10<=13.
  The new zero-mu lower bound gives C(y)>=10 and actual point rank
  gives C(z)>=4, a contradiction. The integer sum correctly uses
  complementary binary evaluations on H rather than adding them in F2.
* If P_Iy=0 and mu'=1, P' is supported only on G. The G B map has
  rank exactly two: the relation gives the upper bound, while the
  actual Q cross image gives the lower bound. The independent C_G
  span contains Q and has nonzero evaluation at y. Its y-kernel is
  therefore exactly Q. Every N_x covector kills y, so its intersection
  with N_x is zero. The independent three C_Iz columns span a
  subspace of N_x+<c>, with c(x)=1, while all C_G kill x. Their two
  spans thus meet trivially. The six source-z-active original C
  columns indexed by I_z union G have full rank six. The actual
  rank-four source-z matrix forces their B span to be exactly N_z.
  These six original B columns all vanish on W_z, leaving at most
  twelve live terms, contrary to SEM-live thirteen.

The rank-four/rank-five split and the last three alternatives are
exhaustive. Every equality is about the same original columns. Arbitrary
first and other full lifts, zero or repeated relaxed columns, and both
y/z label choices survive until an actual rank, support or injectivity
argument excludes them.

## Required future gates and limits

The mathematical argument needs no repair. Clean finite curation must
still bind the exact completed SEM13, mu-one whole-H9 and zero-mu
lower-ten interfaces, including their completed separate/root gates and
restored receipt bytes. The new actual chart calibration must cover all
six ordered canonical Cartan pairs times all four allowed U choices,
with the physical first kernel, image rank six and empty middle-y-one
rank-one chart checked separately. Both source-y label choices and
every original count/kernel implication above must be retained. All28
actual full input/inverse/covector transports must preserve those same
original factors. No arbitrary GL4 change is a tensor symmetry.

Primary, unchanged ordinary, genuinely separate finite and final root
gates are pending for this new packet. The present PASS excludes no
additional case by itself. After those gates, the proposed conclusion
would concern only the specified three-active-G Cartan J2 source-five/
source-six alternative with original H ranks six/four. The tight-four/
seven alternative, two-active-G case, mixed J2 planes, whole H10,
actual Lean assembly, production admission, extension-field rank and
the certified global interval 18--19 remain separate.
