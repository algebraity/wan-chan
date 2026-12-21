This is a rendering correction to [proof.md](proof.md). Only missing opening inline-math delimiters were restored; all mathematical text and witness data are unchanged. The preserved source has SHA-256 `a6911408c2b86682a34105a57467f738686529874402ae19b7020e7c16a2adae`.

# Support bounds for every nonzero T₇(2) contraction

Let \(A=\mathbb F_2[x]/(x^7)\) in basis \(1,x,\ldots,x^6\). Its actual
coefficient tensor is

\[
T(i,j,k)=[i+j=k]\qquad(0\le i,j,k\le6),
\]

where the equality is integer equality and every degree at least seven is
discarded. Consider an exact ordinary length-\(r\) formula

\[
ab=\sum_s\alpha_s(a)\beta_s(b)c_s
\]

with independent arbitrary input functionals and actual output vectors.
Zero or repeated factors are allowed, and \(r\) is any natural number.

For every nonzero input \(a\) whose least nonzero coefficient index is \(d\),

\[
\#\{s:\alpha_s(a)=1\}\ge7-d,\qquad
\#\{s:\beta_s(a)=1\}\ge7-d.
\]

For every nonzero output functional \(q\), written as
\(q(c)=\sum_{k=0}^{6}q_kc_k\), whose highest nonzero coefficient index is \(e\),

\[
\#\{s:q(c_s)=1\}\ge e+1.
\]

These are necessary conditions on every labeled exact formula. They require
no normalization, minimality, external rank bound, or symmetric decomposition.

## Rank bounded by the number of active terms

After fixing a first input \(a\), multiplication by \(a\) has the matrix

\[
M_a(k,j)=
\begin{cases}
a_{k-j},&k\ge j,\\
0,&k<j.
\end{cases}
\]

Expanding the ordinary coefficient identities gives

\[
M_a=\sum_s\alpha_s(a)c_s\beta_s^{\mathsf T}.
\]

Let \(S_a=\{s:\alpha_s(a)=1\}\). The contraction factors through the vector
space with basis indexed by \(S_a\): first apply the corresponding second
functionals, then take their linear combination of outputs. Therefore
\(\operatorname{rank}M_a\le|S_a|\). Equivalently, the sum consists of
\(|S_a|\) matrices of rank at most one. Repeated or zero second/output factors
do not invalidate this bound.

Similarly the output-functional contraction has entries

\[
H_q(i,j)=
\begin{cases}
q_{i+j},&i+j\le6,\\
0,&i+j>6,
\end{cases}
\qquad
H_q=\sum_s q(c_s)\alpha_s\beta_s^{\mathsf T}.
\]

Consequently \(\operatorname{rank}H_q\le\#\{s:q(c_s)=1\}\).

## The input contraction has rank exactly \(7-d\)

Put \(n=7-d\), and restrict \(M_a\) to output rows \(d,d+1,\ldots,6\) and
right-input columns \(0,1,\ldots,n-1\). The resulting \(n\times n\) matrix is

\[
B(i,j)=
\begin{cases}
a_{d+i-j},&i\ge j,\\
0,&i<j.
\end{cases}
\]

For \(i<j\), an entry of the original matrix is either already zero because
its row is below its column, or refers to a coefficient below \(d\), which
vanishes. The diagonal is \(a_d=1\). Thus \(B\) is lower triangular with all
diagonal entries one and is invertible. Its inverse can also be constructed
as a triangular multiplication matrix: put

\[
u=\sum_{t=0}^{n-1}a_{d+t}x^t=1+v
\]

in \(\mathbb F_2[x]/(x^n)\). Since \(v^n=0\), the element
\(1+v+\cdots+v^{n-1}\) is the inverse of \(u\). Multiplication by that inverse
gives both inverse identities for \(B\).

The invertible minor proves \(n\le\operatorname{rank}M_a\). Every output of
\(M_a\) has its coefficients below \(d\) zero, because \(a\) is divisible by
\(x^d\). Its image therefore lies in the \(n\)-dimensional space
\(\operatorname{span}(x^d,\ldots,x^6)\), proving the opposite inequality.
Combining this rank computation with the active-term bound proves the first
support inequality.

The genuine product is commutative. Swapping the complete independent first
and second families gives another exact formula, so the same argument proves
the second support inequality. The original families are not equated.

## The output contraction has rank exactly \(e+1\)

Take the square submatrix of \(H_q\) on rows and columns \(0,\ldots,e\).
Reverse the order of its columns. Its entry at \((i,j)\) is
\(q_{i+e-j}\) if that index is at most \(e\), and zero otherwise.
It vanishes when \(i>j\), and its diagonal is \(q_e=1\). This reversed matrix
is triangular with diagonal one, so the original submatrix is invertible.
All rows of \(H_q\) beyond \(e\) are zero, giving

\[
\operatorname{rank}H_q=e+1.
\]

The output support bound follows. Here \(q\) is an actual output functional,
using the usual coordinate dot pairing; it is not an implicitly reversed
algebra input. The stored outputs \(c_s\) remain actual coefficient vectors.

## Monomial and binary-mask specializations

The monomial input bounds for \(1,x,\ldots,x^6\) are
\([7,6,5,4,3,2,1]\) in each input family. The coordinate output-functional
bounds are \([1,2,3,4,5,6,7]\). Every one of these applies to all seventeen
positions of a candidate length-seventeen formula.

More generally binary mask \(a\in\{1,\ldots,127\}\) denotes the actual input
whose coordinates are its seven bits. Its threshold is seven minus its
least set-bit index. The same mask used as an output functional has threshold
one plus its greatest set-bit index. There are \(2^{L-1}\) masks of threshold
\(L\) in each input family and likewise in the output-functional family.

## Same-assignment Boolean extension

For any fixed primary assignment representing an exact ordinary formula,
introduce an evaluation flag for each required slot, mask and term. Its value
is the parity of exactly the selected coordinate bits. Standard Boolean XOR
gates can be assigned from these parities without changing a primary bit.
The two input flags evaluate independent input forms; output flags evaluate
the actual stored output coordinates.

A lower bound \(L\) among \(N\) flags is equivalent to asserting a positive
disjunction for every subset of size \(N-L+1\). If at least \(L\) flags are
true, at most \(N-L\) are false, so each such subset contains a true flag.
Conversely, at least \(N-L+1\) false flags would supply a violated subset.
Hence the proved cardinal bounds give all the corresponding clauses for the
same exact formula. Singleton masks can reuse their primary bits.

The field bounds here are independent of any particular XOR allocation or
cardinality implementation. Those interfaces require separate formal and
literal bindings before use. If a preceding existence normalization changes
the primaries, apply these necessary bounds to its final exact formula and
rebuild evaluation states from that formula; old auxiliary states need not
be retained.
