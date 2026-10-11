# Support bounds for all nonzero T6 contractions

**Status:** The complete arbitrary-length field support theorems are publicly CHECKED in [Data.lean](../../../lean/T_6_2/all_nonzero_contraction_weights/Data.lean), [Minors.lean](../../../lean/T_6_2/all_nonzero_contraction_weights/Minors.lean), and [Weights.lean](../../../lean/T_6_2/all_nonzero_contraction_weights/Weights.lean); see their [semantic explanation](../../../lean/T_6_2/all_nonzero_contraction_weights/semantics.md) and [verification audit](../../../lean/T_6_2/all_nonzero_contraction_weights/verification.json). The exact XOR/cardinality solver packet remains pending. This result does not modify the applied monomial, normalization, or coupled-support packets and supplies no new solver clauses without that exact encoding bridge.

Let A=F_2[x]/(x^6), in basis(1,x,x²,x³,x⁴,x⁵). A vector is the six coefficients of an actual quotient element. An ordinary formula of arbitrary length r has independent scalar covectors alpha_s, beta_s and output vectors c_s, satisfying

ab = sum_s alpha_s(a) beta_s(b) c_s

for every a,b in A. Zero and repeated summands are allowed. If a nonzero coefficient vector a has lowest nonzero index d, the claim is

#{s : alpha_s(a)=1} ≥ 6−d,
#{s : beta_s(a)=1} ≥ 6−d.

For a nonzero output covector b with highest nonzero coefficient index e, the claim is

#{s : b(c_s)=1} ≥ e+1.

The output covector uses the same six-coordinate dot pairing; it is a linear functional on outputs, not an algebra input chosen implicitly. These claims cover all 63 nonzero binary vectors in each slot. They specialize to the eighteen approved monomial column bounds but also constrain every nontrivial linear combination of columns.

## Actual first-input contraction matrix

Write a=sum_i a_i x^i and let M_a be multiplication by a, with right-input columns j and output rows k. The actual target coefficient is T(i,j,k)=[i+j=k], using integer equality and no cyclic wrap. Therefore

(M_a)_(k,j) = sum_i a_i T(i,j,k)
            = a_(k−j) if k≥j, and0 otherwise.

For the same ordinary formula, contracting its first input gives

M_a = sum_s alpha_s(a) c_s beta_s^T.

Every active summand is an arbitrary rank-one matrix. Factoring the contraction through the vector space with one coordinate per active index gives

rank(M_a) ≤ #{s : alpha_s(a)=1}.

The [approved contraction theorem](../contraction_rank_constraints/proof.md) establishes exactly this field-valued coefficient and matrix-rank bridge, for arbitrary formula length and independent factors.

## Shifted invertible minor for each nonzero input

Let d be the lowest index with a_d=1 and put n=6−d. Choose output rows d,d+1,...,5 and right-input columns0,1,...,n−1. Its square matrix B_a has entries

(B_a)_(i,j) = 0 if i<j,
(B_a)_(i,j) = a_(d+i−j) if i≥j.

For i<j, either the original contraction entry is zero by k<j, or its coefficient index is below d and hence zero. Every diagonal entry is a_d=1. Thus B_a is a lower triangular matrix with diagonal1 and is invertible.

An explicit inverse is particularly useful for the formal proof. Put

u=sum_(t=0)^(n−1) a_(d+t) x^t = 1+q

in F_2[x]/(x^n), where q has zero constant term. Since q^n=0, the finite geometric sum

v=1+q+q²+...+q^(n−1)

satisfies uv=1: in characteristic two the product telescopes to1+q^n=1. Let N_a be the lower triangular multiplication matrix of v in the n-dimensional quotient. B_a is the multiplication matrix of u in that quotient, so B_a N_a=I_n. This assertion concerns a concrete minor of the T6 matrix; it does not identify T6 itself with a smaller algebra or assume tensor-rank additivity.

Equivalently, regard u as a six-bit unit in A, compute its inverse modulo x^6, and use only its first n coefficients. Their product is still1 modulo x^n and gives exactly N_a. This uses the already checked binary-unit inverse table, if convenient for the eventual Lean interface.

The approved invertible-minor principle yields n≤rank(M_a). Combining it with the contraction support bound proves

6−d ≤ #{s : alpha_s(a)=1}.

The [certificate.json](certificate.json) lists all63 nonzero input masks, their d and n, chosen shifted rows/columns, the six-bit unit and inverse, and the n inverse-minor columns. The read-only [verify.py](verify.py) reconstructs every actual truncated multiplication matrix and verifies B_a N_a=I_n. No outside rank result or reported source bound is used.

## Second input

The actual coefficient tensor obeys T(i,j,k)=T(j,i,k). Exchanging the complete alpha and beta families preserves the ordinary coefficient equations. Applying the first-input result to that exchanged formula gives the second-input result for every nonzero a. This exchanges independent factors; it does not impose a symmetric decomposition.

## Exact output-functional reversal

Let R(i)=5−i and let R act on a vector by reversing its six coordinates. If(alpha_s,beta_s,c_s) satisfies the target coefficients, define

alpha'_s(i)=c_s(R(i)),
beta'_s(j)=beta_s(j),
c'_s(k)=alpha_s(R(k)).

Commuting the three F_2 scalar factors in a coefficient sum gives the original sum at(R(k),j,R(i)). Its actual target is

T(R(k),j,R(i)) = [(5−k)+j=5−i]
               = [i+j=k]
               = T(i,j,k).

Thus the transformed independent families are an exact formula for the same truncated tensor. This transformation is an involution and is already established in the approved [monomial-slot proof](../monomial_slot_weights/proof.md); its coefficient theorem applies to arbitrary field vectors, not just monomials.

For any input vector a, reindexing the finite coordinate sum by the involution gives

alpha'_s(a) = sum_i c_s(R(i)) a_i
            = sum_k c_s(k) a_(R(k))
            = (R(a))(c_s).

Take a=R(b). If the nonzero output covector b has highest set index e, then R(b) has lowest set index5−e. The first-input support lower bound applied to the transformed exact formula gives

6−(5−e)=e+1 ≤ #{s : b(c_s)=1},

as claimed. Output masks are covectors for this evaluation; the stored c_s remain the actual output coefficient vectors. No symmetric-rank condition or top-output-bit normalization is introduced.

## Compact finite/native formalization interface

A suitable field theorem has the following precise scope. Given u,v,w:Fin r→(Fin6→F_2), actual coefficientExact u v w, and a nonzero mask a:Fin64, let d(a)∈Fin6 be its least set bit and n(a)=6−d(a). The first result is

n(a)≤card{s : Fin r | linearEval(u_s)(mask a)=1}.

The second result uses v in place of u. The output result, for nonzero b, is

1+highestBit(b)≤card{s : Fin r | linearEval(w_s)(mask b)=1}.

For the lower-minor bridge, define rows_a:Fin n(a)→Fin6 by i↦d(a)+i, and cols_a by j↦j. Define N_a from the retained inverse-minor columns. Kernel-check the finite identity

(Contraction.matrix(mask a)).submatrix rows_a cols_a * N_a =1.

The 63 cases split naturally into six fixed-size families, with32,16,8,4,2,1 inputs and minor sizes6,5,4,3,2,1 respectively. This avoids a large variable-dimension reduction and allows independent finite checks of each small block. The semantic bridge is the existing actual contraction/minor theorem; the finite data alone are not a tensor-rank proof.

## Future XOR/cardinality encoding is a separate boundary

Each evaluation is the F_2 dot sum of the scalar-form coefficients with the input coefficients. In a Boolean primary-bit assignment its value1 means the parity of selected coefficients is odd. For outputs it is the parity selected by the output functional b. This mathematical proof establishes the cardinal lower bounds for those actual field-linear evaluations.

A future solver packet would separately require an exact definition of every evaluation bit by XOR clauses and an exact lower-cardinality encoding. Its numbering, auxiliary extensions and compatibility with the selected-term packet must be checked against these field predicates. No such Boolean packet is asserted or supplied here. The existence normalizer remains separate, and these bounds are necessary for every labeled exact solution without reordering any terms.
