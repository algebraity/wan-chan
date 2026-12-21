# The five-column rank-three H block has two possible kernel shapes

In the precise SEM13 form, suppose H has five original nonzero full first columns of rank three and the selected H radical restrictions have rank two. Then the selected restriction multiplicities among the three nonzero covectors of its plane are (3,1,1) or (2,2,1). Their full first relation words have weights respectively (2,4,4) or (3,3,4). Every weight-four original H point word activates first columns spanning the entire full three-space S=span(A_H). The zero point word is retained; its exclusion, if required by another theorem, must be proved there.

The hypotheses occur in the remaining other-point-eight P3/H5 active-(1,2) form. The statement does not exclude that form or change the global rank interval 18–19. It preserves arbitrary physical lifts and all original repetitions.

Let C be the kernel of the five-column full A_H map. It has dimension two. The restricted H relation shows that both independent selected B_H radical evaluation rows belong to C. They therefore equal the whole C. Every selected B_H restriction is nonzero, so C has full coordinate support. Every original full A_H is nonzero, so C contains no unit vector. These are statements about the original five slots, not a normalization of the physical three-space or selected plane.

Choose an abstract basis of this two-dimensional coefficient code. Its five nonzero column types lie among the three nonzero vectors of F2². Up to their counts, full support and absence of a unit codeword permit only (3,2,0), (3,1,1) and (2,2,1). The complete finite code cover checks every one of the 155 two-dimensional subspaces of F2⁵, retaining every coordinate order.

In type (3,2,0), the indicator of the two-column type class is a relation in C. The two corresponding original full A columns are equal, and their original selected B radical restrictions coincide and are nonzero. Apply the exact full identity

`a tensor b1 tensor c1 + a tensor b2 tensor c2`

`= a tensor b1 tensor (c1+c2) + a tensor (b1+b2) tensor c2`.

The second new selected B factor annihilates the original radical W; the first retains the old nonzero restriction. Replacing these two whole original terms preserves the full tensor and uses at most two terms, while selected radical live count drops from thirteen to at most twelve. This contradicts the earlier actual SEM12 completion exclusion. Zero new factors only decrease the count further. Thus type (3,2,0) is impossible.

The remaining two shapes give the stated word weights. For a weight-four codeword, no other nonzero word is supported in its four slots: each other word uses the one omitted coordinate. Hence the restricted four-column A_H kernel has dimension one, and the four full active first columns have rank three. They span the original full S, as claimed. All five full coordinates stay otherwise free.

The immutable verifier records every full-support, no-unit code with its original coordinate order, the exact two-slot absorption witness for each excluded code, and every weight-four first-span calculation for each retained code. It checks the full scalar identity in all 32 assignments, without a Boolean polynomial premise. Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Independent review, root replay and actual Lean composition remain separate gates. No solver, proof history or extension-field assertion is used.
