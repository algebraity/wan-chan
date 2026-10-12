# From an output profile to a full-rank compressed code

Status: complete generic analytic bridge. Formal verification is separate. This result supplies the code and syndrome model for finite profile obstructions; it makes no finite-classification or tensor-rank claim by itself.

Let \(V=F_2^8\), with its actual eight coordinates, and let \(x_0,\ldots,x_{12}\in V\) satisfy the [quotient output-profile inequalities](../output_quotient_tail_support/proof.md)

\[
 \operatorname{wt}_X(q)=\#\{s:q\cdot x_s=1\}\geq L_q\geq2
 \qquad(0\ne q\in V).
\]

The saved integer mask of a vector has bit \(i\) equal to its actual field coordinate \(i\), so the masks one through 255 represent every nonzero \(q\). Field addition decodes bitwise XOR, and a mask's evaluation is its actual eight-coordinate dot product. The exact existing profile DAG has these meanings; no independently chosen parity values are introduced here.

## Compression preserves the integer support weights

Let \(v_0,\ldots,v_{m-1}\) enumerate the distinct nonzero vectors occurring among the thirteen rows. For each \(i\), let

\[
 n_i=\#\{s:x_s=v_i\}.
\]

Then each \(n_i\) is positive, and \(N=\sum_i n_i\leq13\). The missing \(13-N\) rows are exactly the zero rows. The fibers of the distinct nonzero row enumeration partition every nonzero row position. Since the zero row has zero evaluation under every \(q\), counting that partition gives the actual integer identity

\[
 \operatorname{wt}_X(q)=\sum_{i=0}^{m-1}n_i\,[q\cdot v_i=1].
\]

This is a sum of natural-number multiplicities, not a field sum. In particular a multiplicity two contributes two to the weight of an active coordinate, even though two identical bits add to zero in \(F_2\).

Define the \(m\)-by-eight matrix \(C\) by its rows \(C_i=v_i\), and the linear map

\[
 \phi:V\longrightarrow F_2^m,\qquad \phi(q)_i=q\cdot v_i.
\]

If \(\phi(q)=0\), the weight identity gives \(\operatorname{wt}_X(q)=0\). A nonzero \(q\) would contradict its lower bound, so \(q=0\). Thus \(\phi\) is injective, its image \(U\) has dimension eight, and \(\operatorname{rank}C=8\). Consequently \(8\leq m\leq13\). Equivalently, the compressed rows span \(V\), although their distinctness does not imply that they are individually independent.

Each \(y\in U\) has a unique preimage \(q\in V\). Its profile weight is precisely

\[
 \operatorname{wt}_X(q)=\sum_i n_i\,[y_i=1].
\]

A nonzero codeword \(y\) has a nonzero preimage by injectivity. This is the exact relation between codewords, labels and support bounds.

## A surjective syndrome map with the exact kernel

Take the quotient \(F_2^m/U\). It has dimension \(d=m-8\). Choose a basis of that quotient and its resulting linear isomorphism to \(F_2^d\), and compose with the quotient map to obtain

\[
 \sigma:F_2^m\longrightarrow F_2^d.
\]

This map is surjective and has kernel exactly \(U\). Set \(h_i=\sigma(e_i)\) for each actual coordinate basis vector of \(F_2^m\), and let \(H\) be the \(d\)-by-\(m\) matrix with columns \(h_i\). Then \(\operatorname{rank}H=d\), \(HC=0\), and

\[
 \ker H=\operatorname{range}\phi=U.
\]

In particular an actual coordinate word \(y\) has syndrome zero if and only if it has a unique label preimage, and its integer weight is the preceding multiplicity sum. The matrix identity \(HC=0\) by itself would only give containment; surjectivity of \(H\), rank eight of \(C\), and the dimension equality establish the full kernel assertion needed by a classification.

For every singleton coordinate, meaning \(n_i=1\), its syndrome \(h_i\) is nonzero. Otherwise \(e_i\in\ker H\) would have a nonzero label of weight one. A nonsingleton coordinate's syndrome can be zero; its multiplicity must remain in the weight calculation. The code construction does not silently discard zero syndromes, repeated syndromes, zero profile rows, or repeated profile rows.

Changing the chosen quotient basis multiplies \(H\) on the left by an invertible \(d\)-by-\(d\) matrix and leaves its kernel unchanged. A common permutation of compressed coordinates permutes the columns of \(H\), the rows of \(C\), and the multiplicities \(n_i\). It preserves every weighted codeword identity. These are the permissible syndrome-coordinate normalizations.

## The twelve- and thirteen-row cases

When \(m=12\), positivity of every multiplicity gives \(12\leq N\leq13\). There are exactly two possibilities.

* If \(N=12\), all twelve multiplicities are one and there is exactly one zero profile row. Up to a permutation, the original profile is the twelve compressed rows followed by zero. The syndrome matrix is four-by-twelve and every syndrome column is nonzero.
* If \(N=13\), exactly one compressed row has multiplicity two, the other eleven have multiplicity one, and there are no zero profile rows. Put the multiplicity-two coordinate last by a common coordinate permutation. The original profile is the eleven singleton rows followed by two copies of the last row. The syndrome matrix is again four-by-twelve; the last syndrome may be zero and the other eleven are nonzero.

For the unweighted case, surjectivity of \(\sigma\) means its twelve singleton syndrome columns span \(F_2^4\). Choose four of them as a basis and apply an invertible quotient-coordinate map sending them to the four unit vectors with masks \(1,2,4,8\). Each of these masks then occurs as a singleton syndrome.

For the weighted case, write \(z\) for the last syndrome. If \(z=0\), the eleven singleton columns still span \(F_2^4\), and the same four-unit normalization applies. If \(z\ne0\), extend \(z\) to a basis using three singleton syndrome columns. This is possible because \(z\) together with those columns spans the surjective syndrome space: scan the singleton columns and retain one when it enlarges the span of the basis being built. Apply the quotient-coordinate isomorphism sending \(z\) to the unit mask one and the other chosen three to masks \(2,4,8\). Thus one may normalize the weighted syndrome to zero or one; in the latter case only units \(2,4,8\) are required to occur among singleton syndromes.

When \(m=13\), all multiplicities are one and there are no zero or repeated profile rows. The syndrome matrix is five-by-thirteen, is surjective, and all thirteen syndrome columns are nonzero. Repeated syndromes are still permitted. Its rank five comes from the quotient construction, rather than from an assumption about a selected list of columns.

These case descriptions are existence normalizations. They preserve the weighted code and its original label bounds; they do not impose an independent sorting of actual tensor input factors or infer a tensor formula from a code.

## A representative generator and its label embedding

Suppose a finite classification, after permissible syndrome and coordinate normalizations, supplies an actual representative matrix \(H\) and an \(m\)-by-eight generator \(G\) with

\[
 HG=0,\qquad \operatorname{rank}H=m-8,\qquad \operatorname{rank}G=8.
\]

The finite certificates may establish the two ranks by actual inverse minors. The containment \(\operatorname{range}G\subseteq\ker H\) and their equal dimension eight imply equality. The map \(\psi(q)=Gq\) is therefore a linear isomorphism from \(V\) onto the same code \(U\) as \(\phi\). Consequently there is an invertible linear map

\[
 A=\phi^{-1}\circ\psi:V\longrightarrow V
\]

satisfying \(\phi(Aq)=Gq\) for every \(q\). Here \(\phi^{-1}\) denotes the inverse on its image, not an inverse on all of \(F_2^m\). If \(w_G(q)=\sum_i n_i\,[(Gq)_i=1]\), the exact weight identity gives

\[
 w_G(q)=\operatorname{wt}_X(Aq)\geq L_{Aq}\quad(q\ne0).
\]

Thus every satisfying profile in a classified case supplies an invertible actual eight-coordinate linear label embedding obeying these inequalities. A certificate excluding every such embedding for every fully covered case excludes the corresponding profiles. The coverage theorem must prove that every permissible syndrome and multiplicity model reaches a listed representative; isolated representative checks alone are insufficient.

The image of any chosen eight-vector domain basis under \(A\) is independent. At a partial basis, the next image lies outside the span of earlier images. Every partial linear combination already satisfies its representative weight inequality. These are exactly the dependence and weight tests permitted in a finite embedding-rejection tree. Completing all eight independent images would give a full invertible map; a closed tree with no depth-eight terminal excludes it. This bridge makes no claim that a code embedding reconstructs a full polynomial-multiplication formula.
