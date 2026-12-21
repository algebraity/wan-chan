# Independent review of the low-weight direction certificates

The generic character-moment proof and all three exact rational
certificates are sound under the stated premises. The bounds are at
least4 directions of weights4–6, at least12 of weights5–6 if the
minimum is5, and at least16 of weight6 if the minimum is6. This alone
does not exclude rank18; formal Lean composition remains pending.

The nonzero-factor premise follows from the certified global lower18
for an18-term decomposition, including the trace-mode output conversion.
The selected family evaluation map is injective because a vector in
its kernel would give a zero actual contraction, while every nonzero
direction has contraction rank at least4. Thus its image has dimension8
and all256 domain elements give distinct words. The proof does not
require distinct columns.

For each j the Krawtchouk expression is the coefficient of z^j in
`product_t (1+(-1)^f_t(x) z)`. Expanding by subsets makes its full-domain
sum256 times the number of j-subsets whose factor sum is zero. This
is nonnegative. At j=1 no singleton factor is zero, so the moment is
exactly zero. There is no unjustified dual-distance condition on j>=2.

The polynomial pointwise bounds apply only at weights at least d.
The zero input contributes exactly P_d(0), while the other255 inputs
contribute at most the number L_d of counted short words. The character
sum gives a lower bound256*mu_total, since all higher-moment coefficients
are nonnegative and the first moment vanishes. The direction of both
inequalities is therefore correct:

`P_d(0)+L_d >= sum_x P_d(w(x)) >= 256*mu_total`.

The rational lower bounds256/77,12,46/3 round upwards to4,12,16.
If the minimum were7, the d=6 hypotheses still hold but its counted
short-word set is empty, contradicting the third bound.

An independent arithmetic replay reconstructed Krawtchouk values as
the coefficients of `(1-z)^i(1+z)^(18-i)` by multiplying eighteen
linear polynomials, without calling the supplied binomial formula.
It matched all nineteen stored values of each polynomial, checked
every nonnegative coefficient and every required pointwise bound,
and reproduced the three exact rational and integer consequences.
The displayed integer-scaled d=6 polynomial also matches the stored
rational coefficients.

These are binary-domain statements. The passage from directions to
codewords and the character pairing cannot be transferred to arbitrary
extension-field decompositions. Any additional geometric point floor
used to identify where the short words lie needs its own proved premise.
