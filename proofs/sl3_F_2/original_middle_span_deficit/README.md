# An original middle-span bound from a pair-image deficit

Let F be any field, P and V finite-dimensional F-vector spaces, and let

`T_K = sum_(i=1)^m p_i tensor b_i` in `P tensor V`.

The displayed factors are the original factors of this expression. The vectors p_i may be zero or repeated. Put `d=dim span(p_1,...,p_m)`, and let J be the actual middle image of T_K, namely the image of the contraction map `P^* -> V`.

For any further original middle vectors `r_1,...,r_s`, put `L=span(r_1,...,r_s,J)`. Then

`dim span(r_1,...,r_s,b_1,...,b_m) <= dim(L)+m-d`.

## Complete proof

If d is zero, adjoining m vectors to L increases its dimension by at most m, giving the claim. Otherwise, relabel the original indices so that p_1,...,p_d are an independent basis of the span of all p_i. For every j>d there are coefficients c_ij such that

`p_j = sum_(i=1)^d c_ij p_i`.

Substitution in the displayed tensor identity gives

`T_K = sum_(i=1)^d p_i tensor u_i`,

where `u_i = b_i + sum_(j>d) c_ij b_j`. Extend the independent p_i to a basis of P. Contraction by its dual coordinate forms shows that every u_i belongs to J. Therefore

`b_i = u_i - sum_(j>d) c_ij b_j` for every i<=d.

Every original b_i consequently lies in `J+span(b_(d+1),...,b_m)`. The span of all displayed original middle vectors lies in

`L+span(b_(d+1),...,b_m)`,

whose dimension is at most `dim(L)+m-d`. This proves the inequality over F. Only a relabeling and linear identities among the original columns were used; the original tensor expression has not been replaced by a newly chosen factorization.

Equivalently, after quotienting V by L, the original coefficient map from F^m to span(p_i) still has rank d, while its paired middle coefficient map has image dimension at most m-d. This formulation counts every original middle direction invisible on P.

## Application to the current sl3(F2) candidate

Restrict the original first and third input spaces to Ann(S) and T. Subtract the same three original R terms from the actual tensor. The resulting tensor is the sum of the five original K terms, with `p_i=A_Ki|Ann(S) tensor C_Ki|T`; its middle vectors remain the **full** original B_Ki. Let J_K be its actual full middle image. With `L=span(full B_R,J_K)`, the lemma gives

`dim span(full B_G) <= dim(L)+5-d`.

The already established necessary form requires the left side to equal seven. Thus `d <= dim(L)-2` is necessary. In particular, provided pair span d=4 and joined middle span dim(L)=5 are incompatible: the original full middle span would be at most six.

This application keeps zero and repeated restricted products and all full middle lifts. The five pair products are known to sum to zero because their original B values at x are all one and the actual middle-x tensor on this restriction is zero. A finite classification of such five-product expressions is a separate obligation. So are the completeness of the R domain, every claimed numerical span dimension, and the other rank-eighteen branches.

The linear-algebra lemma is valid over any field, including the algebraic closure of F2. The current finite five-product classification and its physical context cover are binary-field computations, so this observation does not transfer the overall tensor-rank bound to that algebraic closure. Formalization and production admission are pending. The certified ordinary rank of sl3(F2) remains 18–19.
