# The original tight frame at a low source-weight-four point in H10/J3

This is a proof-only necessary form, written before any clean code. It
does not exclude this branch. It keeps the original precise binary
mu-one I5/H10/G3 factors at a semisimple x, full first H span S of rank
six, and E=Ann(S)=span{x,y}, where the actual y contraction has rank four,
z=x+y has rank six, and span tau(y,W_x,-) has dimension three. The low
point y may be SEM or FLAG. Assume A(y)=4. No semisimple near-five
extraction is applied at y, and no H10 or global negative is claimed.

All family names below are the same full original A,B,C families. Put
W_t=radical(t), N_t=Ann(W_t), and n=tau(x,y,-).

## The three source supports and the tight low slice

H kills E. The actual y by W_x full-third image has rank three and is
supplied only by G3, so all A_G(y)=A_G(z)=1 and the same full C_G are a
basis of its three-dimensional image Q. The source supports are

`A(x): I_y union I_z`, with I_y one slot and I_z four slots;

`A(y): I_y union G`, four slots;

`A(z): I_z union G`, seven slots.

The actual J3 property gives y,z outside W_x. Otherwise the independent
x,y would both lie in the kernel of tau(y,-,-) restricted to W_x,
reducing its image to dimension at most two. In particular x is outside
both W_y and W_z.

The source-y slice is tight. Its four full B columns and four full C
columns are bases of N_y. Thus all B and C columns in I_y union G kill
y. In particular C_G(x)=C_G(y)=C_G(z)=0.

The full C_G form a basis of Q, a three-space inside N_y annihilating x.
Since N_y has dimension four and x is outside W_y, this is exactly
`Q=N_y intersect Ann(x)`.

## The unique old circuit must contain the single I_y slot

Let i_0 be the original I_y slot. The old circuit P is the unique
nonzero relation among the five full B_I columns, and C_i(x)=P_i.
If P_(i_0)=0, all four full C columns in I_y union G would annihilate
x. They span N_y, so x would belong to W_y, a contradiction. Hence

`P_(i_0)=1`, `c=C_(i_0) in N_y`, `c(x)=1`, `c(y)=0`, `c(z)=1`.

Because the unique old circuit uses i_0, the four original B_Iz are
independent and form a full basis of N_x.

The old C=x matrix identity at first input y gives

`n=tau(x,y,-)=B_(i_0)`.

This n is nonzero because x,y do not commute. The full physical
intersection N_x intersect N_y is a line: W_x and W_y have dimensions
four, while their common centralizer has dimension one by J3. Thus

`N_x intersect N_y=span(n)`.

The tight low B basis consequently gives

`N_y=span(n) direct-sum span(B_G)`,

`span(B_G) intersect N_x={0}`.

No full G middle or third family can be independently resampled.

## The regular source-seven slice has full middle rank seven

The active middle columns at z are the four B_Iz spanning N_x and the
three B_G, whose span meets N_x trivially. Their full rank is seven.
The actual source-z matrix has rank six. Sylvester for these same seven
terms gives full C rank at most six; their C image contains N_z of
dimension six, so

`span(C_Iz,C_G)=N_z`.

Every original C_Iz therefore kills z. Since C_i(x)=P_i, it follows that

`C_i(y)=P_i for every i in I_z`.

The radicals W_y and W_z intersect in the same line W_y intersect W_x,
because z=x+y. Their sum has dimension five. Thus N_y intersect N_z has
dimension three. Since Q lies in both, we also have

`Q=N_y intersect N_z`.

In particular the high source-seven slice is not a freely chosen
near-seven local decomposition: its full B rank seven forces all seven
full C columns into the exact actual N_z.

## The outside third factors are unique full readouts

Use the single original I_y slot as the active P reference, which is
legitimate because P_(i_0)=1. Write the four original B_Iz as b_1,...,b_4.
There are unique full covectors U_1,...,U_4 such that

`M_x=sum_j b_j tensor U_j`.

The b_j are a basis of N_x and M_x has rank four and both images N_x,
so the U_j are also a basis of N_x. They are determined by the actual
M_x and that original b basis; they are not independent frame variables.

The old circuit is `n=sum_j P_j b_j`. The original five-term source-x
matrix identity is

`M_x=n tensor c + sum_j b_j tensor C_j`.

Comparing unique coefficients in the original b basis yields

`C_j=U_j+P_j c` for all original j in I_z.

This is a full eight-coordinate identity. Evaluation at y gives
`U_j(y)=P_j`, since M_x(y,-)=n. Each U_j kills x and c kills y, so the
same formula gives C_j(y)=P_j and C_j(z)=0, consistently with the tight
regular-slice argument. It retains all original outside-frame coupling.

The four C_Iz are independent: a relation would express a multiple of
c, whose x value is one, as a covector in N_x, which kills x; the
remaining relation among the U basis must then be zero. Consequently
their intersection with Q is a line. The actual source-x identity at
middle y identifies that line as span(n):

`n=sum_(j in I_z) B_j(y) C_j`,

and the evaluation row `(B_j(y))` is nonzero because y is outside W_x.
It is orthogonal to the nonzero circuit part `(P_j)`.

## A small exact low-slice parameterization, without a negative claim

For a fixed physical y, there are eight choices for the full original
c=C_(i_0) inside N_y with c(x)=1. Choose any ordered basis of Q for the
three full C_G. The resulting four C columns are a basis of N_y, and
the actual full M_y uniquely determines the four opposite B columns.
The B column at i_0 is automatically n: the coefficient of c in a
covector of N_y is its evaluation at x, since Q annihilates x. The
other three recovered full B columns are the original G middle basis.

There are168 ordered bases of Q. Up to simultaneous permutation of the
three original G slots, this gives `8 times168/6=224` complete full
low-slice B/C patterns. This quotient is only by a whole original-slot
permutation, not separate B and C permutations or an arbitrary physical
basis change. No enumeration has been run here.

The original G first factors still have arbitrary S lifts of the one
first covector with values (x,y)=(0,1). The original i_0 first factor
has values (1,1), while the four I_z first factors have values (1,0).
Their full I-frame defect identities and the same H coupling remain
necessary and are not replaced by independent affine samples.

## Point-count consequence and explicit limits

Let h_y be the number of original H third factors taking value one at y.
The original C point counts are exactly

`C(y)=weight(P_Iz)+h_y`,

`C(z)=1+10-h_y`.

The actual rank-six floor at z gives h_y<=5, hence C(y)<=9. This is an
upper bound in this necessary form, not a new lower bound for another
family. It does not justify a near-five extraction unless the actual
source family under consideration has point weight five, and a FLAG
point cannot be treated as a SEM point by analogy.

Although I and G vanish on full first by W_x by W_y, the restricted
C_H rowspace has not been shown to be ker(A_H). The four old I_z slots
can contribute to the relevant zero slice. Thus the source-weight-five
common-kernel isomorphism argument does not apply here. The remaining
H10/G3 cases and the global interval18--19 are unchanged by this note.
