# Rank-tight inverse pairing forces seven-term output support

Let \(R:\mathbb F_2^6\times\mathbb F_2^6\to\mathbb F_2^7\) be the
actual residual multiplication tensor
\[
R(a,b)_k=\sum_{\substack{0\le i,j<6\\i+j=k}}a_i b_j
\quad(0\le k<7).
\]
Equality of degrees is natural-number equality; degree six is retained,
and degrees at least seven are discarded. For any natural length \(r\),
suppose there is an exact ordinary formula
\[
R(a,b)=\sum_{s<r}(u_s^{\mathsf T}a)(v_s^{\mathsf T}b)c_s.       \tag{1}
\]
The two six-coordinate input covectors are independently chosen.
Seven-coordinate outputs, zero factors, zero outputs, repeated terms
and nonminimal formulas are allowed.

For each actual output covector \(q\in\{32,34,40,42\}\), let
\[
A_q=\{s:q(c_s)=1\},\qquad
P_q(u,v)=v^{\mathsf T}K_q^{-1}u,
\]
where \(K_q\) is the actual six by six output contraction matrix.
Then
\[
|A_q|\ge6,\qquad
\bigl(\exists s\in A_q,\ P_q(u_s,v_s)=0\bigr)
\Longrightarrow |A_q|\ge7.                           \tag{2}
\]
The trigger involves both input factors and the actual output on the
same term. It does not require equal input factors and supplies no
conclusion about the rank of full \(T_7(2)\).

## The four actual contraction matrices and inverses

With coordinates numbered zero through five,
\[
K_q(i,j)=
\begin{cases}
\operatorname{bit}_{i+j}(q),&i+j<7,\\
0,&i+j\ge7.
\end{cases}                                          \tag{3}
\]
Put \(J(i,j)=\mathbf1_{i+j=5}\) and \(N(i,j)=\mathbf1_{j=i+2}\).
Direct multiplication gives \(J^2=I,\ N^3=0\), and, for
\(q=32+8a+2b\), where \(a,b\in\{0,1\}\) are binary mask bits,
\[
K_q=(I+aN+bN^2)J,\qquad
K_q^{-1}=J\bigl(I+aN+(a+b)N^2\bigr).                  \tag{4}
\]
The coefficient arithmetic in (4) is in \(\mathbb F_2\).
Indeed \((I+aN+bN^2)(I+aN+(a+b)N^2)=I\):
the \(N\) coefficient is \(a+a=0\), the \(N^2\) coefficient is
\(b+(a+b)+a^2=a+a^2=0\), and higher powers vanish.
The same calculation in the other order proves both inverse identities.

The inverse row masks are explicit, with bit \(j\) of row mask \(i\)
equal to matrix entry \((i,j)\):

| Actual seven-bit query | Inverse row masks, rows 0 through 5 |
| --- | --- |
| 32 | \([32,16,8,4,2,1]\) |
| 34 | \([32,16,8,4,34,17]\) |
| 40 | \([32,16,40,20,42,21]\) |
| 42 | \([32,16,40,20,10,5]\) |

Thus all four actual matrices are invertible and have rank six.
The companion certificate and read-only verifier check both inverse
orders against (3); the rank-six source minors are additionally bound
to the immutable
[residual minor certificate](../normalized_residual_support/certificate.json).

## Rank-tight invertible constituent pairing

We use the named
[rank-tight invertible constituent pairing lemma](../odd_output_rank_10/proof.md).
Here is its complete argument in the present notation.

Suppose \(K\) is an invertible six by six matrix and
\[
K=\sum_{s\in A}u_s v_s^{\mathsf T},\qquad |A|=6.        \tag{5}
\]
Every column of \(K\) lies in the span of the six \(u_s\).
Its rank is six, so these vectors form a basis. Apply (5) to
\(K^{-1}u_t\). In that basis the resulting identity is
\[
u_t=\sum_{s\in A}u_s\bigl(v_s^{\mathsf T}K^{-1}u_t\bigr).
\]
Uniqueness of basis coordinates gives
\[
v_s^{\mathsf T}K^{-1}u_t=\mathbf1_{s=t},\qquad
v_s^{\mathsf T}K^{-1}u_s=1.                            \tag{6}
\]
No independence or nonzero hypothesis on the factors was imposed in
advance: the rank-tight equality in (5) forces it.

Contract (1) by \(q\). Terms outside \(A_q\) vanish, and the nonzero
field coefficients on \(A_q\) all equal one. Hence
\[
K_q=\sum_{s\in A_q}u_s v_s^{\mathsf T}.                \tag{7}
\]
The rank of a sum of \(|A_q|\) dyads is at most \(|A_q|\), so
invertibility gives \(|A_q|\ge6\). If equality held, (6) would make
\(P_q(u_s,v_s)=1\) for every active term.
Any active term with pairing zero therefore rules out equality and
forces \(|A_q|\ge7\), proving (2).

This also covers \(r=0\) and all smaller lengths: no such exact residual
formula can evade the first bound. A zero or repeated active factor,
if present, cannot occur in a rank-tight basis. The trigger tests exactly
one necessary obstruction, rather than a characterization of every
possible rank deficiency.

## Exact coefficient-word expressions for the inverse pairing

For the input **covector coefficient words** \(u,v\), define
\[
p_k(u,v)=\sum_{\substack{0\le i,j<6\\i+j=k}}u_i v_j
\quad\hbox{in }\mathbb F_2.                            \tag{8}
\]
These are coefficients of the full formal polynomial product of the
two six-coordinate covector words before truncation. They are features
of the rank-one input pair. In particular \(p_7,p_9\) are not retained
output degrees of \(T_7(2)\), and are not asserted to vanish.

Expanding \(v^{\mathsf T}Ju\), \(v^{\mathsf T}JNu\) and
\(v^{\mathsf T}JN^2u\) gives respectively
\[
p_5(u,v),\qquad p_7(u,v),\qquad p_9(u,v).
\]
For example, \((JNu)_i=u_{7-i}\) when \(2\le i\le5\) and is zero
otherwise, so its pairing with \(v\) is the sum over \(i+j=7\).
The \(JN^2\) expression similarly has \(4\le i\le5\), giving degree nine.
Consequently (4) yields the exact table

| Actual output query \(q\) | \(P_q(u,v)\) |
| --- | --- |
| 32 | \(p_5\) |
| 34 | \(p_5+p_9\) |
| 40 | \(p_5+p_7+p_9\) |
| 42 | \(p_5+p_7\) |

The constituent products needed are precisely

| Feature | Actual input-pair coordinates |
| --- | --- |
| \(p_5\) | \((0,5),(1,4),(2,3),(3,2),(4,1),(5,0)\) |
| \(p_7\) | \((2,5),(3,4),(4,3),(5,2)\) |
| \(p_9\) | \((4,5),(5,4)\) |

The read-only verifier checks the table for all \(64^2\) input-word
pairs in each of the four queries. In particular it includes zero words,
equal words, unequal words and all repeated-factor possibilities at the
individual pair level.

Equal input covectors are a special case: every odd coefficient
\(p_5,p_7,p_9\) of \(u(x)^2\) vanishes in characteristic two, since
off-diagonal pairs cancel and diagonal degrees are even.
Thus an equal-input active term triggers (2) for all four queries
where it is active, recovering the corresponding special cases of the
[alternating coupling](../alternating_output_coupling/proof.md).
The inverse-pairing condition also applies to unequal inputs.

## Fifteen-tail specialization and exact auxiliary extension

The bilateral normalized seventeen-slot formula has canonical triples
\((64,1,64)\) and \((1,64,64)\). They vanish on the six-coordinate
residual inputs, and their outputs evaluate to zero at all four queries.
The same fifteen remaining triples are therefore an exact formula (1).
For them define the exact Boolean predicates
\[
F_{q,s}=q(c_s),\qquad B_{q,s}=P_q(u_s,v_s),\qquad
G_q=\bigvee_{s<15}(F_{q,s}\land\neg B_{q,s}).
\]
Field values zero and one are interpreted as false and true.
Statement (2) gives at least six true \(F_{q,s}\) always, and at least
seven when \(G_q\) is true. The latter implication is equivalent to
\[
\neg G_q\ \lor\ \bigvee_{s\in T}F_{q,s}
\quad\hbox{for every nine-tail subset }T.
\]
Indeed fewer than seven active terms leave at least nine inactive terms,
and a nine-element subset of those violates the clause. Conversely a
false nine-tail subset leaves at most six active terms.

A formula-to-encoding extension can assign \(F,B,G\) to these exact
truth values without changing any primary or any existing auxiliary
value. If a prior parity flag already denotes the same actual \(F_{q,s}\),
its old value is retained. Existing baseline pair-product gates at the
same final formula denote \(u_{s,i}v_{s,j}\); their twelve entries listed
in the feature table can be reused to evaluate \(p_5,p_7,p_9\).
Only the required parity and trigger definitions need their own exact
gate bindings. These are actual product gates, not free pair variables.
The proof does not require duplicating them or selecting numerical IDs.

All earlier necessary conditions continue to hold on that one final
normalized formula: coefficient gates, shape, common input-tail sorting,
projected-output and monomial support, low/high input caps, existing
small-output XOR flags and their union, and the input-flag unions.
The alternating-trigger conditions and the independently proved
odd-output support ten can also retain their exact values if included.
For an existence normalization, first choose its common final formula
and then extend all predicates there.

No new normalization, independently sorted second family, minimality
assumption or outside rank bound is used. Concrete literal allocation,
reuse identities and a joint formal endpoint are separate requirements
before a corresponding production packet is applied.

