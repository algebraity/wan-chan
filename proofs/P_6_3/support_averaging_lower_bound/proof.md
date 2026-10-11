# Finite subspace averaging gives ordinary lower fourteen

Status: complete analytic inference with an exhaustively computed native finite certificate. Independent analytic review is underway. The finite enumeration, incidence counts, ordinary support induction and any Boolean packet are pending Lean closure. This file does not declare a new certified rank result.

Let V=F3[x] of degree below six and W=F3[x] of degree below eleven. Consider an arbitrary exact ordinary formula of length r, with independently chosen first functionals α_s, second functionals β_s and outputs c_s. Zero factors and repetitions are allowed. For a subspace U≤V define its first support s(U) as the number of positions where α_s restricts nontrivially to U. The same construction applies to the second slot after exchanging inputs. Every lower count below concerns this support of the actual full formula; it does not transfer a cyclic or truncated tensor constraint.

For nonzero a∈V the map b↦ab is injective, since F3[x] is a domain, and its image has dimension six. Restricting an ordinary formula to a factors this map through the positions with α_s(a)≠0. Thus at least six positions are active on each nonzero a. Both field values one and two count as active.

## Two-dimensional subspaces

Let U=span{a,b}, where a,b are independent input polynomials. Its four projective one-dimensional directions all have contraction support at least six. A nonzero restricted functional on U vanishes on exactly one of these directions and is active on the other three; a zero restricted functional is active on none. Double counting active positions gives 3s(U)≥4·6=24, so s(U)≥8.

There is a second bound from the output span. Write g=gcd(a,b), a=gp, b=gq with p,q coprime and let m=max(deg p,deg q). Both aH6 and bH6 have dimension six. Their intersection consists exactly of multiples gpq h for which both qh and ph have degree below six. Its dimension is therefore 6−m. Here m≤5, since both inputs have degree at most five, and m≥1, since they are independent. The usual coprime divisibility argument gives this description: aA=bB implies pA=qB, whence A=qh and B=ph. Consequently

dim(aH6+bH6)=12−(6−m)=6+m.

Every product from U×V lies in the span of the outputs at positions active on U. Thus

s(U)≥L2(U):=max(8,6+max(deg a,deg b)−deg gcd(a,b)).

This value is independent of the chosen basis of U, because 6+m is the dimension of the actual output span. It can alternatively be verified by the rank of the eleven-by-twelve coefficient matrix with columns ax^j,bx^j, 0≤j<6. No inference uses only a gcd computed in an unrelated quotient ring.

## Three-dimensional subspaces

A three-dimensional F3 space X has thirteen two-dimensional subspaces. Every nonzero functional on X has one two-dimensional kernel, hence is active on twelve of these planes. Zero restrictions contribute nothing. Therefore

12s(X)=Σ_(U≤X,dim U=2) s(U)≥Σ_(U≤X,dim U=2) L2(U).

Define L3(X)=ceil((Σ_U L2(U))/12). Then s(X)≥L3(X) for every ordinary full formula. This conclusion does not assume formula minimality or that its active terms are linearly independent.

## Five-dimensional input hyperplanes

A five-dimensional F3 space S has

Gaussian(5,3)_3=((3^5−1)(3^4−1))/((3^2−1)(3−1))=1210

three-dimensional subspaces. A nonzero functional on S has a four-dimensional kernel containing Gaussian(4,3)_3=(3^4−1)/(3−1)=40 three-dimensional subspaces. It is consequently active on 1170 of the 1210 three-spaces. Double counting gives

1170s(S)=Σ_(X≤S,dim X=3) s(X)≥Σ_(X≤S,dim X=3) L3(X).

The finite calculation enumerates all 364 five-dimensional hyperplanes of V and their actual three-dimensional subspaces. It obtains the following margins:

* for the four evaluation hyperplanes at 0,1,2,infinity, the sum of L3 is exactly 13139, exceeding 11·1170=12870, so support is at least twelve;
* for every other hyperplane the sum of L3 is at least 14248, exceeding 12·1170=14040, so support is at least thirteen.

The normalized defining words of the four exceptional hyperplanes are 1,243,364,455 in little-endian base three. No published Wang or BDEZ lower bound is a premise of these support counts.

## Full ordinary lower bound

There are 364 input hyperplanes in V. Each nonzero first functional has exactly one of them as its kernel, so it is active on 363 hyperplanes; a zero first functional is active on none. Hence

363r≥Σ_(dim S=5) s(S)≥360·13+4·12=4728.

But 13·363=4719<4728. It follows that every exact ordinary full formula has r≥14. This argument covers zero terms, arbitrary independent input factors and arbitrary output vectors. In particular its use on a hypothetical length-fourteen formula is not circular.

The hyperplane support bounds also imply stronger necessary multiplicity constraints for r=14. Every nonevaluation first projective factor can occur at most once, because those positions are inactive on its kernel, which needs thirteen active positions. Each of the four evaluation factors can occur at most twice. The same statements hold in the second input slot. A zero first factor cannot occur: if it occurred, all hyperplane support sums would be bounded above by 363·13=4719, contradicting the same lower sum. This also follows from deleting the zero summand and the derived lower fourteen. A zero second or output factor likewise gives a shorter ordinary formula and is impossible at length fourteen.

## Exact finite scope and reproducibility

The native calculation uses unique reduced-row-echelon bases for all subspaces, with pivot entries one, other pivot-column entries zero, and arbitrary free entries only to the right of each row's pivot. This enumerates 11011 two-spaces and 33880 three-spaces in F3^6. The two-space lower distribution is 481 with bound eight, 1053 with nine, 2916 with ten and 6561 with eleven. The three-space lower distribution is 40 with nine, 472 with ten, 4364 with eleven and 29004 with twelve.

Each three-space's thirteen planes are generated by the thirteen normalized nonzero coordinate functionals on F3^3 and are reduced to the unique ambient two-space basis. Its thirteen containing five-dimensional hyperplanes are generated by the thirteen projective directions in its three-dimensional ambient annihilator. Accumulation gives exactly 1210 distinct three-spaces for every ambient hyperplane. Actual field arithmetic is modulo three throughout. Evaluation-class labels are checked against normalized field rows, including multiplication by two for the t=2 evaluation covector.

The reference native program and complete 364-hyperplane numerical certificate accompany this proof. Its assertions and the analytic inference should be independently reproduced before formalization. Python output is not a Lean proof term. A formal closure may use actual field minors instead of gcd arithmetic, and may reduce the finite list by a proved full-polynomial GL2 substitution action; in that case the substitution/inverse identities and complete orbit cover must be part of the checked premise, not inferred from a catalog label.

No emitter or solver may use the stronger multiplicity constraints until Agent3 closes the field inference, finite certificate and exact one-hot/sorting/cardinality Boolean interfaces. The full lower-fourteen theorem alone does not refute a length-fourteen search or determine whether the exact rank is fourteen or fifteen.
