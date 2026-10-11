# Including all four rational evaluation products

Status: complete analytic existence proof, pending independent review and Lean/Boolean closure. This strengthens the two-extreme-product normalization; no additional search constraint is approved here.

Use the actual full-polynomial coefficient tensor T_k(i,j)=[i+j=k] over F3, with six input coordinates and eleven output coordinates. For finite t∈F3 let v_t=(1,t,...,t5) and let Q_t=v_t⊗v_t; let Q_infinity=e5⊗e5. These are ordinary rank-one product matrices with independent first and second factors. They belong to the target output-slice span:

Q_t=Σ_(k=0)^10 t^k T_k and Q_infinity=T_10.

The four matrices Q_0,Q_infinity,Q_1,Q_2 are linearly independent. In a putative relation, the (0,1) and (0,2) entries say respectively λ_1+2λ_2=0 and λ_1+λ_2=0. Hence λ_2=λ_1=0. The (0,0) and (5,5) entries then force λ_0=λ_infinity=0. This is a direct actual-field calculation; no general-position or literature premise is needed.

Consider an arbitrary ordinary length-r formula and let S be the span of its product matrices. The coefficient equations imply every T_k lies in S, hence all four displayed rank-one matrices lie in S. Extend their independent ordered list, in the order 0,infinity,1,2, to a basis B0,...,B_(m−1) of S by successively selecting original product matrices outside the current span. As in the [two-extreme proof](../extreme_product_basis_normalization/proof.md), each additional basis member has actual original rank-one factors, m≤r, and all output slices have unique coordinates in this basis. These coordinates define new output vectors c_s and give a genuine ordinary formula.

Let η_t(c)=Σ_k t^k c_k for t finite and η_infinity(c)=c_10. Applying η_t to the output slices reconstructs Q_t. Uniqueness of coordinates in the selected basis gives the exact constraints

η_0(c_s)=[s=0], η_infinity(c_s)=[s=1],
η_1(c_s)=[s=2], η_2(c_s)=[s=3].

Thus the first two are literal endpoint coordinate constraints and the latter two are genuine F3 linear evaluations. They are not parity/XOR constraints. Append zero-output terms to reach fourteen, taking padding input factors e5,e5; all four evaluation constraints remain valid.

The chosen normalized input pairs at indices 0,1,2,3 can be respectively

e0,e0; e5,e5; (1,1,1,1,1,1) in both slots; (2,1,2,1,2,1) in both slots.

The last pair is twice v_2 in each slot. Its product matrix equals Q_2 because 2·2=1 in F3. These four normalized input words are 1,243,364,455. Independently projectively normalize every other input pair with scalar compensation of its output. The selected products stay fixed; all four evaluations of each unselected output remain zero after compensation. Every input factor can be nonzero, including padding factors. The selected output evaluations remain the indicated unit coordinate values.

One may now sort the ten complete remaining triples, indices 4,...,13, by any common first-input key and preserve their common predicates. This permutation fixes indices 0,...,3 and preserves every coefficient sum. It must move the whole triple. Global fourteen-term sorting, or twelve-term suffix sorting that moves indices 2 and 3, is not part of this fixed-four-term existence statement.

The unselected output space is exactly

ker η_0 ∩ ker η_1 ∩ ker η_2 ∩ ker η_infinity
  = (x3−x)·F3[x]_(degree<7),

viewed in the actual output polynomial space. Indeed zero finite evaluations imply divisibility by the product x(x−1)(x−2)=x3−x, while zero degree-ten coefficient gives degree at most nine. Conversely every indicated multiple has those four evaluations zero. This space has dimension seven.

For completeness one explicit affine description of all selected and unselected outputs is as follows. Put f=x3−x and choose arbitrary q_s of degree below seven. Then

c_0=(1−x2)+f q_0,
c_1=(x10−x8)+f q_1,
c_2=(2x2+2x)+f q_2,
c_3=(2x2+x)+f q_3,
c_s=f q_s for s≥4.

The four fixed polynomials have exactly the required evaluations, so this describes all eleven-coordinate outputs obeying the four constraints. It does not force any selected whole output vector to be a coordinate basis vector. This affine output parameterization need not be used by an incremental emitter; the original eleven-coordinate primary rows can instead be retained with added verified linear evaluation gates.

A useful equivalent ternary interface keeps the already fixed endpoint coordinates and constrains middle even and odd sums. Write E_s=c_s(2)+c_s(4)+c_s(6)+c_s(8) and O_s=c_s(1)+c_s(3)+c_s(5)+c_s(7)+c_s(9). The required (E_s,O_s) values are (2,0) at s=0,1; (2,2) at s=2; (2,1) at s=3; and (0,0) at s≥4. To derive them, η_1+η_2=2(c_0+E_s+c_10) and η_1−η_2=2O_s. Multiplying by two inverts the nonzero scalar two. These are sums modulo three; value two is essential.

All field-valid contraction/support bounds can be re-applied to this reconstructed exact formula, including those on the four selected factors and the ten unselected ones. Previously allocated circuit, normalization and count auxiliaries must be freshly extended from the new primary coordinates. Their old values need not survive the basis exchange. A closed joint model-extension theorem must establish the new source shape, all exact arithmetic gates, every fixed evaluation value, the applicable ten-term ordering, and preservation or re-derivation of each prior packet before the search can use this normalization.
