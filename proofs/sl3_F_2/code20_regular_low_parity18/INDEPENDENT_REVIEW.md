# Independent review of regular low-rank parity

The conditional parity theorem passes independent mathematical review and
finite replay. The distinguished four code20 inputs together with exactly
one additional rank-four regular low input cannot occur. All sixteen choices
of that additional input are covered, and it may be flag or semisimple.
Other five-exception configurations remain open. This proof does not reuse
the exact-four physical host filter or assert a global minimum-six premise.

All288 omission-domain equalities are independently reconstructed. When input4
is omitted, the proof correctly chooses another retained rank-six input to
force the hook scalar nonzero. Every chosen replacement is distinct from
the omission. The unchanged domains preserve the earlier shape and exact
product certificates. Their coefficient arguments require no rank hypothesis
at the newly omitted word. Over F2 the fixed projected opposite columns
therefore remain valid at all sixteen regular low inputs.

The active projected six columns at each input have rank five, zero sum and
every five-subset independent. The audit additionally enumerates all64
dependence masks for each tuple and obtains exactly zero and all-ones.
The full active B kernel lies in that projected one-space: it has dimension
one precisely when its all-ones column sum sigma_B is zero, and dimension
zero otherwise. The same reasoning applies to C.

The full point-rank equivalence is sound. Mixed full column ranks five/six
give matrix rank five: one factor map is injective or the other surjective.
An alternating matrix cannot have this odd rank. If both ranks are six,
their product has rank six. If both are five, the product has rank at most
five, hence at most four by alternation, while its hook restriction supplies
rank at least four. Thus point rank four is exactly the condition sigma_B=0,
also equivalent to sigma_C=0. No physical classification of the extra word
is needed for this inference.

The sum sigma_B(y)=sum_t q_t(y)b_t is linear on U. Its projection vanishes
on all sixteen regular words by their all-ones relations, and they span U,
so its image lies in Ann(U)=L. On the canonical quadratic graph, each of its
two scalar components is affine linear plus a binary multiple of the same
quadratic Q. Adding the two equations when both contain Q leaves at most
one quadratic equation and one affine linear equation, with the same zeros.
Their common-zero indicator has Boolean degree at most three. Every such
monomial sums to zero over the binary four-cube, since at least one coordinate
remains free. The zero count is therefore even. This is a direct polynomial
argument, not a counting-classification premise.

[independent_audit.py](independent_audit.py) verifies all4096 two-component
linear maps, their quadratic cancellation, and the complete zero-count
histogram0,2,4,6,8,10,16. It checks the canonical graph independently from
the frozen columns and hook basis, imports no analytic generator, and writes
[independent_audit.json](independent_audit.json). Frozen data is
`9172df6ac4fd38b0f7eacb74a1bdfebe63416a7bef264f96357c36991fdf0956`
and verifier is
`846ea546e8cec6f69645e1bf67924ed62fdeda945e57bfa0413956a67b4907b9`.
All dependencies remain unchanged and no solver is invoked. The exact binary
product and graph proof is not asserted over F2-bar; formal composition is
pending and the ordinary interval remains18–19.
