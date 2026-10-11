# Including both extreme products in an ordinary formula

Status: complete analytic proof; pending independent review, Lean formalization, and Boolean model-extension closure. No constraint from this proof is approved for the rank search yet.

Let F=F3, let V=F6 and let M be the space of 6×6 matrices over F. A product α(a)β(b) is represented by its rank-one matrix R=α⊗β, with R(i,j)=α_i β_j. The factors remain independently chosen. Suppose an ordinary formula of length r computes the full product:

T_k=Σ_s c_s(k)R_s, 0≤k≤10,

where T_k(i,j)=[i+j=k]. In particular T_0=E00 and T_10=E55 are two linearly independent rank-one matrices. Write Q0=E00 and Q1=E55.

Let S=span{R_s:s<r}, with dimension m≤r. Both Q0 and Q1 belong to S. Extend their independent ordered pair to a basis B0,...,B_(m−1) of S by selecting additional members of the generating list R_s. This is the elementary basis-extension argument: as long as the current span is smaller than S, some original generator is outside it; adjoin that generator and repeat. Every adjoined vector is a nonzero rank-one matrix with its original independent factors. Set B0=Q0=e0⊗e0 and B1=Q1=e5⊗e5. Hence all basis members are ordinary product matrices.

Each target slice T_k has unique coordinates d_s(k) in this basis. These eleven coordinate values define an output vector d_s∈F11 for each basis member. Then

T_k=Σ_(s<m) d_s(k) B_s

holds for every actual output coefficient. Thus these factors and outputs are an exact ordinary formula of length m. This transformation changes outputs and may change the first two product matrices; it is not merely an input isotopy or a term permutation. It remains an ordinary formula because all B_s have separately chosen rank-one factors.

Uniqueness of coordinates gives the precise endpoint constraints:

d_0(0)=1, d_s(0)=0 for s≠0;
d_1(10)=1, d_s(10)=0 for s≠1.

It also gives d_0(10)=0 and d_1(0)=0. No conclusion is imposed on d_s(k) for 1≤k≤9. In particular the two selected output vectors need not be e0 and e10: they can have arbitrary middle coordinates required by the other target slices.

For any requested length R≥r, append R−m zero-output terms. To keep nonzero input factors if desired, each padding term may have α=β=e5 and output zero. Its product matrix duplicates Q1 but contributes nothing. The coefficient identities and all stated endpoint constraints remain valid. This deals equally with a formula of length strictly below R, zero terms, repeated original products, or an original generating list with linear dependencies.

The remaining input factors may be normalized independently by nonzero scalar multiplication, compensating their output vectors as in [projective factor normalization](../projective_factor_normalization/proof.md). Each of the selected input rows e0 and e5 is already normalized. A rescaling of any other output vector preserves its zero endpoint coordinates. Therefore this basis normalization is compatible with the projective normalization of both inputs.

For the rank-14 search the following complete shape is consequently attainable:

* index 0 has α=β=e0, output constant coefficient 1 and degree-10 coefficient 0;
* index 1 has α=β=e5, output constant coefficient 0 and degree-10 coefficient 1;
* indices 2,...,13 have both output endpoint coefficients zero;
* all input rows can be projectively normalized;
* the complete twelve remaining triples can be sorted by any common first-input key, preserving every common term predicate.

The last statement follows by applying a permutation only to indices 2,...,13. Such a permutation preserves all coefficient sums and both selected terms. It must move the entire triple, never just the first row. A globally sorted fourteen-term list does not in general retain the selected degree-10 product at index 1; that global ordering must not be added to this fixed-index shape without an additional existence argument.

The basis construction can also yield nonzero first and second input factors in every term, including zero-output padding, because every basis matrix is nonzero and the chosen padding factors are e5. This is an existence normalization, not a claim that all arbitrary exact formulas have nonzero factors. It does not prove that all fourteen outputs are nonzero, that all product matrices are independent after padding, or that the actual rank is at least fourteen.

The output tensor slices are the genuine full-polynomial slices. Their eleven supports are nonempty and disjoint, so they are linearly independent; in particular S has dimension at least eleven. The argument uses no literature lower endpoint, no symmetric formula assumption, no output truncation, and no characteristic-two cancellation.

For a Boolean use, the missing steps are explicit: Lean must prove this existence statement over the actual coefficientExact interface; the emitter must fix exactly the stated coordinates, leave all nine middle coordinates per output free, and implement a comparator extension only on the twelve complete unselected triples. All earlier field-valid contraction bounds may then be re-derived on the transformed formula and all auxiliary gates freshly extended. The original auxiliary values need not be preserved.
