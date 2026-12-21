# Formal two-radical minimality core with original factors retained

The generic Lean theorem
`Decomp.two_zero_slices_force_common_single_slot` captures the complete
ordinary minimality and absorption core of this analytic proof. It has no
sl3, SEM, FLAG or finite-catalogue premise. Let D be any ordinary binary
tensor expression with r original terms. Assume its tensor rank is at least
r−1, its contraction at middle input x is zero, and its contraction at third
input z is zero. Suppose both original evaluation words B(x) and C(z) are
nonzero. The conclusion is that both words have the same unique support
slot k and the original first factor A_k is zero. All original full factors,
including projected zeros and repetitions, are retained in the statement.

Write h_t=B_t(x). The zero middle contraction is the exact full relation
`sum h_t A_t tensor C_t=0`. Choose an original k with h_k=1. The explicit
`absorbMiddle` construction indexes every original remaining slot through
the actual finite set excluding k. It leaves A_t and C_t unchanged and
replaces only B_t by B_t+h_t B_k. `absorbMiddle_eval` proves equality of the
entire original tensor, coordinate by coordinate. No equality between this
modified B_t and its original value is inferred.

The new expression has exactly r−1 terms and represents the original tensor
whose rank is at least r−1. The previously verified generic minimality lemma
therefore makes its full AB and AC pair-product families linearly independent.
The original tensor still has zero third contraction at z. In a minimal
expression, linear independence makes each original retained C_t(z) zero.
Since the original word C(z) is nonzero, its only remaining nonzero entry
is at the removed original slot k. Returning to the original full zero third
contraction gives A_k tensor B_k=0. But B_k(x)=1, so B_k is nonzero and hence
A_k=0.

The original h relation now has a zero k contribution. On the r−1 retained
slots it is a relation among the independent full AC pair products of the
absorbed expression. Every retained coefficient h_t is therefore zero. Both
original words are exactly the same unit word, and the original A_k is zero.
This avoids a separate unverified pair-kernel dimension calculation.

For the analytic P3/H4 argument, the intended instantiation has r=9, first
coordinates on the actual physical two-plane T, and original full middle
and third factors. The actual pencil rank lower bound eight supplies r−1.
Its two actual radical inclusions supply the zero slices at x and v. The
reviewed full coefficient witness supplies nonzero C_G(v), and the actual
full B_G span supplies nonzero B_G(x). The generic conclusion is exactly
the original B_G(x) unit word and original zero first restriction needed by
the final full selected point-weight contradiction.

The geometric embedding of that actual nine-term pencil, its actual rank
bound, the coefficient witness and the final full eighteen-term point
contradiction have not yet been composed with this theorem in Lean. The
formal result is the complete generic minimality core. It does not itself
claim the entire actual P3/H4 scoped exclusion, a production admission or a
global rank bound.

The three-module reproducer freshly rebuilds MinimalPairs, ZeroSlices and
Absorption in an isolated library. Every public gate has exactly the standard
three axioms, with no native premise. The binary scalar zero-or-one step is
explicit; no extension-field formalization is claimed.
