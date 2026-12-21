# Planned same-original pencil rank transfer

This is a prospective proof specification, written before the new source. It makes no accepted Lean claim.

For a family of matrices N(u) expressed by the same original terms as `N(u)[i,j]=sum_t a[i,t] b[t,u] c[j,t]`, the full horizontal stack of all N(u) factors through the original a matrix, and the full vertical stack factors through the transpose of the original c matrix. Therefore their ranks are bounded by the ranks of the same original a and c matrices. This is elementary matrix factorization over any field, with every supplied term retained, including zero and repeated columns. No minimality, independent pair products, tensor rank assertion, or full rank-six assumption is needed.

The intended second lemma is a finite matrix-kernel squeeze. For an original four-by-eight matrix Z and eight-by-nine pair matrix P, if ZP=0, rank(P)>=5, and rank(Z)>=3, then rank(Z)=3 and rank(P)=5. The earlier direct mixed-block theorem supplies the upper bound in the actual application. A completed finite residual-pencil cover would supply the two stacked lower bounds. That finite premise remains separate and is not supplied by these generic lemmas.

Together these interfaces will make the forward six-core proof use only exact rank-three projected original rows and exact rank-five pair spans, avoiding a separate full remainder rank-six or row-space-disjointness proof. The existing P5Generic rank-five cover requires only alternating-space containment and pair dimension five. Actual frame normalization, the complete241664 pencil cover, selected residual equations and all subsequent original lift/domain/completion arguments remain separate. No production or global/extension-field tensor rank conclusion is proposed.
