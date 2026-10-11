# Pair support clauses in the second and output slots

**Status:** Complete analytic consequences of the approved full-formula
four-space support bounds and slot symmetries; pending Agent3 exact field
and Boolean approval. The output clauses need only the already approved
left canonical term. The second-slot simplification below also uses the
now approved bilateral normalization. No new packet is approved here.

The established full-formula theorem gives support at least12 for each
of S69=span(1,x,x³,x⁵), S70=span(1,x,x³+x⁴,x⁵), and
S71=span(1,x,x³,x⁴), in every arbitrary exact length13 ordinary formula.
Thus at most one full-formula first covector is inactive on each space.
The positions may repeat; independent scalar factors are retained.

## Output support via the exact Frobenius slot reversal

Given exact (alpha,beta,c), the already approved coefficient involution
gives another exact formula

alpha'_s(i)=c_s(5-i), beta'_s(j)=beta_s(j), c'_s(k)=alpha_s(5-k).

Its target equality is T(5-k,j,5-i)=T(i,j,k), where T(i,j,k)=[i+j=k].
Apply the three four-space support bounds to the actual first covectors
alpha'_s. On the original outputs define these predicates:

P69(c) = c5 OR c4 OR c2 OR c0,
P70(c) = c5 OR c4 OR (c2 XOR c1) OR c0,
P71(c) = c5 OR c4 OR c2 OR c1.

Here coefficients are Boolean values for the actual F2 field entries,
and OR means that at least one listed field value is nonzero. Each
predicate holds at at least12 of the13 output positions. Therefore for
any two distinct positions s,t each of the three disjunctions
P69(c_s) OR P69(c_t), P70(c_s) OR P70(c_t), and
P71(c_s) OR P71(c_t) is true.

In the currently approved left-canonical shape, c0=32, so all three
predicates are true at index0. It suffices to emit pairs of twelve tail
indices1,...,12. The two ordinary-OR predicates each yield66 positive
eight-literal clauses. For P70, use four Boolean choices e,f and the
ten-literal clause

c_s5 OR c_s4 OR c_s0 OR c_t5 OR c_t4 OR c_t0 OR
diff(c_s2,e) OR diff(c_s1,e) OR
diff(c_t2,f) OR diff(c_t1,f),

where diff(q,e) is q if e=0, and NOT q if e=1. The four clauses exclude
exactly simultaneous equal-bit pairs in (c_s2,c_s1) and (c_t2,c_t1)
when all six direct bits vanish, so their conjunction is exactly the
desired pair disjunction. This is the same finite XOR expansion as the
pending first-slot tail pair packet, with three direct bits per term.

There are66+264+66=396 output clauses, no new variables, and no bilateral
premise. Under the stronger bilateral shape, c1=32 makes all clauses
involving index1 automatically true. Emitting only residual pairs of
indices2,...,12 gives55+220+55=330 output clauses instead.

After the approved zero/output8 exclusions, the three counts can also be
read as: at most one output is in each of the exact sets {2,10}, {6,14},
and {1,9}. The support predicates are stronger than merely stating these
word exclusions and do not require those exclusions as premises.

## Second support after bilateral normalization

Commutativity exchanges the complete independent first and second
covector families and preserves all coefficient identities. In the
bilateral shape beta0=1, beta1=32, and beta_s5=0 at residual indices
s=2,...,12. Both canonical covectors are active on S69 and S70. Removing
them from either support count leaves at least10 of the11 residual
second forms active. Their predicates are exactly

Q69(beta) = beta0 OR beta1 OR beta3,
Q70(beta) = beta0 OR beta1 OR (beta3 XOR beta4).

Thus every residual index pair has one active term for each predicate.
Q69 gives55 positive six-literal clauses. Q70 gives55 times4=220
eight-literal clauses by the exact two-direct-bit expansion in
[the first-slot pair proof](../tail_subspace_pair_clauses/proof.md).
This is275 second-slot clauses, with no new variables. S71 has both
left canonical beta1 and residual forms active while right canonical
beta32 is inactive; its support bound12 forces every residual beta to
be active there, recovering an already known exclusion rather than a
new pair family.

## Formal boundary and use

All bounds here are supports of arbitrary full formulas, exactly the
scope of the approved four_space_bound theorem. No standalone restricted
rank is assumed. The output derivation uses the proved exact coefficient
flip, while the second derivation uses the proved input swap and the
precise bilateral field conditions. The relevant finite membership and
XOR clauses must still be connected to primary mask bits, and root must
audit emitted variable numbers. Until those closed theorems exist these
are pending analytic consequences, not applied solver constraints.
