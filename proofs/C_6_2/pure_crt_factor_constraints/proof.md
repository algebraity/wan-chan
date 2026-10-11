# Verified permitted input masks in every ordinary length-eleven formula

**Status:** Approved in Lean for both independent input slots. The proof below follows the exact verified route: 46 direct subspace certificates, 690 invertible-minor bounds, and the binary linear-code obstruction. See [semantic verification](../../../lean/C_6_2/pure_crt_factor_constraints/semantics.md).

## Statement and direct finite data

Use the monomial basis of A=F_2[x]/(x^6+1), and encode a covector by its six-bit coefficient mask. In every ordinary length-eleven multiplication formula, every first input mask and every second input mask belongs to

[5,10,15,17,20,21,27,30,34,39,40,42,45,51,54,57,60,63].

The two input factors are independent. The theorem imposes no equality of factors or matching support within a summand.

The [direct certificate](direct_hyperplane_certificate.json) lists every one of the other 46 masks h, including zero. For each h it supplies four basis vectors b_0,...,b_3 lying in ker(h), a pattern index from the three profiles below, and fifteen explicit invertible minors of the actual multiplication matrices at the nonzero inputs sum_i a_i b_i. There are 690 nonzero-parameter certificates in total.

The formal proof checks that all 46 parameter embeddings are the displayed actual-field linear combinations, that every excluded h evaluates to zero on its entire family, and that every supplied minor is a submatrix of actual quotient multiplication and multiplies its inverse to the identity. These finite checks and the proved general minor-rank theorem establish all required lower bounds directly. The exhaustive excluded-mask list is the complement of the displayed allowed list among the 64 masks; no unit-transport or polynomial-gcd theorem is needed.

Each direct family has one of the following three rank lower profiles. The representative basis rows illustrate the same profiles; the complete direct certificate specifies the actual basis separately for every excluded h.

## Three small subspaces

For a four-bit parameter a, let v(a) be the XOR of the indicated six-bit
basis masks selected by its bits. Consider the following 4-dimensional
subspaces W of A, with rank lower bounds rho(a) in parameter order 0,...,15:

| Basis masks | rho(0),...,rho(15) |
|-------------|-------------------|
| [4,8,16,32] | [0,6,6,5,6,4,5,4,6,3,4,6,5,6,4,4] |
| [6,8,16,32] | [0,5,6,4,6,6,5,4,6,6,4,5,5,2,4,6] |
| [2,4,16,32] | [0,6,6,5,6,3,4,6,6,4,3,6,5,6,6,2] |

In each row the basis vectors are linearly independent, rho(0)=0, and the
other fifteen rho values sum to 74. For each nonzero parameter, the 6x6
multiplication matrix has entries

M_v[i,j] = bit(v,(i-j) mod 6).

Only the lower inequality is needed. The direct certificate supplies explicitly invertible minors of the actual matrices, including the binary inverses. Checking minor times inverse equals identity proves every required lower-rank bound through the verified general minor theorem. No polynomial-gcd rank formula or Gaussian-elimination specification is assumed.

## Restricted multiplication on each W requires at least 11 terms

Suppose there were an ordinary formula of length r<=10 for one of the certified bilinear restrictions. Its first input forms define a linear code

c:F_2^4 -> F_2^r.

The contraction argument gives w(a)=weight(c(a)) >= rho(a) for all a. Let t be
the number of its r coordinate forms that are nonzero on F_2^4. Every
nonzero linear form takes value 1 on exactly eight parameters, so

sum_{a=1}^{15} w(a) = 8t <= 80.

The rho sum of 74 implies t>=10; hence t=10 and the sum is exactly 80. Put
e(a)=w(a)-rho(a), a nonnegative integer. Its sum is 6.

The parity of a binary codeword's weight is a linear form: it is the sum of
all coordinate forms. Thus for some four-bit mask ell,

w(a) mod 2 = parity(a AND ell).

Consequently e(a) mod 2 is

eps_ell(a) = (rho(a) + parity(a AND ell)) mod 2.

The following complete table lists sum_a eps_ell(a) for ell=0,...,15:

| Basis masks | Sixteen parity-extra counts |
|-------------|----------------------------|
| [4,8,16,32] | [4,8,8,8,8,4,8,8,8,8,4,8,8,8,8,12] |
| [6,8,16,32] | [4,8,8,8,8,4,8,8,8,8,8,4,8,8,12,8] |
| [2,4,16,32] | [4,8,8,8,8,8,4,8,8,4,8,8,8,8,8,12] |

Because the total extra is 6, ell must be respectively one of [0,5,10],
[0,5,11], or [0,6,9]. Every permitted case has four odd extras. Therefore

w(a) = g(a) + 2 * indicator(a=j)

for one nonzero parameter j, where g(a)=rho(a)+eps_ell(a). This follows by
writing every nonnegative e(a) as its parity bit plus twice a nonnegative
integer; the latter integers have sum (6-4)/2=1.

For all nine permitted cases, direct addition gives the four identities

sum_{a: bit(a,i)=1} g(a) = 40,  for i=0,1,2,3.

For clarity, the odd-extra positions in the nine cases are:

| Basis | ell | Positions with eps=1 |
|-------|-----|----------------------|
| [4,8,16,32] | 0 | [3,6,9,12] |
| [4,8,16,32] | 5 | [1,4,11,14] |
| [4,8,16,32] | 10 | [2,7,8,13] |
| [6,8,16,32] | 0 | [1,6,11,12] |
| [6,8,16,32] | 5 | [3,4,9,14] |
| [6,8,16,32] | 11 | [2,5,8,15] |
| [2,4,16,32] | 0 | [3,5,10,12] |
| [2,4,16,32] | 6 | [2,4,11,13] |
| [2,4,16,32] | 9 | [1,7,8,14] |

Choose a set bit i of the nonzero parameter j. The corresponding halfspace
sum of w is 42. However the sum of a linear code's weights over the eight
parameters with bit i equal to 1 is divisible by 4. Indeed each code coordinate
contributes 0, 4, or 8 ones on this affine 3-dimensional halfspace: it is
constant 0, constant 1, or a nonconstant affine linear form. Summing its r
coordinate contributions proves divisibility by 4. Since 42 is not divisible
by 4, this is a contradiction. Therefore each restricted multiplication map
W x A -> A has ordinary rank at least 11.

## Deleting an excluded first factor

Suppose a first factor u_s in a length-eleven formula had excluded mask h. Restrict the first input to the directly certified family for h. Since that family lies in ker(h), the selected whole summand vanishes. The remaining ten summands would represent the restricted multiplication map, contradicting the binary-code obstruction just proved. This argument also covers h=0, whose certified family is a subspace of all of A. Thus every first mask belongs to the allowed list.

Actual field-valued covectors require no mask assumption: `masks_surjective` checks exhaustive six-bit coverage, and `chooseMask_correct` proves equality with the chosen actual coefficient vector. Commutativity of the target multiplication swaps the two independent input families, so the same proof excludes every disallowed second mask.

The precise formal statements are `Exclusion.first_forms_allowed` and `Exclusion.input_masks_allowed`. All rank, mask, code-bit, inactive-term, coefficient, and genuine quotient semantic links are checked; all axiom audits contain only standard Lean/mathlib axioms.

The descriptive CRT interpretation follows from the explicit checked coordinate change used in the final rank-twelve proof: the three masks [21,42,63] have only the two-dimensional-factor coordinates, and the other fifteen allowed masks have only the four-dimensional-factor coordinates. This interpretation is not required for the verified mask-exclusion theorem itself.
