# Two middle-ten first-code obstructions from rank-one minors

This package excludes representatives **3 and 27** in the independently reviewed complete [middle-ten first-code cover](../flag_minimal_live13_middle_ten_codes18/README.md). It is a fixed-first-family, necessary-completion obstruction over **F2**. It neither excludes all middle-ten cases nor changes the certified global interval 18–19. In particular, a prior solver timeout for representative 27 remains a timeout of that run; the separate algebraic certificate here supplies the new conditional obstruction.

The proof retains every coordinate of both opposite factor families. It uses no inverse, simultaneous factor normalization, chosen frame or fixed extension outside the FLAG radical. The finite polynomial identities explicitly use `lambda^2=lambda`; this package asserts no extension-field consequence.

## Exact hypotheses and orientation cover

Normalize the selected thirteen-live family to the first mode at FLAG input x=1, with `W=[1,2,32,64]`. The thirteen live first restrictions are the fixed list of representative 3 or 27 from the cover. Both opposite families on these slots annihilate x. They therefore have arbitrary seven-bit covectors on `Q=[2,4,8,16,32,64,128]`. They must reproduce all 196 coefficients of `tau(W,Q,Q)`.

For each nonzero y in W, compare the weight of the fixed first list at y with the actual contraction rank. At a tight slice, both active opposite families annihilate the entire actual radical. At a slice of weight one above rank, at least one active opposite family annihilates that radical. This follows from the usual near-slice Sylvester argument: a rank-d sum of d+1 rank-one terms cannot have both factor spans of dimension d+1. If one span has dimension at most d, it equals the contraction image, and its columns annihilate the radical. Zero columns and repeated factors cause no exception.

Choose one of the two valid annihilating modes for each near slice. Representative 3 has no near slices and one orientation. Representative 27 has six near slices and exactly 64 binary choices. For each choice, collect all required annihilated input vectors separately for every slot and mode, including x. Their annihilators are the complete allowed domains `D_t,E_t`; the verifier reconstructs these domains. Any genuine completion belongs to at least one orientation. No orientation is presumed sufficient.

For representative 27, 50 orientations already violate necessary opposite-family inside point/live capacities. Each opposite family has at least eleven nonzero restrictions to W/<x>. The common five-slot outside block has an arbitrary common covector `(1,ell)` on W, with ell one of all eight three-bit covectors. The necessary inside floors are those in the [completion-query proof](../flag_minimal_live13_ten_completion_query18/README.md): 6 at the two FLAG/FLAG pairs, 7 at the regular/regular pair, and 5 or 7 at mixed pairs according to ell. For each rejected orientation, one mode has fewer than eleven slots that could project nontrivially, or every one of the eight ell values has a point whose maximum possible inside weight is below its required floor. The maximum at a point is simply the number of slot domains containing some covector with evaluation one there. These upper bounds hold independently of the coefficient equations and product choices. Data supplies a literal failed condition for every ell; it does not infer a contradiction from an absence of a search result.

Four further representative-27 orientations have a 196-bit separating functional: it annihilates every allowed arbitrary-slot-matrix generator and has value one on the target. The remaining ten orientations, and representative 3's single orientation, are excluded by the polynomial proof below.

## Full affine preimage, with no lost factor choices

Choose the displayed bases of D_t and E_t. Every actual product matrix belongs to `D_t tensor E_t`; initially allow an arbitrary matrix there. Its coordinates are independent variables `m_(t,i,j)`. The map

`m -> sum_t q_t tensor M_t`

is linear into the 196 target coefficients. The checker reconstructs every generator and every original equation.

Data gives reduced pivot equations with explicit XOR certificates in the original 196 equations. Each pivot occurs with coefficient one in its own equation and zero in the other pivot equations. The remaining coordinates are free. Substituting the resulting affine expressions satisfies every original equation identically, which is checked. Conversely, every solution of the original system satisfies the certified pivot equations, so its pivot coordinates equal these expressions in its own free coordinates. Thus the displayed affine parametrization covers **every** allowed matrix preimage, not just a particular solution or a subspace of the kernel. Unit free-coordinate coverage is checked explicitly.

Transforming those matrix coordinates back to seven-by-seven slot entries gives affine linear polynomials in the current free parameters. Every genuine product matrix has all its 2-by-2 minors zero. This includes a zero slot; the proof imposes no extra nonzero or rank-exactly-one constraint.

## Exact minor XORs and successive linear consequences

For each slot and each pair of rows and columns, form its determinant polynomial over F2. Squares are reduced by `lambda_i^2=lambda_i`, so every polynomial has a constant, linear terms and distinct-variable quadratic terms. This Boolean reduction is valid because the free parameters of any actual F2 solution are bits.

In each round, data lists linear consequences together with masks selecting distinct minors. The verifier independently rebuilds all 5,733 minors and checks that the XOR of the selected polynomials is **exactly** the displayed affine linear polynomial, with every mixed term cancelled. Thus a genuine product solution must satisfy every displayed linear equation.

If no constant-one equation appears yet, the checker constructs the complete affine solution set of these linear consequences and substitutes it into all slot entries. This step preserves every possible product solution: the new pivot equations are certified XORs of the previously established linear consequences, and all equations are verified to vanish under the substitution. The next round rebuilds the minors of these substituted entries; it does not reuse a degree assumption after substitution.

A final selected XOR equals the constant polynomial one. If all slot matrices were products, every selected minor would vanish, giving 0=1. This is the contradiction. Representative 3 takes three rounds. The ten remaining representative-27 orientations take one to three rounds.

Combining the complete orientation split, the literal capacity failures, the linear separating functionals and these product-minor contradictions excludes both fixed first-code representatives. The actual automorphism/whole-term cover transports this result to their twelve first-code lists (eight in orbit 3 and four in orbit 27), with no independent opposite-mode change of coordinates.

## Replay and status

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_middle_ten_minor_obstruction18/verify.py`.

The checker invokes no solver and stores no proof history. The static XOR identities, full affine preimage cover and orientation coverage require independent review and formal composition before production use. Parent-owned SAT histories are separate evidence and are not premises of this proof.

Own replay passed in 1.201 seconds and the [independent review](INDEPENDENT_REVIEW.md) passed in 0.762 seconds. It independently reconstructs the domains, every affine converse and all 219 selected minor XOR identities. Data SHA256 is `bb023e39a2ad1757df9a36d31df5ef2d56ccd183f4a399f9dbd3e8b2ae9f3fce`; verifier SHA256 is `91a2945ce51d6f06e8c5b7242ca2ed83e259afef536db245f4301a6800988c36`. Formal composition remains pending.
