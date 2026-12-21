# A rank-five opposite remainder at a selected SEM12 weight-five point

Let an ordinary actual `sl3(F2)` decomposition have at most eighteen terms.
Suppose a selected family B is exactly twelve-live on the radical W of a
semisimple rank-four input x and has selected point weight five at x.
Write J for the twelve live slots, K for its five point-active slots,
and R=J\K for the seven others. Choose a near-tight orientation in which
`A_K|W=0`. Then **the seven full C_R columns have rank exactly five**.
The conclusion is exchanged between A,C for the other orientation.

Moreover the global radical-pair theorem makes A exactly thirteen-live
on W. Every A_R|W and every outside A_I|W is nonzero. The projected
seven pairs `(B_R|U,A_R|U)`, for U=W/span(x), belong to a complete list of
672 multisets, up to whole-term permutation. Each has an exact full C_R
affine preimage with fourteen unrestricted bits. This is a necessary
normal form, not an exclusion of point five or a full eighteen-term
witness. No no-FLAG-five, minimum-six, original distinctness or full
nonzero-factor assumption is used.

## The upper bound five

Minimality of the twelve-live restriction gives A_J(x)=C_J(x)=0. The
chosen five active A factors annihilate W. Thus R alone supplies both
`tau(W_B,W_A,V_C)` and its W-cube, the nonzero three-dimensional
alternating tensor on U. All selected q=B_R|U are nonzero, and the
projected A_R rows span all three dimensions.

Formal alternation gives

`sum_R q_t(X) a_t(X) C_t=0`

as an identity in three formal variables, with squares retained. If the
seven full C columns had rank at least six, their relation space would
have dimension at most one. Every nonzero quadratic product q_t*a_t
would therefore be the same quadratic. A product of two nonzero linear
polynomials has at most two possible linear factors, by unique
factorization (the binary case is also exhaustively checked among all
49 products). This would put all nonzero a_t in a space of dimension at
most two, contradicting the concise alternating cube. Hence rank(C_R)<=5.
This is the same reviewed formal common-factor argument used for the
eight-term tight-point remainder, with seven slots here.

## A small actual projection forces the lower bound five

Use x64, W=[1,4,64,128], U=[1,4,128], Z=[2,8,16,32]. The mixed W,W,Z
slices vanish. Therefore the four Z-evaluation rows of C_R lie in the
kernel of the q tensor a map, and that kernel meets the three U-evaluation
rows only in zero, by conciseness of the actual alternating cube. Thus

`rank(full C_R)=3+rank(C_R evaluated on Z)`.

If the full rank were at most four, every projected C_t|Z would lie in a
single binary covector line. Choose a nonzero c spanning that line,
enlarging zero if necessary. On the three-dimensional input subspace
H=ann(c) inside Z, every C_R vanishes. The five K terms would then express
`tau(W_B,Z_A,H_C)` with at most five ordinary products.

For **every one of the fifteen nonzero c**, that actual 4x4x3 tensor has
ordinary rank at least six. Here is a complete small certificate. Its
four slice matrices span a four-dimensional space S in Mat(4,3). Any
rank-one-spanned space E of dimension at most five containing S is either
S itself or S plus one rank-one matrix. There are exactly 105 nonzero
rank-one 4x3 matrices. All 105 extensions are checked, including those
already inside S. For each, a 12-bit functional vanishes on every
rank-one point in E but is nonzero on an actual S slice. Thus no such E
is rank-one spanned. These **1575 static separating rows** prove the
rank-six lower bound and contradict the five K products.

This lower bound is a projection invariant of the actual tensor. No
normalization of an unknown factor frame or discarded full lift occurs.
All28 SEM inputs transport through the already checked actual maps.

## P5 pairs and their complete affine preimages

With full C_R rank five, its relation space has dimension two. Formal
quadratic coefficient rows of q*a lie in it. The pair span E contains the
three-dimensional alternating matrix space S and its formal-symmetric
image has dimension at most two, so dim(E)<=5. The ordinary rank-five
lower bound for the three-dimensional alternating tensor forces equality.
The reviewed P5 theorem therefore gives a nonzero m with the six nonzero
rank-one points

`q tensor (q+m), q!=0,m`.

The radical-pair theorem says both global opposite W-live counts are at
least thirteen. Since A_K vanishes on W, its seven R slots and at most
six outside slots must all be live. Consequently every a_t is nonzero,
so every projected pair is one of these six points. The seven pair
columns have rank five. They contain at least five distinct types.
There are six multisets with all six types once and one repeated, and
ninety with exactly five types: choose the missing type in six ways,
then distribute the two extra copies among five types in fifteen ways.
For each of seven m this gives 96 lists, **672 in total**. Repetitions
are explicitly retained.

For each list the q*a map has rank five and a two-dimensional kernel,
with unit free coordinates. The seven full C evaluation rows on Ann(x)
solve the actual one-mode-W target. Each has a particular solution plus
two arbitrary kernel coordinates, giving **fourteen free bits**, and the
verifier checks the target equations and complete kernel parametrization.
The three U target rows are independent modulo the kernel. Exact full
rank five means the four Z-row kernel coefficients have rank two; all
210 such 4x2 matrices are retained. The other six U-kernel bits are free.
No other factor or selected full-coordinate extension is fixed here.

The sharp 36 local SEM12 controls all have this opposite remainder rank
five and satisfy their 256 actual coefficients. Four additionally have
all seven A_R projections nonzero and occur in the 672 global-necessary
lists; the other controls fail that extra global thirteen-live condition,
which is not a premise of their valid local algorithms. No local rank
twelve witness is rejected as a local algorithm.

## Status

The source checks every actual projection, every literal separator, all
49 formal products, all672 pair lists and affine kernels, and all36
positive local witnesses. No solver is used. Independent review and Lean
formalization are pending; no global interval or production formula is
changed by this normal form.
