# Closed T₆ hyperplane support bounds in the normalized T₇ residual

This proof applies to unrestricted ordinary formulas with independent
first and second factors. It uses the closed T₆ support theorem
[KerA2.ker_a2_support_at_least_thirteen](../../../lean/T_6_2/ker_a2_lower_bound/Induction.lean),
not the external refutation of thirteen-slot T₆ formulas.

For any exact length-\(r\) ordinary T₆ formula, and for each
\(h\in\{4,5,6,7\}\), at least thirteen first masks lie outside
\(\{0,h\}\), and at least thirteen second masks lie outside \(\{0,h\}\).
For each \(q\in\{8,24,40,56\}\), at least thirteen output masks lie
outside \(\{0,q\}\). Masks in this paragraph have six actual bits.
The counts hold for every length, including zero or repeated factors;
an impossible small length is excluded by the conclusion itself.

## Unit transports of the actual kernel-support theorem

Write \(B=\mathbb F_2[x]/(x^6)\), and let
\(S=\operatorname{span}(1,x,x^3,x^4,x^5)=\ker(a_2)\).
The closed theorem says that at least thirteen first forms of every exact
ordinary B formula restrict nontrivially to \(S\). A first mask is zero on
\(S\) exactly when it is zero or four: its only possibly nonzero
coefficient is the one at \(x^2\).

For the four six-bit covectors \(h\), use these actual unit masks \(u\)
and their inverses \(z\):

| Covector \(h\) | Unit \(u\) | Inverse \(z\) | Covector \(h\circ L_u\) |
| --- | --- | --- | --- |
| 4 | 1 | 1 | 4 |
| 5 | 5 | 21 | 4 |
| 6 | 7 | 27 | 4 |
| 7 | 3 | 63 | 4 |

The identities \(uz=1\) are actual products modulo \(x^6\). For example,
\((1+x^2)(1+x^2+x^4)=1\),
\((1+x+x^2)(1+x+x^3+x^4)=1\), and
\((1+x)(1+x+\cdots+x^5)=1\) in B.
The covector identities follow by evaluating
\(h(ux^i)\) for the six monomials. The existing checked
[bad_normalizes and unit-transport identities](../../../lean/T_6_2/ker_a2_exclusion_packet/Exclusions.lean)
use precisely the corresponding normalizer indices \(0,10,22,31\);
the unit and inverse arrays are defined in
[Unit.lean](../../../lean/T_6_2/unit_first_form_normalization/Unit.lean).

Transform a whole ordinary B formula by replacing each first form
\(\alpha_s\) with \(\alpha_s\circ L_u\), and each output \(c_s\) with
\(zc_s\). The second factors are unchanged. Exactness follows from

\[
\sum_s\alpha_s(ua)\beta_s(b)zc_s=z((ua)b)=ab.
\]

This is an ordinary isotopy, not a requirement that the original
formula already has a preferred term or form. The pullback
\(\alpha\mapsto\alpha\circ L_u\) is a linear bijection, sends zero to
zero and sends \(h\) to four. Consequently its inverse image of
\(\{0,4\}\) is exactly \(\{0,h\}\).
Apply the closed support theorem to this transformed exact formula.
Its active-on-S count is therefore the number of original first masks
outside \(\{0,h\}\), proving the first conclusion.
Swapping the two independent input families, which preserves ordinary
coefficient exactness by commutativity, proves the second conclusion.

## The actual output-to-input coefficient symmetry

For six-bit vectors let \(\rho\) reverse the six coordinates:
\((\rho c)_i=c_{5-i}\). The genuine T₆ tensor satisfies

\[
T_6(5-k,j,5-i)=T_6(i,j,k)
\]

on all actual indices. In fact both sides assert the same integer
equality \(i+j=k\). Therefore an exact coefficient formula
\((\alpha_s,\beta_s,c_s)\) becomes another exact ordinary formula with
first factors \(\rho c_s\), second factors \(\beta_s\), and outputs
\(\rho\alpha_s\).
This is the closed
[MonomialWeights.coefficient_flip](../../../lean/T_6_2/monomial_slot_weights/Weights.lean).
It places no relation on the two original independent factor families.

The reversed masks of \(4,5,6,7\) are respectively \(8,40,24,56\).
Applying the first-factor support conclusion to the flipped formula
therefore proves the stated output counts outside \(\{0,q\}\).

## The actual fifteen-tail T₇ consequences

Take the same final formula from
[bilateral normalization](../bilateral_socle_normalization/proof.md).
Its fifteen tails compute the actual residual tensor
\(R(i,j,k)=[i+j=k]\) with \(0\le i,j<6,\ 0\le k<7\).
Dropping output coordinate six gives a genuine T₆ ordinary formula
of length fifteen, with the same two input families.
The tail inputs are nonzero and their top, seventh coordinates vanish.

For each \(h\in\{4,5,6,7\}\), at least thirteen first masks are outside
\(\{0,h\}\). Since zero first masks are already absent, at most two
tail first masks equal \(h\). Independently, at most two tail second
masks equal \(h\). These are multiplicity bounds, not an exclusion
of all four masks.

For each \(q\in\{8,24,40,56\}\), at most two tail outputs have low-six
projection in \(\{0,q\}\). In terms of the actual seven-bit outputs,
that forbidden group is

\[
\{0,\ q,\ 64,\ 64+q\}.
\]

Zero outputs remain permitted. Unlike the input bounds, the output
group counts zero and pure-socle outputs together with the indicated
two nonzero projections.

The same support argument can also be applied to the shifted T₆
projection in
[shifted_T6_support](../shifted_T6_support/proof.md).
For a left shifted first mask, six-bit restriction is the original
seven-bit first mask shifted right by one. Canonical slot zero is
the mask 32 after this shift, which lies outside every \(\{0,h\}\);
canonical slot one becomes zero. Thus at least twelve of the fifteen
tails have their shifted first mask outside \(\{0,h\}\).
For tails, the original top bit is zero and the original mask is
nonzero, so the complementary mask group is exactly

\[
\{1,\ 2h,\ 2h+1\}.
\]

At most three first tail masks lie in each of these four groups.
The mirrored shifted projection gives the identical group caps for
the second family. No relation between the capped first and second
index sets is asserted.

## Direct clauses and a common-formula extension

For an actual six-bit word \(a\), write
\(\operatorname{differentWord}(a,h)\) for the disjunction of its six
coordinate inequalities to \(h\). It is true exactly when \(a\ne h\).
For each three-element set of tails, require the disjunction of their
three differentWord clauses. These clauses hold exactly when no
three tails have mask \(h\). Each fixed \(h\) needs
\(\binom{15}{3}=455\) clauses of eighteen literals, without fresh
variables. The four masks together need 1,820 clauses per input
family, or 3,640 for both.
This exact encoding uses the nonzero-input normalization to turn the
outside-\(\{0,h\}\) support bound into the singleton multiplicity cap.

The output group support has particularly small parity predicates.
On the six low output bits \(w_0,\ldots,w_5\), define

\[
\begin{aligned}
p_8&=w_0\lor w_1\lor w_2\lor w_4\lor w_5,\\
p_{24}&=w_0\lor w_1\lor w_2\lor w_5\lor(w_3\mathbin{\oplus}w_4),\\
p_{40}&=w_0\lor w_1\lor w_2\lor w_4\lor(w_3\mathbin{\oplus}w_5),\\
p_{56}&=w_0\lor w_1\lor w_2\lor
             (w_3\mathbin{\oplus}w_4)\lor(w_3\mathbin{\oplus}w_5).
\end{aligned}
\]

Each \(p_q\) is false exactly on \(\{0,q\}\): all outside-group
coordinates must be zero and all the displayed group coordinates
must agree. Reuse one exact XOR state for \(w_3\oplus w_4\) and one
for \(w_3\oplus w_5\) per tail. Their standard four-clause definitions
need thirty states and 120 clauses. Require the positive disjunction
of the actual \(p_q\) constituents on each three-element tail subset,
for all four q values. This gives 1,820 further clauses and proves
the output-group bounds with a total of thirty new states and
1,940 clauses. Exact reuse of earlier XOR states requires a separate
identity and literal binding; these counts describe a fresh-state
implementation.

For the shifted \(h=4\) input bound no parity state is needed:
the shifted first mask lies outside \(\{0,4\}\) exactly when one of
its original bits \(1,2,4,5\) is true. At least twelve such tails is
the positive disjunction of these bits on every four-element tail
subset. This is 1,365 clauses of sixteen literals and zero variables,
and the second family has the same encoding.

All these bounds concern the same fixed final residual formula.
The unit transports and coefficient flip are proof devices; they
do not replace the normalized formula used by the clauses.
Their only contribution is a necessary support count on its actual
coordinates. Exact XOR states are assigned from those unchanged
coordinates. As usual, if an earlier bilateral normalization changed
the original primary labels, coefficient and comparator states
are rebuilt from that final formula. Finite field/mask meanings,
support cardinalities, parity definitions and allocated literals
must be formalized and authenticated before use.
