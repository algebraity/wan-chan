# Ordinary lower bound 13 and necessary factor-word exclusions for T_6(2)

**Status: checked and semantically reviewed.** This proof concerns ordinary multiplication in A=F2[x]/(x^6), with independent first covectors, second covectors, and actual output vectors in the basis (1,x,...,x^5). Its closed statements are in [Induction.lean](../../../lean/T_6_2/ker_a2_lower_bound/Induction.lean) and [Exclusions.lean](../../../lean/T_6_2/ker_a2_exclusion_packet/Exclusions.lean). The complete [support semantics](../../../lean/T_6_2/ker_a2_lower_bound/semantics.md), [support audit](../../../lean/T_6_2/ker_a2_lower_bound/verification.json), [exclusion semantics](../../../lean/T_6_2/ker_a2_exclusion_packet/semantics.md), and [exclusion audit](../../../lean/T_6_2/ker_a2_exclusion_packet/verification.json) record the actual tensor correspondence, finite checks, fresh successful kernel compilations, and unchanged source/object hashes. Only standard Lean axioms occur; no reported literature lower bound is assumed.

## Full-formula support lower bound

An ordinary formula of length r consists of arbitrary covectors u_s,v_s and vectors w_s such that

    ab = sum_s u_s(a) v_s(b) w_s

for all a,b in A. Equivalently, its 216 coefficient identities are

    sum_s u_s(i) v_s(j) w_s(k) = [i+j=k] in F2.

Let S=span(1,x,x^3,x^4,x^5)=ker(a2). A position is active on S when its first covector has a nonzero evaluation on some listed basis vector. The checked theorem TanukiT62.KerA2.ker_a2_support_at_least_thirteen proves that at least thirteen positions are active on S in every exact full formula, for arbitrary r. It uses actual contraction minors, the unconditional square-zero pencil bound, the seven-plane support count, and 48 literal ordinary transports with strict support induction. Zero, repeated, or dependent factors are permitted. The accompanying support semantics describes that complete proof.

The number of active positions is at most r. Therefore r≥13, proving the ordinary global lower bound. This is the closed theorem TanukiT62.KerA2Exclusions.ordinary_length_at_least_thirteen. The support theorem concerns full multiplication formulas; no standalone rank theorem for an arbitrary restricted multiplication tensor of dimensions 5 by 6 by 6 or extension premise is claimed here. The argument does not rule out r=13.

## First and second forbidden words in length 13

Encode each covector by its six-bit coefficient mask. Masks 0 and4 vanish on S. In a length 13 exact formula, a position with either mask is absent from the S-support, making its size at most 12, contrary to support≥13. Thus those masks cannot occur in the first slot.

First-input precomposition by multiplication by the units 1,5,7,3, respectively, sends first masks 4,5,6,7 to 4. Output multiplication by the inverse unit compensates this change, preserving the full ordinary formula. The second covectors remain arbitrary and unchanged. These actual field identities are checked in bad_normalizes, using the existing Unit table at normalizer indices 0,10,22,31. Applying the same support contradiction to the transported exact formula excludes all first words

    [0,4,5,6,7].

Commutativity swaps the two independent input lists and preserves every coefficient identity. Consequently the same set is forbidden in the second slot. No symmetric-decomposition assumption is used.

## Actual output forbidden words

The truncated tensor has the exact coefficient symmetry

    T(5-k,j,5-i) = T(i,j,k).

It transforms (u,v,w) into (rev(w),v,rev(u)), where rev reverses the six monomial coordinates. Applying the first-slot exclusion to this exact transformed formula forbids actual output masks

    [0,8,24,40,56].

Their reversals are [0,4,6,5,7]. The explicit index permutation [0,1,3,2,4] accounts for the exchanged 5/6 ordering. The actual output vectors retain the increasing monomial basis; the reversal occurs only inside the proved slot transformation.

## Exact necessary CNF clauses

For a six-bit word b and a forbidden mask m, the clause excluding equality is

    OR over i=0,...,5 of (b_i differs from m_i).

When m_i=0 its literal is the positive primary bit b_i; when m_i=1 its literal is the negative primary bit. The six-way OR is true exactly when b≠m. The theorem differentWord_exact checks all 64 by 64 pairs of words with the Lean kernel and proves that exact Boolean interpretation.

For every one of the thirteen summand positions, apply the five forbidden words to each of the three independent slots. This yields 13·5·3=195 necessary six-literal clauses, without auxiliary variables. The closed theorem packet_sound proves them for every labeled exact length 13 formula, including index 0. These are necessary constraints, so they remain valid after the separately proved canonical slice replacement, tail sorting, and other existence normalizations.

This proof certifies the mathematical word exclusions and their exact literal polarity. The implementation's primary-variable allocation and clause generation require their separate manual comparison with this interface. It does not report rank 13 UNSAT, SAT, or exact rank 14; the CDCL calculation and its verification are separate results.
