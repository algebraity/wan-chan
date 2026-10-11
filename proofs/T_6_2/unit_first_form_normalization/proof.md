# Normalize one active first form to the top coefficient in T_6(2)

**Status:** Approved in Lean, including the genuine quotient isotopy, selected alpha/second-bit/nonzero-output conditions, whole-term reindexing, suffix-only sorting, and the exact Boolean comparator packet. See [semantic verification](../../../lean/T_6_2/unit_first_form_normalization/semantics.md), [closed packet theorem](../../../lean/T_6_2/unit_first_form_normalization/Normalization.lean), and the [checked audit](../../../lean/T_6_2/unit_first_form_normalization/verification.json). The Python table checks corroborate the kernel proof; they are not its premises.

Let A=F_2[x]/(x^6), with the ordered monomial basis, and let lambda(a) be the coefficient of x^5. Every ordinary multiplication formula with at least one term can be carried by an actual algebra isotopy and a whole-summand permutation to a same-length formula whose first input form at the first term is lambda, that is, mask 32. Its selected second form takes value one at 1, and its selected output is nonzero. The two input families remain independent.

## Select an active term

The actual product x^5*1=x^5 has top coefficient one. Thus the ordinary coefficient identity at i=5,j=0,k=5 is

sum_s alpha_s(x^5) beta_s(1) lambda(c_s)=1.

At least one summand has product one, so its three values are each one: h(x^5)=1, beta(1)=1, and lambda(c)=1. This also proves a zero-term multiplication formula cannot exist. A whole-summand permutation moves the selected term first, preserving every coefficient sum. No minimality or nonzero assumption on the other terms is needed.

## Nondegenerate top-coefficient pairing and units

For any covector with mask h, put z_i=h_(5-i). Then

h(a)=sum_i h_i a_i=lambda(z*a),

because the top coefficient of a truncated product is sum_(i+j=5) z_i a_j. This also proves the pairing nondegenerate: if z is nonzero, take a monomial complementary to any nonzero coefficient of z to detect it. For the selected h, the constant coefficient z_0=h_5 is one. Thus z=1+n with n in the ideal (x), and n^6=0. The finite geometric series u=1+n+n^2+...+n^5 satisfies zu=uz=1, so z is a unit and u is its inverse.

Precompose every first covector by multiplication by u, leave every second covector unchanged, and multiply every output vector by z. If the original formula represents multiplication, the new formula at (a,b) gives

z * [(u*a)*b] = (z*u)*(a*b) = a*b.

The selected first form becomes h(u*a)=lambda(z*u*a)=lambda(a). The selected beta is unchanged, hence beta(1)=1. Its original output c is nonzero because lambda(c)=1; its transformed output z*c is nonzero because multiplication by the unit z is invertible. We do not claim that lambda(z*c) remains one. This is an identity in the actual truncated algebra, with no arbitrary change of target tensor. The transformation is invertible, preserves the term count, and applies to unrestricted ordinary decompositions.

## Exact finite normalization table

Masks use coefficient bit i for x^i. The following exhaustive table covers all 32 possible selected masks h with top bit one. The last column is u=z^-1; the output compensation is z.

| h | z, reverse of h | u |
|---|---|---|
| 32 | 1 | 1 |
| 33 | 33 | 33 |
| 34 | 17 | 17 |
| 35 | 49 | 49 |
| 36 | 9 | 9 |
| 37 | 41 | 41 |
| 38 | 25 | 25 |
| 39 | 57 | 57 |
| 40 | 5 | 21 |
| 41 | 37 | 53 |
| 42 | 21 | 5 |
| 43 | 53 | 37 |
| 44 | 13 | 29 |
| 45 | 45 | 61 |
| 46 | 29 | 13 |
| 47 | 61 | 45 |
| 48 | 3 | 63 |
| 49 | 35 | 31 |
| 50 | 19 | 47 |
| 51 | 51 | 15 |
| 52 | 11 | 23 |
| 53 | 43 | 55 |
| 54 | 27 | 7 |
| 55 | 59 | 39 |
| 56 | 7 | 27 |
| 57 | 39 | 59 |
| 58 | 23 | 11 |
| 59 | 55 | 43 |
| 60 | 15 | 51 |
| 61 | 47 | 19 |
| 62 | 31 | 35 |
| 63 | 63 | 3 |

[table.json](table.json) records exactly these masks. The accompanying verifier checks both inverse products, h(u*a)=lambda(a) for all 64 inputs, and z*((u*a)*b)=a*b for all 4096 input pairs for every row. Its arithmetic performs ordinary binary polynomial multiplication followed by deletion of all bits of degree at least six; there is no cyclic reduction.

## Exact symmetry-breaking scope

The result is an existence normalization selecting one summand, not a necessary condition on every labeled solution. After fixing the selected term first with alpha_0=32, only the remaining summands may be freely sorted. Combining this fixed first term with global ascending first-mask sorting is not justified: other first masks may be below 32. Any additional clauses such as nonzero factors or distinctness require their own encoding-completeness proof. The two input forms are never assumed equal.

## Sorting exactly the twelve unselected terms

For a length-thirteen formula put the selected whole triple at index 0 as above. Encode every other first covector by its unique six-bit integer mask. The twelve masks have a total order, so there is a permutation of indices 1,...,12 making them nondecreasing. Apply that same permutation to the full triples (first form, second form, output), leaving index 0 fixed. For every tensor coordinate (i,j,k), the sum of the twelve products alpha_s(i) beta_s(j) c_s(k) is invariant under this permutation: a permutation merely reorders a finite sum. The selected term is unchanged. Thus the resulting ordinary formula still computes the actual multiplication and retains alpha_0=32, beta_0(1)=1 and c_0!=0, while alpha_1<=...<=alpha_12. Repeated first masks are allowed; nothing sorts or identifies the second forms or outputs independently.

This proves the precise existential completeness of the proposed selected-term and suffix-order constraints for every ordinary length-thirteen solution. It does not constrain the relative order of alpha_0 and any other first mask.
