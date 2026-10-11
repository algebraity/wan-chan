# Canonical socle term and zero top coefficients in every tail first form

**Status:** Complete analytical existence-normalization proof; pending Agent 3 kernel and exact literal approval. This is a new result and does not alter the frozen selected-term normalization artifacts. It is not a necessary condition on every labeled original solution.

Let A=F_2[x]/(x^6), in its actual monomial basis, and suppose an ordinary exact length13 formula exists, with independent first/second scalar covectors alpha_s,beta_s and actual output coefficient vectors c_s. The approved [unit first-form normalizer](../unit_first_form_normalization/proof.md) supplies another exact formula whose selected index0 first form is

alpha_0(a)=a_5.

Let H5=span(1,x,x²,x³,x⁴). Term0 vanishes on H5, so the twelve tail terms already compute multiplication H5×A→A exactly. No lower bound for H5 is assumed.

## Replacing the entire socle slice

Define a new length13 formula as follows. At index0 set

(alpha'_0,beta'_0,c'_0)=(top-coefficient,constant-coefficient,x⁵),

whose binary masks are(32,1,32). For every tail index s=1,...,12 retain beta_s and c_s, and replace alpha_s by

alpha'_s(a)=alpha_s(a_0+a_1 x+...+a_4 x⁴).

Equivalently, keep its five lower coefficients and set its coefficient at x⁵ to zero. On H5 these forms equal the original tail forms. At x⁵ every new tail first form vanishes.

This new formula computes the actual product on all of A. Indeed write a=h+a_5 x⁵ with h∈H5. In the truncated quotient,

x⁵ b=b_0 x⁵,

because x⁵ x^j=0 for j≥1. Therefore

ab=hb+a_5 b_0 x⁵.

The new twelve tail terms compute hb by the original H5 equations, and the new canonical index0 term computes a_5 b_0 x⁵. This verifies the formula for arbitrary a,b, not only a restricted tensor.

The same conclusion follows entrywise. For first basis indices i≤4, the new index0 term is zero and the new tail coefficients equal the original ones, so each of the36 right/output coefficient equations at that i is preserved. At i=5 only the canonical index0 term contributes, giving[j=0][k=5]. This equals the genuine target[5+j=k] on indices0,...,5. Every one of the216 target coefficients is consequently correct. The previous index0 second/output vectors may be replaced without assuming that they originally had these canonical values.

## Repeating the whole-tail sorting

Clearing the top bit may change the order of the unsigned first masks, so sort the twelve whole tail triples again. Index0 is fixed. Permuting complete triples leaves each coefficient sum unchanged, since it merely permutes its summands. The resulting first masks remain below32: every tail first form had top coefficient zero, and sorting changes only positions, not any term's entries.

More generally, sorting whole tail triples preserves any predicate p(alpha,beta,c) satisfied by every original tail triple. The sorted tail list is a permutation of the original list, so every sorted member is an original member. This generic property supplies the formal bridge for the zero-top predicate without changing the existing frozen sorting source.

Thus every hypothetical ordinary length13 formula has a new exact formula satisfying

alpha_0=32, beta_0=1, c_0=32,
alpha_s<32 for all s=1,...,12,
alpha_1≤alpha_2≤...≤alpha_12.

No equality between first and second factors is imposed. Zero and repeated tail terms remain permitted. The construction replaces the slice and changes labeled primary values; it does not claim that all original decompositions already have this shape.

## Exact new unit-literal packet

The existing normalizer already fixes all six first bits of index0 to mask32 and its second constant bit to1. The new conditions require

- the five other second bits at index0 to be0;
- the output at index0 to have five lower bits0 and top bit1;
- the top first bit of each of the twelve tail terms to be0.

These are5+6+12=23 new unit clauses and no new auxiliary variables. Mask32 for the canonical output satisfies the existing nonzero-output clause. Repeated sorting provides fresh extensions for the existing eleven tail comparators.

Any previous necessary tensor constraint, including the approved [coupled low-degree support bound](../local_factor_restriction/proof.md) and monomial weights, still holds because the resulting field formula is exact. The twelve coupled flags can be assigned to its new low-four-bit predicates, and comparator auxiliaries can be assigned for the newly sorted masks. Hence the old and new packets together preserve existence once each exact Boolean bridge is approved.

This is an existence-normalization packet. It may be used to restrict the continuing search only after Agent3 proves a closed theorem supplying an actual coefficient solution and satisfying extensions for the previously applied normalizer, comparator and coupled packet along with these23 literals. The root solver owns literal numbering and application. No new solver process or change to frozen packet sources is needed for this analytic proof.
