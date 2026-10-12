# Six active positions at every nonzero full-product input

Status: complete elementary analytic argument for Agent 3's actual-field and Boolean formalization. No solver packet is approved by this note.

For \(F=\mathbb F_2\), consider any exact ordinary formula of arbitrary length \(r\) for genuine full multiplication of degree-less-than-six polynomials into all eleven output coefficients. Its first and second linear functionals are independent, and zero or repeated factors remain allowed. For every nonzero input polynomial \(a\), the claim is
\[
\#\{s:u_s(a)=1\}\ge6,\qquad
\#\{s:v_s(a)=1\}\ge6.
\]

Multiplication by \(a\) is injective on the six-dimensional input space: \(ab=ac\) in the actual polynomial ring implies \(b=c\), since \(a\ne0\) and \(F[x]\) is a domain. The full eleven-coordinate output representation is injective and discards no coefficient. Thus the actual eleven-by-six multiplication matrix has rank six.

Contracting an exact ordinary formula at \(a\) gives
\[
M_a=\sum_s u_s(a)\,w_s v_s^{\mathsf T}.
\]
Only the positions with \(u_s(a)=1\) contribute. Factoring through those positions gives \(\operatorname{rank}(M_a)\le\#\{s:u_s(a)=1\}\), proving the first claim. Exchanging the two independently arbitrary input factor families preserves the target coefficients because \(i+j=j+i\), so the second follows. This uses commutativity of the requested map and imposes no symmetric decomposition.

All sixty-three nonzero binary input masks occur exactly once among words one through sixty-three. For a mask \(a\), evaluation \(u_s(a)\) is the XOR of precisely its selected first-row coefficient bits; the analogous second-row evaluation uses its own independent bits. Exact XOR gates must compute each selected prefix and retain singleton evaluations as their primary bit. Each old primary assignment extends by its actual prefix parities. The resulting evaluation bit is true exactly when the actual field evaluation equals one.

In a sixteen-slot formula at least six true evaluations is equivalent to a positive disjunction on every eleven-position subset. The exact flag/parity gate meaning, complete subset scope, fresh-variable intervals and unchanged-old-model extension remain separate formal and executable obligations. No general output-slot permutation is available for this six-by-six-by-eleven tensor.

For a monomial input \(x^i\), evaluation is just the primary coefficient bit \(u_s(i)\). Its six multiplication columns are the six distinct monomials \(x^i,\ldots,x^{i+5}\), all with degree at most ten. This also supplies an explicit shifted identity minor of size six, including at input degree five. The [tail packet proof](../monomial_input_tail_support/proof.md) specializes these six counts after the three-evaluation normalization.
