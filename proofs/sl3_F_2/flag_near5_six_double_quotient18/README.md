# A short double-quotient proof excludes FLAG (5,6,5)

A full ordinary binary decomposition of the actual `sl3` trace tensor with at most eighteen terms cannot have FLAG profile `(5,6,5)` in any mode order. This alternative proof keeps the complete small five-dimensional matrix-space classification and replaces the previous 57,071-list separator leaf by two elementary quotient dimension bounds.

The [earlier complete static cover](../flag_near5_six_obstruction18/README.md) remains frozen as independent corroboration. This result does not exclude all near-five profiles or increase the bare centralizer restriction rank thirteen. Global rank stays 18–19. Independent/formal review and production composition are separate pending work.

## 1. The complete seven-slot reduction

Use the near-five normal form and the initial reduction from the earlier proof. In modes A,B,C the x weights are five,six,five. B's W-live set J has thirteen slots, its x-active subset K has six, and R=J minus K has seven. The five slots I outside J carry the common A,C x-active frame; they vanish in every two-W restriction.

On K the A,C restrictions to `U=W/<x>` are zero or one nonzero line alpha and gamma, respectively. Both line ranks are one by the rank-four contraction defect and the opposite fourteen-live floors. Every B restriction on R is nonzero. The actual U-cube tensor is zero and each projected pair space contains `S=Alt3` in the same common coordinates.

The B restrictions on R span U's three dimensions: otherwise evaluation at a nonzero annihilator would make the required alternating pair-space image lie in one A line, contradicting its rank-two image. Hence the augmented AC map consisting of the seven R products and `e=alpha tensor gamma` has three independent kernel rows and rank at most five. It contains S and is rank-one spanned, so has rank exactly five.

The complete small binary classifier of rank-one-spanned five-dimensional spaces containing S gives six rank-one types `a tensor(a+m)`, for `a!=0,m`, with one nonzero m. Their only relation is their all-six sum zero, and every five are independent. Since e is one of the six types, `gamma=alpha+m`, so **alpha and gamma are distinct**.

The augmented map cannot contain just five of these types. They would be independent. Each of the four non-e groups would then have zero B sum and, with nonzero B restrictions, require at least two R slots. Eight cannot fit in seven. Thus all six types are present. In the grouped zero-tensor equation, the B sums of the five non-e groups all equal one common h, because the six types have only their all-ones relation. The e coefficient is unrestricted, receiving the aggregated K contribution as well as any R e slots. If h were zero, each of the five non-e groups would need at least two R slots, again impossible. Therefore **h is nonzero**.

This reduction covers zero AC products on R, arbitrary repeated group factors, arbitrary K coefficients and every full extension outside W. There are exactly five mandatory non-e groups and only two further R slots. It makes no independent coordinate normalization in the three physical modes.

## 2. Project AB modulo both alpha and h

Project A's U covector space modulo its alpha line, and B's U covector space modulo the h line. This kills every K AB product, since its A factor is on alpha.

Consider a non-e R group of size n. Its A covector is fixed, because nonzero binary rank-one products have unique individually specified nonzero factors. The group's B covectors have sum h, so their projections modulo h sum to zero. Their span has dimension at most n-1. The AB products from this group therefore span at most n-1 dimensions after both projections, including the possibility that their projected A factor is zero.

Every e group on R also disappears because its A factor is alpha. A zero AC slot contributes at most one dimension to the projected AB span, even when C is zero and A is arbitrary. Let n_0 be the number of zero AC slots and n_e the number of R e slots. Summing over the five mandatory groups yields

`projected AB span dimension <= sum_(five groups)(n_i-1)+n_0`

`= 7-5-n_e <=2`.

This is a subspace dimension bound, not a rank-one count inferred from an omitted search. No zero AC type has been discarded.

## 3. The alternating double quotient forces h=alpha

For nonzero covector lines a,b in a common three-dimensional binary space, the image of S in

`(U/<a>) tensor (U/<b>)`

has dimension three when a and b differ, and dimension one when they agree.

For distinct lines choose a common basis with a=e1,b=e2. A simultaneous congruence preserves the alternating space. The three alternating generators project to three separate two-by-two matrix units, so remain independent. For equal lines a=b=e1, the first two generators vanish and the remaining alternating two-by-two matrix spans a line. The forty-nine literal line-pair instances are checked in `data.json`; the dimension claim is elementary coordinate algebra, not a new tensor-rank lower bound.

The projected actual AB space must contain this image. Its dimension is at most two by the preceding group bound. The dimension-three alternative is impossible. Thus h=alpha.

## 4. Repeat the quotient for BC

Project C modulo gamma and B modulo h. Again K dies, e dies, the five non-e groups have fixed C factors and B sum h, and each zero AC slot contributes at most one dimension. The projected BC span likewise has dimension at most two. Alternating double-quotient dimension forces h=gamma.

We have alpha=h=gamma, contrary to the distinct opposite lines proved in the five-dimensional classifier. This contradiction excludes `(5,6,5)` without enumerating the 57,071 projected lists or checking their individual separators.

## Exact finite supports and limits

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_near5_six_double_quotient18/verify.py`.

The verifier reconstructs all 651 quadratic-image two-planes, the seven positive six-point matrix spaces and their unique relation, all forty-nine double-quotient dimensions, and all twenty-eight possible seven-slot count patterns. It pins the previous normal-form and rank-five dependencies. It invokes no solver and does not rewrite the previous long proof or its certificates.

The matrix-space classification and factor uniqueness used here are binary. Field-generic portions of the quotient argument are not asserted to lift that classifier or the full sl3 lower bound. Zero and repeated original factors remain permitted, and no global minimum-six hypothesis or rank-nineteen conclusion is made.

Frozen data SHA-256: `00d9d517c8058a7f98eff97da646364157927e44ce9b074a0751b0ccf5d48eb2`.
Final verifier SHA-256: `0cf184fbe88b32c8a3bc539cd412d38a76811df12fc34f2d160b5592e2fa8113`.
