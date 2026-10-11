# Input-factor multiplicity from hyperplane output spans

Status: complete analytic proof, pending independent review and Lean/Boolean closure. These bounds use only an exact ordinary full-polynomial formula and do not assume a published lower rank.

Write H6=F3[x] of degree below 6 and H11=F3[x] of degree below 11. For a nonzero input functional α let K=ker α and let Y be the span in H11 of products ab with a∈K and b∈H6. We first determine dim Y exactly.

An output functional η on H11, with coefficient row h0,...,h10, annihilates Y precisely when the Hankel bilinear form

B_h(a,b)=η(ab), with matrix M_h(i,j)=h_(i+j), 0≤i,j<6,

vanishes for every a∈K and every b∈H6. Thus the left kernel of M_h contains K, a five-dimensional space; consequently rank M_h≤1. If h is nonzero then M_h is nonzero, since every coefficient h_k occurs as a matrix entry. We classify such rank-one Hankel matrices directly.

Every adjacent 2×2 minor vanishes, giving h_k h_(k+2)=h_(k+1)^2 for k=0,...,8. Each of these is an actual minor: choose i,j∈{0,...,4} with i+j=k and use rows i,i+1 and columns j,j+1. If any interior coefficient h_l, 1≤l≤9, is nonzero, the relation with k=l−1 forces both neighbors nonzero. Repeating this argument shows all eleven coefficients are nonzero. The adjacent relations then say every successive quotient h_(k+1)/h_k has the same value t∈F3*, so h_k=h0 t^k. If all interior coefficients vanish, the only possible nonzero coefficients are h0 and h10. They cannot both be nonzero, because the minor on rows and columns {0,5} would have determinant h0 h10. Thus the nonzero rank-one cases are exactly scalar multiples of:

* h=(1,t,t2,...,t10), for t∈F3, including t=0;
* h=e10, corresponding to the point at infinity.

Conversely each displayed Hankel matrix is rank one. For finite t it is the outer product of v_t=(1,t,...,t5) with itself, and at infinity it is e5⊗e5. Their left kernels are therefore ker(v_t·−) and ker(e5·−), respectively.

It follows that if α is not projectively equal to evaluation at one of 0,1,2,∞, there is no nonzero output functional annihilating Y. By finite-dimensional duality Y=H11 and dim Y=11. If α is such an evaluation, dim Y=10. To verify the latter value without a projective transformation: for finite t, K consists of (x−t)q with degree q<5, and its products span all (x−t)x^k for 0≤k≤9, since each k can be written i+j with 0≤i≤4 and 0≤j≤5. These ten polynomials are independent and span the ten-dimensional kernel of evaluation at t in H11. At infinity K is the degree-below-five input space, whose products span 1,x,...,x9 and therefore have dimension ten.

Now consider any exact ordinary length-r formula with independently chosen first and second factors α_s,β_s and outputs c_s. Let I_K be the positions whose first factor does not vanish identically on K. Restricting the formula to K×H6 gives every actual product in the span of {c_s:s∈I_K}. Hence |I_K|≥dim Y. Every first factor projectively equal to α vanishes on K, as does every zero first factor. If m_α counts positions with nonzero first factor projectively equal to α, this yields

m_α≤r−11 for a nonevaluation projective class;
m_α≤r−10 for the four evaluation projective classes.

The same argument holds for second factors by exchanging inputs. The zero-factor count in either input slot is at most r−11: the full output flattening has dimension eleven, since its eleven coefficient slices have nonempty disjoint supports; equivalently all output monomials 1,...,x10 occur among products of basis inputs.

For r=14 the bounds are consequently three copies of every nonevaluation first or second projective class, four copies of each evaluation class, and three zero factors. These are necessary constraints on arbitrary formulas; unlike an existence normalization they remain true under every reparameterization preserving exactness.

Under highest-nonzero-trit-one scalar normalization, the four evaluation input words, in base-three little-endian coordinates, are:

* 0: (1,0,0,0,0,0), word 1;
* infinity: (0,0,0,0,0,1), word 243;
* 1: (1,1,1,1,1,1), word 364;
* 2: (2,1,2,1,2,1), word 455.

The last row is twice the raw evaluation row (1,2,1,2,1,2), because its highest trit must be one. Among the 364 normalized nonzero input words, exactly 360 are nonevaluation classes.

One possible cheap Boolean interface uses a globally sorted first-input list. For each of the 360 nonevaluation normalized words forbid a run of four identical words. A sorted fourteen-term list has eleven consecutive four-term windows, giving 3960 clauses, each consisting of the 24 literals asserting a coordinate differs from that fixed word. For each of the four evaluation words forbid five identical consecutive words: ten windows give 40 clauses of 30 literals. The zero word has the same four-term cap, giving eleven further clauses. Total: 4011 clauses and no new variables. Each coordinate-difference literal is the negation of the existing one-hot atom for the specified trit, under the separately verified one-hot semantics.

If instead the two extreme product terms are fixed and only the twelve remaining complete triples are sorted, the counts must account for these two selected first factors. The selected constant term contributes one copy to word 1 and the selected top term contributes one copy to word 243. Thus those two words have suffix cap three, the other two evaluation words suffix cap four, and all 360 nonevaluation words suffix cap three. This requires 3240+18+16=3274 clauses when the basis normalization also excludes zero input factors. With zero factors permitted one additionally needs nine suffix zero-word clauses. These are distinct ordering interfaces; one must choose the one justified by the actual closed existence normalization.

No clause is authorized merely by these counts. Required formal closure includes the rank-one Hankel classification over actual F3, the actual restricted output-span argument, normalization-word classification, and the applicable whole-triple ordering and one-hot extension theorem.

The consecutive-window interfaces constrain only the input slot actually sorted by that key. The second-factor multiplicity bounds are equally valid mathematically, but imposing them requires arbitrary-subset clauses or a separately justified ordering. One must not require both input lists to be independently sorted by moving their factors separately.
