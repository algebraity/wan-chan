# Necessary pair clauses for the canonical T6 tail subspaces

**Status: field and Boolean proof checked by Agent 3; independently semantically reviewed.** The complete public route is [Pairs.lean](../../../lean/T_6_2/tail_subspace_pair_clauses/Pairs.lean), with [semantics](../../../lean/T_6_2/tail_subspace_pair_clauses/semantics.md) and the successful [source/object audit](../../../lean/T_6_2/tail_subspace_pair_clauses/verification.json). Root must still review the actual generated literals before production application. The premises are the already checked [four-space support theorem](../../../lean/T_6_2/ker_a2_lower_bound/Induction.lean) and [canonical left-socle normalization](../../../lean/T_6_2/canonical_socle_normalization/Packet.lean). Their [support semantics](../../../lean/T_6_2/ker_a2_lower_bound/semantics.md) and [normalization semantics](../../../lean/T_6_2/canonical_socle_normalization/semantics.md) identify the actual ordinary multiplication tensor and exact normalized formula. No outside rank result, forbidden-word premise, or nonzero-tail convention is needed.

Let A=F2[x]/(x^6). An exact ordinary length-13 formula has independent first covectors alpha_s, second covectors beta_s, and actual output vectors c_s. Assume the canonical first covector at index 0 is mask 32, and alpha_s(5)=0 for the twelve tail positions s=1,...,12. These are existing left-socle conditions. Write b_(s,i) for the Boolean coefficient alpha_s(i), with true corresponding to the actual field value 1.

## Two support counts on the twelve tails

The checked four_space_bound gives at least 12 active first covectors on each of

    S69 = span(1,x,x^3,x^5),
    S70 = span(1,x,x^3+x^4,x^5).

Index 0 is active on both because its value at x^5 is 1. For a tail, the value at x^5 is zero. Thus a tail is active on S69 exactly when

    b_(s,0) OR b_(s,1) OR b_(s,3)

is true. It is active on S70 exactly when

    b_(s,0) OR b_(s,1) OR (b_(s,3) XOR b_(s,4))

is true. Removing index 0 from either full support count leaves at least 11 active tails out of 12. Consequently no two distinct tails can both be inactive on either subspace. This counts positions faithfully even when covectors repeat or other factors are zero.

## S69: one six-literal clause for each pair

For each unordered pair of distinct tail indices s,t, the necessary clause is

    b_(s,0) OR b_(s,1) OR b_(s,3) OR
    b_(t,0) OR b_(t,1) OR b_(t,3).

It is false precisely when both tails are inactive on S69. All six literals are positive primary bits. There are choose(12,2)=66 such clauses.

## S70: four eight-literal clauses for each pair

Define diff(q,e) to be q when e=0 and NOT q when e=1. It is true exactly when q differs from e. For each unordered pair s,t and each of the four Boolean choices (e,f), include

    b_(s,0) OR b_(s,1) OR b_(t,0) OR b_(t,1) OR
    diff(b_(s,3),e) OR diff(b_(s,4),e) OR
    diff(b_(t,3),f) OR diff(b_(t,4),f).

There are eight literals, all on existing primary coefficients, and no auxiliary variable. If one of the first four literals is true, every clause holds. Otherwise these four clauses exclude exactly the four cases where both pairs (b_(s,3),b_(s,4)) and (b_(t,3),b_(t,4)) are equal-bit pairs: (00,00), (00,11), (11,00), and (11,11). Their conjunction is therefore equivalent to at least one of the two XORs being true. This is exactly the assertion that the tails are not both inactive on S70. There are 66 times 4 = 264 such clauses.

## Exact scope and packet count

The two families yield 66 six-literal clauses and 264 eight-literal clauses, totaling 330 clauses and no new variables. They are necessary for every exact ordinary formula satisfying the existing canonical first-form conditions, regardless of its second or output factors. They remain true after any additional exact existence normalization, including the candidate bilateral-socle construction. Under that stronger construction the right canonical tail has first mask 1, so clauses involving it are automatically satisfied; including them remains sound.

The mathematical full-support bounds and their tail specialization precede the Boolean expansion. Agent 3 has closed the exact field-to-mask and clause equivalences in packet_sound. Root must separately compare variable numbering and generated clause literals with this interface before application. This result gives necessary constraints; it does not prove that a rank-13 full formula or a rank-12 H5 restriction formula is impossible.
