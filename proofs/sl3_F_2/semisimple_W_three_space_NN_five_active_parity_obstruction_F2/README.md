# Five source-active terms cannot supply the three-space by off-block restriction

This complete mathematical specification precedes clean code. It is a binary
parity obstruction for an actual restricted tensor. It does not assert that
every unrestricted three-space restriction has ordinary rank at least ten,
or that this restriction has no arbitrary five-term decomposition. The five
displayed first factors are all required to be active at the same specified
semisimple point. No global tensor-rank conclusion is claimed.

Work over F2 with V=sl3(F2), x=diag(1,1,0), and
tau(a,b,c)=tr([a,b]c). Write W=radical(x) and let N be the four-dimensional
off-block INPUT subspace. In the standard binary coordinates used by the
campaign, x=64, W has basis(1,4,64,128), and N has basis(2,8,16,32).
The standard coordinate pairing identifies these same sets with the named
covector subspaces Ann(N)=W and Ann(W)=N. Input and covector roles remain
explicit below; no trace-pairing identification is used in a rank count.

Let E be ANY three-dimensional input subspace of W containing x. There is
no five-term expression

`tau restricted to E×N×N = sum_(i=1)^5 a_i tensor b_i tensor c_i`

with every a_i(x)=1. The b_i,c_i are arbitrary full covectors restricted to
N. Zero or repeated factors and zero restricted products are allowed.

## Actual off-block matrix ranks are even and their seven-point sum is large

Identify W with Mat2(F2) by z(A)=diag(A,tr(A)); x corresponds to I2. Every
off-block input is n(v,w)=(0,v;w,0), with v a two-column and w a two-row.
Direct block multiplication gives

`[z(A),n(v,w)] = n(adj(A)v, w adj(A))`,

because adj(A)=tr(A)I+A in characteristic two. Therefore

`tau(z(A),n(v,w),n(v',w')) = w' adj(A)v + w adj(A)v'`.

Its matrix on N×N has off-diagonal blocks adj(A) and its transpose, so its
rank rho(A) is exactly twice the rank of adj(A), equivalently twice the
rank of A. Adjugation on Mat2 is a linear involution and preserves rank.
Every nonzero A has rho(A) in{2,4}, and rho(I)=4.

The three-space E corresponds to a three-space U in Mat2 containing I.
The trace-zero part of U has dimension at least two and contains I, since
tr(I)=0. Choose D there outside span(I). The determinant identity

`det(D+I)=det(D)+tr(D)+1=det(D)+1`

shows that exactly one of D,D+I is invertible. Both lie in U and neither
is zero or I. Thus U has at least two distinct nonzero invertible points.
Among its seven nonzero points, at least two have rho=4 and the other five
have rho>=2. Consequently

`sum_(v in E minus{0}) rho(v) >= 18`,

and every individual rho(v) is even. This derivation applies to every E;
it does not depend on a chosen list of seven examples.

## Odd source activity gives a contradiction

Suppose the displayed five-term expression exists. Define the INTEGER
activity weight w(v)=#{i:a_i(v)=1}. Each contracted N×N matrix is a sum
of at most w(v) rank-one matrices, so w(v)>=rho(v) for every v.

The binary linear form L=sum_i a_i on E has L(x)=5 mod2=1. It is therefore
nonzero and is one at exactly four of E's seven nonzero points. Since all
rho(v) are even and w(v) mod2=L(v),

`w(v) >= rho(v)+L(v)`

as an integer inequality. Summing gives sum_v w(v)>=18+4=22.

On the other hand each a_i is nonzero because a_i(x)=1. Every nonzero
linear form on a three-dimensional binary space is one at exactly four
nonzero points. Double counting therefore gives

`sum_(v in E minus{0}) w(v) = 5 times4 =20`,

a contradiction. No minimality, independence or nonzero b/c hypothesis
was used. The argument is a five-term source-activity obstruction, not an
unrestricted tensor-rank-ten theorem for tau(E,V,V).

## Same-original-factor application

Keep an original rank-eighteen precise near-five mu-one decomposition with
source A, selected B and other C at x. Its source-active I has five terms
and every A_i(x)=1. Suppose its SAME original H first span S has dimension
five and contains the full covector N. Then E=Ann(S) is a three-dimensional
INPUT subspace of W containing x. If every SAME original C_G annihilates
the input N, the H terms vanish on E in their first factor and the G terms
vanish on N in their third factor. Hence on E×N×N only I remains. This is
exactly the prohibited five-term expression, with no replacements or new
factor families. Every original outside kernel support P is retained.

In the remaining seven H9/AH5 first-space contexts found by exploration,
the actual full Q has dimension three and lies in the covector W=Ann(N).
The five-space S contains N. The same original G4 products have rank four,
DERIVED from the unconditional provided-space prefix. Their independent
full readout gives span(C_G)=Q, so all original C_G kill N. These premises
would justify the application above only after that new complete H9 leaf's
own clean finite and review gates. No exploratory negative, H9 exclusion,
whole mu-one or stronger global bound is an input or a result of this note.

## Required clean calibration and scope

The clean verifier must reconstruct the actual tensor using pinned literal
matrix arithmetic, check the block rank identity on all sixteen W points,
and enumerate all seven E3 subspaces of W through x independently of the
H9 exploration. It must reconstruct every actual N×N matrix, every even
rank, a literal positive rank minor, and the at-least-two-invertible-point
control. It must check the seven-point rank sum and integer parity argument.

For a direct complete activity check it may enumerate all four first linear
forms on E with value one at x in each of five ORIGINAL labeled slots.
All 4^5=1,024 choices per E, including repetitions, must exhibit an actual
point with w(v)<rho(v), certified by a positive literal matrix minor. The
pure proof above supplies necessity for arbitrary b_i,c_i; this activity
check has no decomposition search or hidden factor assumptions.

All twenty-eight actual semisimple centers, full input/inverse/covector maps
and whole original-family symmetry must be checked. The clean output must
survive JSON roundtrip and unchanged ordinary replay. Separate finite
review, final root, actual Lean and production admission are later gates.
This is over F2; the finite point-count/parity argument does not assert an
algebraic-closure or extension-field rank theorem. The ordinary global
binary interval remains18–19.
