# A count-independent original P3 frame requires at least nine G slots

For the original full P3 shared-d frame specified below, if every original H first factor belongs to the fixed full two-plane S, then the full middle G span has dimension at least seven and there are at least nine original G slots. Neither the number of H slots nor the radical rank of the H middle factors is a hypothesis. This broadens the local common-kernel core used in the old P3/H4 proof; it does not apply the whole P3/H4 theorem to a different support size.

The statement is binary and concerns the actual full tensor. All ordinary factors, projected zeros, repeats and full lifts remain present. It adds no global rank bound.

## Exact generic original-factor hypotheses

Fix an actual semisimple x, its radical W and N=Ann(W). Partition the original ordinary terms into I5,H,G, with no assumption on the two latter cardinalities. The outside full middle factors have the P3 frame

`B_I=[b0,b1,b2,b3,b2+b3]`,

where b0,b1,b2,b3 form a basis of N. Let u0,u1,u2,u3 be their actual full dual columns in M_x, so M_x=sum(u_i tensor b_i), and put S=span(u0,u1). Assume the original outside factors have the shared full form

`C_I=[u0,u1,c+u2,c+u3,c]`,

`A_P2=c+d`,

`A_P0=c+d+u2+s0`, `A_P1=c+d+u3+s1`, with s0,s1 in S.

The two A_L factors remain arbitrary full factors, and every original A_H belongs to S. The full original ordinary sum equals the actual tensor. These hypotheses alone suffice. In near-five applications one also has c(x)=1,d(x)=0 and the usual original point labels, but the kernel argument does not require extra H restrictions or multiplicity assumptions.

## The full G span contains D and restricts surjectively to W*

On W×V×W the L terms vanish in the third factor and the H terms vanish in the first. The three P contributions have common first restriction c+d and common third restriction c, and their full middle factors sum to zero. Their whole contribution cancels. Thus G alone supplies the full actual double-W tensor, whose full middle image D has dimension three and whose ordinary rank is five. Put F=span(full B_G); then D is contained in F.

If a nonzero v in W killed every B_G, the I terms would vanish as well. The actual middle contraction M_v would be supplied by H alone, with full first factors inside S of dimension two. Every nonzero actual contraction has rank at least four, a contradiction. Therefore F restricted to W has rank four.

To prove dim(F)>=7, assume instead dim(F)<=6. It is at least four by the preceding surjectivity. Its physical common kernel K lies inside Ann(D), is disjoint from W except at zero, and has dimension at least two. These are count-independent conditions.

## Every single kernel vector obeys the same full quotient equation

For v in K, quotient both outer covector spaces by S, or equivalently restrict both outer physical inputs to Ann(S). H vanishes in its first factor, and L in its third factor. Only the original P circuit remains.

The three B_P(v) evaluations have weight zero or two. If zero, the actual restricted M_v is zero. If positions p,q are active, write z_P=[u2,u3,0], k=z_p+z_q and a=c+z_p. The two ordinary products, modulo S, are

`(a+d) tensor a + (a+k+d) tensor (a+k)`.

The actual M_v is alternating. Its ordinary formal diagonal is k²+dk; since k is nonzero modulo S and the polynomial ring is a domain, d=k modulo S. Here squares are formal polynomial squares, with no Boolean reduction. Substitution leaves the single wedge a tensor k+k tensor a, of rank at most two. Thus every kernel vector satisfies exactly the same rank-zero/rank-two necessity as in the original local core. The d is the same original full covector at every v; no fresh per-slice choice is made.

## The complete low-rank cover is independent of H and G counts

At canonical x=64, Ann(D) has dimension five and meets W in the line span(x). A common kernel of dimension k=2,3,4 avoiding that line is a graph over a k-dimensional subspace of the four-dimensional quotient Ann(D)/span(x). Every graph is retained. Their counts are respectively 140,120,16, corresponding to middle span ranks six,five,four. These are precisely the 276 possible full F spaces of rank at most six. The checker independently reconstructs this graph classification instead of relying on a support-specific upper rank bound.

For every one of the thirty-five physical S planes, test every nonzero common kernel vector of these spaces. The literal old quotient matrices and their positive minors apply because their full original-factor hypotheses were just derived, without any cardinality premise. They exclude 9,572 of the 9,660 S/F pairs. The remaining eighty-eight all have full F rank six.

For eighty of those pairs, the map v→M_x(v) modulo S has rank two on K. There are two nonzero inputs forcing different values of the same original d modulo S. The packet records a physical input in Ann(S) at which the two required evaluations differ. This is impossible.

In the other eight, that map is zero on the whole common kernel. All original P middle factors consequently vanish on K. The actual joint first image over V×K×V would be supplied by only A_L0,A_L1 and all A_H in S, so would lie in a full space of dimension at most four. A positive literal five-by-five minor of the two stacked actual contractions contradicts that upper bound. The number of H columns is immaterial; all of them lie in S.

All rank-at-most-six F spaces are excluded, proving dim(F)>=7. The proof has used neither a selected H plane, its radical rank, its annihilator pencil nor any four-column H pattern.

## The original slot count follows from ordinary rank

Let p be the span dimension of the original G first/third products restricted to W×W. Choosing a basis among those original rank-one products would compress the actual double-W tensor to at most p ordinary products. Its ordinary alternating-volume rank five therefore gives p>=5, retaining zero products and repetitions.

The full middle flattening of that actual double-W tensor has rank three and factors through the g original G slots. Sylvester gives

`3 >= dim(F)+p−g >= 7+5−g`.

Thus g>=9. In particular any original instance of this exact generic P3/full-H-plane-two form with only eight G terms is impossible.

## Literal replay and scope

The verifier pins the complete old local data and sources, then rechecks their count-independent hypotheses and positive witnesses directly. It regenerates all 276 graph spaces, all 9,660 S/F cases, all 822 positive single-kernel minors, all 50,400 original frame/kernel word checks, and the eighty shared-d plus eight joint-image witnesses. The twenty-eight actual simultaneous transports are inherited from the pinned full-frame/local-domain theorem. It checks the final Sylvester slot bound for zero through eighteen G slots.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. No solver, CNF, retained proof history, whole point-seven exclusion or new global minimum-point premise is used. Independent review, root replay and actual Lean composition remain separate gates. No extension-field rank conclusion is asserted.
