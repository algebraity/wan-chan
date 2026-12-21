# Independent review of the universal paired point bounds

The stated necessary bounds are sound throughout the precise point-eight
P3/H5 active-(2,2) branch, including the zero-k common-middle-kernel
stratum. The original first restriction alpha and third restriction c
remain independent. No branch or global rank exclusion follows here.

The independent audit passed in 10.482756 s. Its source is
[`independent_audit.py`](independent_audit.py), SHA-256
`65d3ac9b9852d288d611cc27f9f8971e18bc56cd477462c0160ad45dbebd941b`.
The subject primary source and data are respectively
`6305722ef8c0c8b0b5f0250edca1167b211b1895c44e6f8b8a7b84852460ccc6`
and `f4f8ba7e3c8e6f6e6ba6c244bc3eadb17a97ac0b0226647f7b35957a3c70473e`.
All frozen primary bytes were preserved.

## Full original-factor argument

The previously independently reviewed actual pair-form theorem keeps all
eight original G slots and their full B factors. Its unique G relation
kappa is supported in G and is nonzero. The outside P3 relation is the
full original three-slot B relation, supported in P. Their disjoint
supports make the two relations independent in the eighteen-slot space.
This assertion concerns the full B factors, rather than only restricted
middle factors.

On the physical U, original A_P values coincide with alpha and original
C_P values coincide with c, with alpha(x)=c(x)=1. At either member of a
pair q,q+x, the P relation is therefore inside the corresponding active
family exactly when that family's own bit is one. The original G
self-evaluation word is zero in two directions of U/span(x), and kappa
in the third. In the third direction each kappa-supported slot has both
its original A and C values one; the same is true at q+x because both
families vanish at x. Thus kappa is an additional active full B relation
for both families at both points. This argument never equates alpha and c.

For k active slots and s independent supported full B relations, the
active full B span has dimension at most k-s. The actual contraction
matrix rank is bounded by that span. Summing the resulting two point
inequalities gives the lower bound R+1+2 delta for both A and C paired
weights, where R is the sum of the two actual matrix ranks.

The original support partition gives A_pair=5+2 wt(A_G) and
C_pair=8+2 wt(C_G): the point-one I5 columns contribute five on the
first side, the P3 and H5 columns contribute eight on the third side,
while A_H and C_L vanish on U. Taking integer ceilings gives exactly
wt(A_G)>=R/2-2+delta and wt(C_G)>=R/2-3+delta. R is even, and the
one-unit difference in the two paired constants is handled correctly.

## Independent finite and provenance checks

The audit recomputed the literal actual matrix ranks in all 7,056
physical-center, direction, distinguished-direction and independent
alpha/c cases. It checked every bound, every possible G weight from zero
through eight, and the complete case keys and census. All 247 nonzero
G relation words of weight at least two were independently extended by
the disjoint original P word, checking independence for every supported
relation combination. The actual pair-form predecessor and its existing
independent review were authenticated.

An independent breadth-first traversal checked the complete legacy-schema
dependency graph: 220 JSON payload vertices, 1,149 full edges and 416
file pins. These vertices include ancillary provenance and are not all
negative theorem premises. The subject verifier and subject graph
resolver were not imported. Lean composition and any production use
remain separate; the certified global interval remains 18–19.
