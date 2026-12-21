# Small full middle domains for the remaining P4/H3 active slices

In the precise mu-one P4/H3 form, let selected B(x)=k be six, seven or eight, with K its active slots inside G10 and R=G\K. Compressing only the opposite W restrictions of K gives a small span of FULL middle coefficients. That span contains the actual D3 and nonzero full dv in N. For k six/seven it has rank at most five; for k eight at most six. Thus every original full B_R column belongs to one of seven full upper domains once dv is fixed.

These are necessary full-coordinate domains, not completion witnesses or whole selected-weight exclusions. In particular they do NOT bound the span of the original individual B_K columns or the full B_G span. Original B_K lifts enter through the exact weighted combinations described below; they remain otherwise free.

## Positive active ranks and exact ordinary compression

The precise form gives selected W-live thirteen, eighteen total slots, full G opposite factors annihilating x, and the full I/H double-W tensor

    alpha tensor dv tensor (c+h1)
      + alpha tensor b tensor (h1+h2).

Here dv is nonzero in N, b|W=beta is nonzero, and both full middle coefficients annihilate x. The two displayed outer products may vanish or be dependent; they are retained as two supplied columns in the rank bound.

Let p and q be the W restriction ranks of the active A_K and C_K families. Each is positive: otherwise at least k>=6 original opposite factors would annihilate W, making that family's full W-live count at most twelve, contrary to the already proved analytic SEM live floor thirteen. The rank-four x-slice contains N in both full active spans, giving their full ranks 4+p and 4+q. The ordinary matrix-product rank inequality gives p+q<=k-4.

Choose any actual bases l_1,...,l_p and g_1,...,g_q of these restriction spans. Write

    A_i|W=sum_u a_iu l_u,
    C_i|W=sum_v c_iv g_v.

The entire K double-W contribution equals

    sum_(u,v) l_u tensor Q_uv tensor g_v,
    Q_uv=sum_(i in K) a_iu c_iv B_i.

Every Q_uv is a FULL original-middle weighted sum, retaining all original B_i coordinates. Because M_x vanishes on W times W and every B_i(x)=1 on K, sum_i a_iu c_iv=0, so Q_uv(x)=0. This includes zero Q_uv. Basis changes only mix these exact full sums; they do not normalize the physical tensor.

Together with the two I/H columns and the 10-k original R products, there are

    n = 2 + p*q + (10-k)

rank-one outer product columns with full middle coefficients dv,b,Q_uv,B_R. Zero and repeated outer products remain present.

## Full flattening rank and the seven-domain bound

Let P be the span of those n outer matrices, and let S_B be the span of their n full middle coefficients. In the common physical quotient W/span(x), the actual double-W outer slice space is exactly Alt3 and the full middle image is exactly D3. Therefore D is contained in S_B, the actual matrix flattening has rank three, and dim(P)>=5 by the reviewed ordinary rank-five lower bound for the alternating volume tensor.

For this exact n-column matrix factorization, the ordinary rank inequality is

    3 >= dim(P) + dim(S_B) - n.

Hence dim(S_B)<=n-2. Since dv is nonzero in N and D intersects N trivially, dim(S_B)>=4. The complete ten positive (k,p,q) cases and their numerical bounds are recorded. In particular the maximal dimensions are five for k six/seven and six for k eight. The k8 rank pair(1,1) already gives an impossible upper bound three; a separate stronger active-rank theorem may remove other pairs.

All middle coefficients annihilate x, and Ann(x)=D direct-sum N. Any S_B containing D therefore has exact form

    S_B=D+(S_B intersect N),

with dv in its N summand. If dim(S_B)<=4, this space is exactly D+span(dv). If the upper bound is five, enlarge the N summand to a two-plane containing dv. There are exactly seven choices. If the bound is six, enlarge it to a three-space containing dv; again there are exactly seven choices. These covers retain every lower-dimensional case and every full N lift compatible with the necessary span.

For all twenty-eight centers and fifteen possible nonzero full dv values, the verifier lists the exact rank-four domain, seven rank-five upper domains and seven rank-six upper domains. It checks every lower N subspace and its full extension multiplicities: a line has seven upper extensions, a two-plane has one plane or three hyperplane extensions, and a three-space has one hyperplane extension. All 5,880 upper domains are physical full subspaces, without an independent GL4 normalization.

## Stronger bound when the two H second factors are independent

Suppose lambda=c+h1 and mu=h1+h2 are independent W covectors. The supplied outer products alpha tensor lambda and alpha tensor mu are then nonzero and have the same first factor with different second factors.

If dim(P)=5, the complete reviewed binary classification says P is one of seven rank-one-spanned five-spaces containing Alt3. Each has six nonzero rank-one points, with all six first factors distinct. The two supplied products cannot both belong. Thus dim(P)>=6 and dim(S_B)<=n-3.

The verifier checks this exact shared-first-factor property in every one of the seven frozen spaces; completeness is inherited from the pinned standalone classifier. An outside full C_IH rank of eight is one sufficient condition for independent lambda,mu: its four restrictions c,h0,h1,h2 must then be independent. Rank seven can also have independent lambda,mu, so the stronger bound applies whenever the stated condition holds.

At own6 this forces S_B=D+span(dv) exactly. At own7 the rank pair(1,1) is impossible under independent lambda,mu, and the rank pairs(1,2)/(2,1) again force the exact rank-four middle domain. At own8 rank pair(2,2), it gives the seven rank-five domains instead of rank six.

## Actual coordinates and limits

The verifier directly reconstructs the outer matrices from the actual tensor for all twenty-eight centers, checking all 2,016 full-middle slice coefficients in a common physical three-dimensional quotient. Their span is exactly Alt3 and their full output image is D. The two opposite bases are changed together only as coordinate descriptions of that same quotient; no arbitrary physical mode transformation is asserted.

All original individual B_R, the original full H coefficient b and every Q_uv lie in the same listed full domain. Original individual B_K columns do not necessarily lie there. Neither this result nor the classifier supplies a full eighteen-term algorithm or excludes all remaining active weights. The analytic SEM live floor is an explicit predecessor; no optimality, global minimum-six or solver premise is used.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Own freeze and ordinary replay pass. Independent review passed (audit `f3bf6b3900bfd635f4cd66b47fca3ea660220cd384f97862ecb2bab1ce9b8d87`); Lean composition is pending. The certified full ordinary rank remains18--19.
