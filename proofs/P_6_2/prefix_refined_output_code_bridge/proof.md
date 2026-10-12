# An exact formula yields a code embedding with actual contraction ranks

Status: complete generic analytic bridge. The matching formalization and any finite code classification and failed-embedding certificates are separate requirements. No native enumeration outcome is assumed here, and no rank lower bound follows from this bridge alone.

Suppose an ordinary formula of length at most sixteen exists for the actual full binary polynomial product. Zero-padding and the approved [three-evaluation normalization](../three_evaluation_product_normalization/proof.md) give an exact sixteen-slot formula with prefix input rows \(e_0,e_5,\mathbf1\), identity output evaluations for \(\eta_0=e_0\), \(\eta_\infty=e_{10}\), \(\eta_1=\mathbf1\), and all thirteen tail outputs in the common evaluation kernel. Whole-tail permutations are allowed throughout; no independent permutation of either input family is used.

The construction below uses the original thirteen coordinate slots. It does not assume that tail output rows are nonzero or distinct, nor use a twelve-row obstruction or a compressed-code classification.

## The uncompressed output code

Let \(V=F_2^8\), and let \(x_s\in V\), for \(s=0,\ldots,12\), consist of actual coordinates \(1,\ldots,8\) of output column \(w_{s+3}\). Define the linear evaluation map

\[
\phi:V\longrightarrow F_2^{13},\qquad
\phi(q)_s=q\cdot x_s.
\]

The verified [quotient-output support bounds](../output_quotient_tail_support/proof.md) give \(\operatorname{wt}(\phi(q))\geq L_q\geq2\) for every nonzero actual covector \(q\). Therefore \(\phi\) is injective: a nonzero kernel vector would have weight zero. Its image \(C\) is an eight-dimensional subspace of \(F_2^{13}\), and every nonzero vector in \(C\) has Hamming weight at least two. These are natural weights of the thirteen coordinates.

The direct actual output recovery identity may alternatively prove that \(\phi\) has rank eight. The positive lower bounds are still needed for the minimum-weight-two consequence used below.

Choose any basis of the five-dimensional quotient \(F_2^{13}/C\) to obtain a surjective linear syndrome map

\[
\sigma:F_2^{13}\longrightarrow F_2^5,
\qquad\ker\sigma=C.
\]

Let \(h_s=\sigma(e_s)\) be its thirteen actual syndrome columns. They span \(F_2^5\), since the coordinate vectors \(e_s\) span the domain and \(\sigma\) is surjective. Each \(h_s\) is nonzero: otherwise the weight-one vector \(e_s\) would belong to \(C\), contradicting its minimum nonzero weight two.

Thus the appropriate finite classification domain is every spanning multiset of thirteen nonzero points of \(F_2^5\), subject to any further proved small-codeword restrictions. Repeated syndrome columns are permitted. A zero or repeated row \(x_s\) of the generator matrix is also permitted at this stage; neither contradicts injectivity of the full map. In particular zero generator rows may correspond to syndrome coloops. They must remain in the finite classification's coverage.

## The actual eleven-coordinate graph map

Let \(J:V\to F_2^{11}\) insert the eight coordinates in output positions \(1,\ldots,8\), with zero in positions \(0,9,10\). Its actual mask on input mask \(q\) is \(q\ll1\). Put

\[
T(q)=\bigl(J(q)(w_0),J(q)(w_1),J(q)(w_2)\bigr)\in F_2^3.
\]

The actual prefix outputs are fixed vectors, so \(T\) is linear. Define

\[
P(q)=J(q)+T(q)_0\eta_0+T(q)_1\eta_\infty+T(q)_2\eta_1.
\]

This is a linear map into the actual eleven-coordinate output covector space. For each prefix \(j\), the identity evaluation shape gives \(P(q)(w_j)=0\). Each tail output lies in the common evaluation kernel, so

\[
P(q)(w_{s+3})=J(q)(w_{s+3})=\phi(q)_s.
\]

Let \(E=\operatorname{span}\{\eta_0,\eta_\infty,\eta_1\}\). These three covectors are independent. The image of \(J\) is a complementary eight-dimensional subspace: any element of \(E\) supported only on positions \(1,\ldots,8\) must have zero \(\eta_1\) coefficient by coordinate nine, and then zero \(\eta_0,\eta_\infty\) coefficients by coordinates zero and ten.

Define the fixed linear quotient projection \(\pi:F_2^{11}\to V\) by

\[
\pi(p)_i=p_{i+1}+p_9,\qquad i=0,\ldots,7.
\]

It annihilates \(E\), and \(\pi J=\operatorname{id}_V\). Consequently

\[
\boxed{\pi P=\operatorname{id}_V.}
\]

In particular \(P\) is injective. Its image is a complement of \(E\), and it is the graph of the actual linear prefix evaluation map \(T\) in the direct decomposition \(J(V)\oplus E\).

Contracting the exact tensor with \(P(q)\) gives the actual Hankel matrix

\[
M(P(q))_{i,j}=P(q)_{i+j}
=\sum_{s=0}^{12}\phi(q)_s\,u_{s+3}(i)v_{s+3}(j).
\]

All prefix terms vanish. Therefore, for every \(q\in V\),

\[
\boxed{\operatorname{rank}M(P(q))\leq\operatorname{wt}(\phi(q)).}
\]

This keeps the selected actual contraction rather than minimizing its rank over the evaluation coset. The [small conditional theorem](../prefix_conditional_output_support/proof.md) and the [342-condition theorem](../all_prefix_conditional_output_support/proof.md) are consequences obtained by checking selected lower minors under some of the prefix-bit conditions.

## Transport to a literal representative code

Suppose a finite classification supplies a five-by-thirteen literal syndrome matrix \(H\), a generator map \(\psi:V\to F_2^{13}\), and checked facts

\[
\operatorname{rank}H=5,\qquad \operatorname{rank}\psi=8,
\qquad H\psi=0.
\]

Rank-nullity implies \(\ker H\) has dimension eight, so the generator image equals \(\ker H\). The classification must also provide an invertible syndrome coordinate transport and a common permutation of the thirteen coordinate positions carrying the original multiset \((h_s)\) to the columns of \(H\). The syndrome transport changes no kernel. The common position permutation carries \(C\) to \(\ker H\), while preserving natural codeword weight.

Apply that position permutation to \(\phi\), obtaining \(\phi'\). Both \(\phi'\) and \(\psi\) are linear isomorphisms from \(V\) to the same eight-dimensional code. Define

\[
A=(\phi')^{-1}\psi:V\longrightarrow V.
\]

It is an invertible linear map, and \(\phi' A=\psi\). Set \(F=PA\). Then

\[
\pi F=A\quad\text{is invertible},\qquad
\operatorname{rank}M(F(q))
\leq\operatorname{wt}(\psi(q))\quad\text{for every }q\in V.
\]

An arbitrary actual domain basis may be chosen for \(V\); literal changes of that basis preserve these statements. Thus every formula whose syndrome multiset reaches a representative yields a linear embedding into the actual covector space whose quotient projection is invertible and whose actual contraction ranks obey that representative's codeword weights.

## A finite failed-embedding checker interface

Choose and authenticate an actual eight-vector domain basis for each representative. Enumerate its 256 actual linear combinations, and let \(w(q)\) be the representative's directly computed thirteen-coordinate codeword weight. A candidate linear embedding is determined by eight actual eleven-coordinate images of that basis.

For numerical encoding, write a candidate as a pair \((q,t)\), with \(q\in\{1,\ldots,255\}\) the nonzero quotient mask and \(t=a+2b+4c\in\{0,\ldots,7\}\). It decodes the actual covector

\[
(q\ll1)\mathbin{\mathrm{xor}}a
\mathbin{\mathrm{xor}}(b\ll10)
\mathbin{\mathrm{xor}}(c\cdot2047).
\]

The pair has packed word \((q\ll3)\mathbin{\mathrm{or}}t\). Bitwise XOR is addition in this decomposition, and its quotient projection is exactly \(q\). There are 2,040 such nonzero-quotient candidates. Any embedding with invertible quotient projection must use one of them for every basis image.

At a node with \(d\) images fixed, the projected images must be independent. A proposed next image is invalid if its quotient mask lies in their projected span. Otherwise every one of the \(2^d\) new span vectors has a determined actual covector. The branch is invalid if an authenticated invertible minor proves its contraction rank greater than its corresponding representative codeword weight. If neither exclusion applies, the complete checker must find exactly one child carrying that extended basis prefix. Depth eight is a completed embedding; an exhaustion certificate cannot contain a depth-eight success.

Induction on the remaining basis positions proves this checker is complete for its stated necessary embedding problem. Every admissible final embedding passes projected independence. Its actual rank inequalities prevent every lower-minor exclusion. It therefore follows a child at every depth, eventually contradicting the absence of a terminal success. Correctness requires that every candidate, rather than merely a sampled or greedily chosen candidate, receives one of the certified exclusions or its exact child.

A native rank routine may discover branches, but it is not a formal pruning premise. Every rank-based exclusion must be justified by actual-coordinate inverse minors or a separately checked rank theorem. The finite certificate must also authenticate every representative's actual syndrome rank, kernel generators, domain basis, coordinate permutation and syndrome transport, and prove that all spanning thirteen-column syndrome multisets allowed by the generic restrictions are covered. A collection of failed searches for some representatives gives no global rank consequence until this coverage has been established.

This bridge supplies the exact necessary graph-code interface for that complete finite argument. Its use requires no minimum-rank-sixteen theorem, pair-product independence normalization, focused prefix-product avoidance or compressed distinct-output-row result.
