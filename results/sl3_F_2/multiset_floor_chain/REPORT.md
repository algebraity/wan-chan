# Certified ordinary tensor-rank lower bound 18

The actual Lie bracket of sl3 over F2 now has the certified ordinary
tensor-rank interval **18–19**. Its exact rank remains unresolved. The new
lower bound excludes every 17-term decomposition, including repeated and
zero original factors. No result has been transferred to WAN-CHAN and no
algebraic-closure lower bound is asserted.

The [unconditional Lean audit](../../../lean/sl3_F_2/multiset_floor_chain/unconditional_verification.json)
started at 2026-10-13 20:11:01.528087 UTC and finished at
20:23:34.381924 UTC, an overall 752.854 seconds including the wait for
semantic composition. All 22 material three-dimensional restriction
certificates and all 26 multiset certificates were verified and imported
together in one transient Lean environment. The final compilation exited 0
and checked unconditional rank lower bounds for the coordinate bracket, its
trace tensor, and the basis-free Lie bracket of Mathlib's sl(Fin3,ZMod2).
It also checked the combined 18–19 statement. A disconnected controller was
resumed from its retained RAM artifacts; every input remained in RAM.

The [independent parent audit](rank18_parent_audit.json) checks all 48
certificate identities and outcomes, every formal source hash, the final
source against the canonical generator, and the complete axiom lists.
The input CNFs range from 249 to 38,152 variables and from 765 to 113,860
clauses; their individual counts, timestamps and hashes are in that audit.
Every CaDiCaL refutation was independently checked as LRAT in RAM. No new
proof histories or certificate-bearing sources/OLeans are stored on disk.

The [analytic argument](../../../proofs/sl3_F_2/multiset_floor_chain/README.md)
uses exact rational cover bounds, histogram exclusions and multiset
refutations to strengthen actual live-factor counts. The
[semantic formalization](../../../lean/sl3_F_2/multiset_floor_chain/README.md)
ties every application to its preceding state. All 2,114 finite U geometries,
70 U applications, 51 domain applications, 26 projections, 26 point-state
applications and 126 state updates pass their checks. The terminal Fano
identity makes the final bounds imply 69≤68. The final two updates of the
128-update numerical replay are unnecessary.

The trust basis includes Lean's standard axioms and its native evaluation
of the finite LRAT and inherited pencil certificates, as documented by the
printed axiom audit. The 124 printed axioms comprise three standard axioms
and 121 generated native-evaluation axioms; there are no handwritten
mathematical axioms, `sorryAx`, or unresolved premises. Geometry, arithmetic,
projection and state-table checks use kernel reduction.

The [RAM replay recipe](../../../code/sl3_F_2/verify_rank18_lean_ram.py) and
its linked holder scripts regenerate the finite certificates and instantiate
the unconditional theorem. The explicit D19 decomposition supplies the
upper bound. Work now focuses on an 18-term witness or a verified exclusion
of all 18-term decompositions.
