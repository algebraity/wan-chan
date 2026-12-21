# Separate mathematical review of the five-active parity obstruction

Reviewer: Agent2, analytic branch. This is an independent full mathematical
read of the proof-only README, bound to SHA256
`29d978ed9c829e047866a1f00d4564a22ad238497e4db5a6c3ed9e09e4eb7c6a`.
The root author supplied the parity idea and wrote the specification. I did
not supply this argument. No clean source, finite gate, frozen data, actual
Lean artifact or production action is reviewed or accepted by this report.

The mathematical argument passes at its stated binary scope.

For a block-diagonal `z(A)=diag(A,tr A)` and an off-block input `n(v,w)`,
direct multiplication gives the two off-block components `adj(A)v` and
`w adj(A)`. Multiplying by a second off-block input and taking trace gives
`w' adj(A)v+w adj(A)v'`. The resulting matrix on the two independent
two-dimensional input blocks has rank twice `rank adj(A)`. For a two by two
matrix, adjugation is a linear involution and preserves rank, including the
zero and rank-one cases. Thus every nonzero point of E has even actual rank
two or four, and x has rank four.

The invertible-point count is complete for every three-space U containing
I. Its intersection with the trace-zero hyperplane has dimension at least
two and contains I. A D outside the line spanned by I exists there. The two
points D,D+I are nonzero and different from I, and their determinants differ
by one because `det(D+I)=det D+tr D+1=det D+1`. Exactly one is invertible.
Together with I this gives at least two invertible nonzero points, hence a
seven-point actual rank sum at least eighteen. No generic-position or
particular seven-plane catalogue assumption enters this count.

For the proposed five original terms, all first forms are nonzero and their
sum L is nonzero since L(x)=1. Each first form has exactly four ones among
the seven nonzero E points, so the integer activity sum is twenty. Matrix
rank gives `w(v)>=rho(v)`. Since `w(v) mod2=L(v)` while rho(v) is even, the
stronger integer inequality is `w(v)>=rho(v)+L(v)`. The four ones of L give
a lower activity sum at least twenty-two, a contradiction. This argument
does not require nonzero, distinct or independent middle/third factors;
zero restricted products and all repeated factors are retained.

The original-factor application also passes. If the full H first span S5
contains the covector N, then E=Ann(S) is a physical three-space inside the
input W and contains x. Every original H term vanishes in the first input
on E. If the same original C_G family lies in Ann(N), every G term vanishes
in the third N input. The remaining terms are exactly the original five I
slots, all with A_i(x)=1. Their outside word P and all full-factor couplings
remain untouched. No new decomposition or resampled factor family is used.

The conditional H9 application is correctly separated from this theorem.
If a later clean prefix derives independence of the four original projected
G products, their full C readouts lie in the actual output Q. If that Q is
contained in Ann(N), the required original C_G premise follows. This report
does not authenticate that later finite prefix or exclude any H9 branch.

The proposed seven-plane, all-sixteen-W-point and all4^5 activity calibration
is sufficient to make the finite binary application explicit. Full actual
input/inverse/dual-covector transports must still be checked. The proof is a
five-source-active obstruction on E×N×N; it establishes neither an
unrestricted ordinary rank-ten bound nor an extension-field/global tensor
rank statement.
