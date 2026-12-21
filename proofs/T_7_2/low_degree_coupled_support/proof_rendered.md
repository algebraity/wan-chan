This is a rendering correction to [proof.md](proof.md). Only missing opening inline-math delimiters were restored; all mathematical text and witness data are unchanged. The preserved source has SHA-256 `11b7dc64f64a41e8f8b4096db981f0a57af23ec99af31aa9ce0a1a0b78046ee2`.

# Coupled low-degree support in ordinary T₇(2) formulas

Let \(A=\mathbb F_2[x]/(x^7)\), and put
\(V_k=\operatorname{span}(1,x,\ldots,x^{k-1})\) for \(1\le k\le7\).
For an arbitrary exact ordinary formula

\[
ab=\sum_s\alpha_s(a)\beta_s(b)c_s,
\]

define its coupled support on \(V_k\) to be

\[
C_k=\#\{s:\alpha_s|_{V_k}\ne0\text{ and }\beta_s|_{V_k}\ne0\}.
\]

The two input families remain independent, outputs are arbitrary, and zero
or repeated summands are allowed. The following necessary bounds hold for
every ordinary formula, with no rank-minimality assumption:

\[
C_2\ge3,\qquad C_3\ge6,\qquad C_4\ge9,\qquad C_5\ge11.
\]

The nine and eleven bounds use existing closed analytic field theorems,
respectively for a native four-dimensional local algebra and for ordinary
\(T_6(2)\) formulas. The external refutation of thirteen-term \(T_6(2)\) formulas
is not used.

## Restriction and removal of inactive summands

Restrict both inputs to \(V_k\), and retain only indices for which both input
restrictions are nonzero. Every omitted term vanishes identically on these
inputs. Enumerating the retained index set gives an exact ordinary formula
of length \(C_k\) for the actual restriction \(V_k\times V_k\to A\).
An arbitrary linear output projection preserves such a formula. Projected
outputs may be zero; their possible vanishing does not invalidate the upper
bound by the retained term count.

## Elementary bounds for two and three low coefficients

For \(k=2\) or \(k=3\), every product of inputs from \(V_k\) has degree at most
\(2k-2<7\), so it is the genuine untruncated polynomial product in that
degree range. Fix any nonzero \(a\in V_k\), with least nonzero coefficient
index \(d\). Multiplication by \(a\), with the second input restricted to
\(V_k\), has an invertible \(k\times k\) minor on output rows
\(d,\ldots,d+k-1\) and input columns \(0,\ldots,k-1\). Those rows lie below
seven since \(d\le k-1\). The minor is lower triangular with diagonal one.
Thus at least \(k\) first forms of the retained formula evaluate to one at
each of the \(2^k-1\) nonzero inputs.

Every nonzero first form on \(V_k\) evaluates to one on exactly \(2^{k-1}\)
inputs. This follows by choosing one input where its value is one:
translation by that input bijects its zero and one fibers. Summing the point
support inequalities therefore gives

\[
2^{k-1}C_k\ge k(2^k-1).
\]

For \(k=2\), this is \(2C_2\ge6\), and for \(k=3\) it is \(4C_3\ge21\).
Taking integral bounds proves \(C_2\ge3\) and \(C_3\ge6\).

## An exact native local-algebra projection on four low coefficients

Use the native algebra

\[
B=\mathbb F_4[\varepsilon]/(\varepsilon^2),\qquad
\mathbb F_4=\mathbb F_2[\theta]/(\theta^2+\theta+1),
\]

with ordered binary basis \((1,\theta,\varepsilon,\theta\varepsilon)\).
The closed theorem
[LocalRankNine.at_least_nine](../../../lean/C_6_2/rank_12_lower_bound/Local.lean)
states that every exact ordinary formula for this actual native multiplication
has at least nine terms. Its lower-bound argument and actual field tensor are
kernel-checked within the earlier algebra result; no reported paper bound is
its premise.

Define \(P:A\to B\) by the binary coordinate rows

\[
[109,54,10,40].
\]

Its seven monomial columns, expressed in the ordered basis of \(B\), are

\[
[1,6,3,13,2,11,1].
\]

Let \(E=P|_{V_4}\). Its four columns are \([1,6,3,13]\); the inverse columns
are \([1,5,7,14]\). Direct matrix multiplication gives both inverse identities,
so \(E:V_4\to B\) is a genuine linear isomorphism.

To verify the actual multiplication identity, put \(t=\theta+\varepsilon\).
The seven powers \(t^0,\ldots,t^6\) are exactly the seven columns listed above:

\[
1,\quad\theta+\varepsilon,\quad1+\theta,\quad
1+\varepsilon+\theta\varepsilon,\quad\theta,\quad
1+\theta+\theta\varepsilon,\quad1.
\]

These follow by multiplying in \(B\), using \(\theta^2=1+\theta\),
\(\varepsilon^2=0\) and characteristic two. For \(0\le i,j\le3\), the actual
product \(x^ix^j=x^{i+j}\) is retained by \(T_7(2)\), since \(i+j\le6\).
Therefore

\[
E(x^i)E(x^j)=t^{i+j}=P(x^{i+j})=P(x^ix^j).
\]

Bilinearity proves \(E(a)E(b)=P(ab)\) for all \(a,b\in V_4\). The map \(P\)
is only used on this restricted product. It is not asserted to be an algebra
homomorphism from all of \(A\) to \(B\).

Restrict an ordinary \(T_7(2)\) formula to the coupled \(V_4\) indices and
project every output by \(P\). This is a \(C_4\)-term formula for \(P(ab)\).
Precompose its two independent input families by \(E^{-1}\). The exact
identity above makes this an ordinary \(C_4\)-term formula for native \(B\)
multiplication on all inputs. The closed native lower bound gives \(C_4\ge9\).
No rank-one correction or general direct-sum additivity assertion is needed.

## Five low coefficients and the closed T₆ analytic lower bound

Let \(A_6=\mathbb F_2[x]/(x^6)\) and
\(H_5=\operatorname{span}(1,x,\ldots,x^4)\subset A_6\).
The closed theorem
[KerA2Exclusions.ordinary_length_at_least_thirteen](../../../lean/T_6_2/ker_a2_exclusion_packet/Exclusions.lean)
proves that every exact ordinary \(A_6\) multiplication formula has at least
thirteen terms. This is the analytic support lower bound from its checked
square-zero pencils and finite subspace transports. It has no
`NoThirteen` hypothesis and uses no external clausal refutation.

Restrict both inputs of a \(T_7(2)\) formula to \(V_5\), keep its \(C_5\)
coupled terms, and discard output coefficient six. Reading the remaining six
output coefficients gives an exact \(C_5\)-term formula for

\[
H_5\times H_5\to A_6,\qquad(a,b)\longmapsto ab\pmod{x^6}.
\]

Indeed for every output degree \(k<6\) the genuine coefficient identity is
the same integer equality \(i+j=k\) in both quotients. No assumption about
discarded higher coefficients is made.

Extend each retained input functional to \(A_6\) by setting its coefficient
at \(x^5\) to zero. Append the two actual \(A_6\) triples

\[
(32,1,32),\qquad(1,32,32).
\]

For arbitrary \(a=h+a_5x^5,b=g+b_5x^5\) in \(A_6\),

\[
ab=hg+a_5b_0x^5+a_0b_5x^5.
\]

The retained terms compute \(hg\); the appended triples compute the other
two summands. Thus this construction gives an exact ordinary formula of
length \(C_5+2\) for \(A_6\). The closed analytic lower bound yields

\[
13\le C_5+2,\qquad C_5\ge11.
\]

This uses the lower bound thirteen, rather than the externally certified
lower bound fourteen. No rank-16 assertion about \(T_7(2)\) is needed.

## Exact fifteen-tail counts after bilateral normalization

In the [bilateral canonical shape](../bilateral_socle_normalization/proof.md),
term zero has first mask 64 and term one has second mask 64. For every
\(k\le5\), respectively one input restriction of each of those terms is
zero. Neither canonical term belongs to any coupled low-degree support.
Consequently all four proved counts hold on the same fifteen residual terms
of a seventeen-slot normalized formula.

For a primary mask, a nonzero restriction to \(V_k\) means exactly that at
least one of its first \(k\) bits is true. Define a tail flag \(D_s\) to be
the conjunction of the two such nonzero tests. Its exact clause encoding is

\[
(\neg D_s)\lor\bigvee_{i<k}\alpha_s(i),\qquad
(\neg D_s)\lor\bigvee_{j<k}\beta_s(j),
\]

together with \((\neg\alpha_s(i))\lor(\neg\beta_s(j))\lor D_s\) for all
\(i,j<k\). These \(k^2+2\) clauses force precisely the stated conjunction:
true \(D_s\) forces both restrictions nonzero, and any true bit in each input
forces \(D_s\) true. Every primary assignment has a unique extension for
these flags.

For a lower bound \(L\) on fifteen flags, require a positive disjunction on
every subset of size \(16-L\). This is equivalent to at least \(L\) true
flags, because at most \(15-L\) flags may be false. The four candidate packet
sizes, counting fifteen fresh flags in each separate packet, are

| Low coefficients \(k\) | Lower bound \(L\) | Clauses defining flags | Positive subset clauses | Total clauses |
| --- | --- | --- | --- | --- |
| 2 | 3 | 90 | 105 | 195 |
| 3 | 6 | 165 | 3,003 | 3,168 |
| 4 | 9 | 270 | 6,435 | 6,705 |
| 5 | 11 | 405 | 3,003 | 3,408 |

These counts are mathematical encoding scopes; actual variable IDs and literal
bindings require their own verification before use. The flag assignments and
cardinality clauses apply without changing a fixed exact primary formula.
After an existence normalization, rebuild them on its final sorted formula.
Together with rebuilt coefficient gates and comparator states, this supplies
one common final-formula extension for all the necessary conditions.
