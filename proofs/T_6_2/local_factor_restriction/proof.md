# Coupled low-degree support from the certified local rank-nine factor

**Status:** Agent 3 kernel/semantic approved. The actual truncated-tensor projection, both-input support deletion, rank-one correction, coordinate inverse, and certified local rank-nine lower bound are linked in [Restriction.lean](../../../lean/T_6_2/local_factor_restriction/Restriction.lean), with [complete semantics](../../../lean/T_6_2/local_factor_restriction/semantics.md) and [verification audit](../../../lean/T_6_2/local_factor_restriction/verification.json). The frozen C_6_2 sources and artifacts remain unchanged.

Let A=F_2[x]/(x^6), V=span(1,x,x^2,x^3), and B=F_4[epsilon]/epsilon^2 over F_2, in ordered basis (1,theta,epsilon,theta epsilon), theta^2=theta+1. The exact ordinary rank-nine lower bound for this native B multiplication is already certified in [Local.lean](../../../lean/C_6_2/rank_12_lower_bound/Local.lean) with [semantic explanation](../../../lean/C_6_2/rank_12_lower_bound/semantics.md).

Define the output linear projection P:A→B by its binary coordinate rows [45,54,10,40]. Its restriction E to V has four column masks [1,6,3,13]. They are linearly independent, so E is an invertible linear map V→B. The second column is 6=theta+epsilon, not theta alone. [certificate.json](certificate.json) gives the explicit inverse columns.

For basis exponents i,j in {0,1,2,3}, the following identity holds:

E(x^i) E(x^j) = P(x^i*x^j modulo x^6) + [i=3][j=3] 1_B.

Indeed these projection rows are the certified B block of the C_6_2 cyclic coordinate map. For i+j<=5 the cyclic and truncated products coincide. The only exceptional sum is i=j=3: the cyclic product x^6 becomes 1, while the truncated product vanishes; P(1)=1_B. Independently, all 64 native F_2 coefficient entries of this identity are checked directly from B's multiplication table, without assuming the cyclic correspondence. Bilinearity gives the identity for every a,b in V:

E(a)E(b)=P(ab)+a_3 b_3 1_B.

Suppose an ordinary T6 formula is given. Retain only terms whose first and second forms both restrict nontrivially to V, and restrict both inputs to V while projecting every output by P. Every omitted term is identically zero on these inputs because at least one scalar factor vanishes. If m terms remain, this is an ordinary m-term formula for the projected restriction R(a,b)=P(ab). The retained second forms and outputs can be arbitrary or even zero; retaining such slots causes no completeness problem.

Append the single rank-one correction a_3 b_3 1_B. This gives an (m+1)-term formula for E(a)E(b). Precompose both scalar-form families by E^-1 to obtain an actual (m+1)-term formula for B multiplication on all B inputs. The certified B lower bound gives 9<=m+1, hence m>=8.

Consequently every ordinary T6 formula, in particular every length-thirteen solution, has at least eight indices s with BOTH

(first_mask_s AND 15)!=0 and (second_mask_s AND 15)!=0.

These tests exactly mean that the low four coefficient entries are not all zero. They do not identify the two input factors, impose matching masks, or require their projected outputs to be nonzero. This is a necessary condition for every labeled solution, so it is suitable for a monotone constraint packet with the approved exact membership/cardinality packet. The proof uses a concrete rank-one correction and an explicitly constructed local formula; it does not import a general direct-sum rank-additivity claim.
