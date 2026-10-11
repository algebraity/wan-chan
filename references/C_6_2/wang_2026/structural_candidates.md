# Ordinary rank-11 structural candidates mined from the published certificate

Agent 4 inspected the MIT author repository's `search/rank_lower_bound_backtracking.h`, `verifier/backtracking_verifier.h`, `verifier/verifier.h`, `problems/poly_quotient/symmetry.h`, and `core/certificate.proto` on 2026-10-10. These files remain scratch source-inspection material in `.work/agent4/source/`. [Author repository](https://github.com/wcgbg/tensor-rank-lower-bound).

These results were sent to Agent 2 and Agent 3 as candidates. They must be proved and checked in Lean before becoming constraints. No symmetric decomposition assumption occurs: the two input forms are independent.

## Restriction multiplicity rule

For a decomposition with r terms and first-input forms a_s, restricting the first input to ker(h) removes every term with a_s=h (over F_2). Therefore, if the restricted tensor has lower bound L, the multiplicity of h is at most r-L. A proved lower bound 11 on that restriction excludes h entirely from a rank-11 decomposition.

The published certificate gives the following hyperplane orbit profile; its bounds are not accepted as assumptions here:

| Representative h (coefficient bitmask) | Candidate lower bound on restriction | Orbit size |
|---|---:|---:|
| 1 | 11 | 24 |
| 3 | 11 | 12 |
| 5 | 10 | 12 |
| 7 | 11 | 6 |
| 9 | 11 | 3 |
| 21 | 10 | 2 |
| 27 | 9 | 3 |
| 63 | 9 | 1 |

For a coefficient bitmask h, bit i denotes the coefficient of x^i. These eight orbits coincide with the eight nonzero polynomial gcd classes for h and x^6+1 (mask 65). A scratch independent enumeration used all 24 units and the six algebra-automorphism images of x: masks 2,13,22,25,32,52. The action is the contragredient of a↦u φ(a); because the complete group is enumerated, using the transpose action instead of the inverse transpose generates the same orbit sets.

The source lower11 values would allow only these 18 nonzero first-factor masks:

`5,10,15,17,20,21,27,30,34,39,40,42,45,51,54,57,60,63`.

They are precisely the union of the nonzero multiples of (x+1)^2 (mask 5) and (x^2+x+1)^2 (mask 21), with zero intersection. Under the nondegenerate coefficient pairing, these forms have pure support on one CRT factor. The published lower10/9 values would also bound multiplicities by one/two; these additional caps have not been independently proved.

## Shorter independent certificate route

The source lower11 hyperplane claims reduce by simple extra restriction to three four-dimensional first-input subspaces:

| Defining constraints | Basis bitmasks | Scalar multiplication matrix ranks at the 15 nonzero coordinate vectors, in increasing bitmask order |
|---|---|---|
| a_0=a_1=0 | 4,8,16,32 | 6,6,5,6,4,5,4,6,3,4,6,5,6,4,4 |
| a_0=0, a_1+a_2=0 | 6,8,16,32 | 5,6,4,6,6,5,4,6,6,4,5,5,2,4,6 |
| a_0=a_3=0 | 2,4,16,32 | 6,6,5,6,3,4,6,6,4,3,6,5,6,6,2 |

The first restriction lies inside ker(1) and ker(3); the second inside ker(7); the third inside ker(9). Therefore, proving lower11 for these three tensors suffices for all four forbidden representative classes, then the unit action extends to 45 forbidden forms.

For each restriction, any ordinary decomposition of length at most10 would produce ten nonzero binary linear forms on a four-dimensional input with codeword weights at least the displayed matrix ranks. Zero restrictions may be replaced by any nonzero form when constructing this necessary code condition, since doing so only increases weights. Agent 4 independently checked infeasibility of these three finite systems by one-thread C++ enumeration in scratch, with partial weight + remaining-length pruning. The search visited 109448,118050,83966 nodes respectively and found no feasible multiset. This standalone computation is supporting evidence, not a Lean proof.

Agent 2 subsequently proved a substantially shorter parity/Fourier obstruction. The retained [pure-support proof](../../../proofs/C_6_2/pure_crt_factor_constraints/proof.md) uses direct certified subspaces for every forbidden form, and its [complete Lean semantic explanation](../../../lean/C_6_2/pure_crt_factor_constraints/semantics.md) documents the approved closed proof. The separately checked [arbitrary-length lower bound eleven](../../../lean/C_6_2/rank_11_lower_bound/semantics.md) uses the same independent code obstruction. These results do not assume correctness of the external certificate or the scratch C++ enumeration.
