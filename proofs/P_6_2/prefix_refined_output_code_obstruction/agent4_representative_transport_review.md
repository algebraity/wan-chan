# Independent constructive representative transport review

The [reproduction script](review_representative_transport.py) checks all 2,431 actual representative certificates against the [constructive transport proof](representative_code_transport.md). Its [record](agent4_representative_transport_review.json) binds the exact proof and original data bytes. The five syndrome-minor positions and eight generator-minor positions are complementary in every case; both identity minors, all zero-syndrome generator identities and all profile-row transpose identities agree.

These facts justify the explicit inverse on the kernel: reading the eight information positions gives `J`, with `JK=id`. If `Hx=0`, subtracting `KJx` leaves a vector supported only on the five complementary syndrome-minor positions. The syndrome identity minor forces that remainder to vanish. This proves surjectivity onto the actual kernel without a native rank premise.

The common thirteen-position permutation has the correct orientation. If representative position `i` matches original position `beta(i)`, then `(Px)_i=x_(beta(i))` and `H(Px)=M(sigma(x))`. Equal actual syndrome-column multiplicities provide the position-fiber bijections. Zero or repeated generator rows and syndrome coloops do not invalidate this construction.

The displayed domain map `Q=phi⁻¹ P⁻¹ K D` consequently maps the tree's coordinates to the original labels. It is invertible, preserves the required quotient independence, and transports the original codeword weight to exactly the saved ordered weight. The [independent inverse review](agent4_domain_inverse_review.json) checks the actual `D` and inverse columns at all 256 points in every case. Postcomposition by a saved six-map symmetry preserves the necessary color predicate; actual contraction-rank invariance under that symmetry is not needed.

This additive review found no mathematical gap in that transport. Concrete kernel acceptance of the finite meanings, exhaustive syndrome coverage, accepted branch checks and the final ordinary-rank theorem remain separate requirements.
