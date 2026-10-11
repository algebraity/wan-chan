# Ordinary coefficient semantics for T_6(2)

The requested algebra is A=F_2[x]/(x^6), with multiplication followed by deletion of every degree at least six. It is a six-dimensional F_2 vector space with ordered basis (1,x,x^2,x^3,x^4,x^5). The two input linear functional families and the output vectors in every formula below are independent and unrestricted.

## Genuine quotient and basis

The polynomial X^6 is monic of degree six. Polynomial division by a monic polynomial gives every quotient class a unique representative of degree less than six: existence follows by the division algorithm, and a nonzero multiple of X^6 cannot have degree less than six. Consequently the six monomials are a basis. The coordinate map sends an actual quotient class to the six coefficients of this representative; its inverse sends a six-vector to the represented polynomial class. These are mutually inverse linear maps.

Let t be the class of X. The quotient relation is t^6=0. Thus t^i t^j=t^(i+j) for i+j<6, and zero otherwise: if i+j>=6, factor out t^6. In particular the coefficient tensor is

T(i,j,k)=1 if i+j=k, and zero otherwise, for i,j,k in {0,...,5}.

There is no index reduction modulo six. A product coefficient is therefore

(ab)_k = sum_(i+j=k) a_i b_j.

Bilinearity extends the verified basis-product identity to every pair of actual quotient elements.

## Ordinary formulas and coefficient equivalence

Let r be any natural number. A length-r ordinary formula has linear functionals alpha_s and beta_s on the input space and output vectors c_s. Every input functional has unique basis coefficients u_s(i)=alpha_s(e_i), since alpha_s(a)=sum_i a_i alpha_s(e_i); similarly write v_s for beta_s. Every output has its unique basis coefficient vector w_s. There is no equality requirement on u_s and v_s. Zero vectors and repeated terms are allowed.

Such a formula computes actual multiplication exactly if and only if all 216 identities

sum_s u_s(i) v_s(j) w_s(k) = T(i,j,k)

hold. Necessity follows by evaluating the two inputs at e_i and e_j and reading output coordinate k. Sufficiency follows by expanding both scalar linear forms in the formula, distributing products, interchanging finite sums, and substituting the coefficient identities. The resulting output is sum_(i,j) a_i b_j T(i,j,k), exactly the genuine quotient multiplication coefficient proved above.

Thus a SAT assignment to these ordinary coefficient identities is an actual bilinear multiplication formula, and exclusion of all length-r coefficient solutions excludes ordinary tensor rank at most r, since a shorter formula may be padded with zero terms. This statement is about rank over F_2, not symmetric rank, border rank, or rank over an extension field.

The matching formal code is [Quotient.lean](../../../lean/T_6_2/encoding_semantics/Quotient.lean), including `root_power_six`, `basis_mul`, `quotient_multiplication`, `coefficient_sound`, `coefficient_complete`, and `genuine_quotient_iff`; [LinearForms.lean](../../../lean/T_6_2/encoding_semantics/LinearForms.lean) supplies `functional_as_dot`. Agent 3 owns the corresponding kernel and semantic approval records. No rank lower bound is assumed in this semantic model.
