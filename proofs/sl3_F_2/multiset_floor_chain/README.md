# Rank17 floor-chain inference with factor multiplicities allowed

This document proves the inference rules for a completed exact computational rank17 contradiction chain. The proof explicitly permits repeated factors and therefore avoids the unformalized distinctness premise of the previous candidate. The independent arithmetic and RAM-LRAT replay is complete; the full Lean semantic audit remains required before promoting the conditional argument to a new certified rank bound.

## Initial hypotheses and state

Suppose `T` has a 17-term decomposition, and fix one of its trace-covector families `f_1,...,f_17`. The previously certified bound `rank(T)>=17` ensures each factor is nonzero. Define `wt(x)=#{t:f_t(x)=1}` and `live(S)=#{t:f_t|S !=0}`.

Maintain bounds `fl[K]<=wt(x)` for every direction in automorphism class `K`, and `eff[i]<=live(W)` for every plane in automorphism orbit `i`. Initially use floors6 at flags and all rank6 directions, floor4 at the semisimple rank4 directions, and the certified pencil rank at every plane. All of these inputs are properties of every hypothetical decomposition. The optional explicit three-dimensional rank bounds are those of `code/search/packets/subspace3_ranks.json`; they remain separate dependencies requiring Agent3's formalization and replay audit.

All deductions below are automorphism invariant. A valid bound at one representative holds on its entire orbit: apply the tensor automorphism to a hypothetical decomposition, use the representative bound there, and transport the resulting weight/live count back. The automorphisms may permute the tensor modes; since the starting hypotheses and inference rules are identical in all three modes, the bounds are established simultaneously in all modes.

## F: plane weight identity

Each nonzero restriction of a factor to a binary plane takes value1 at exactly two of its three nonzero points. Thus `2 live(W)=sum_{x in W minus0} wt(x)`. Consequently the state entails

`live(W)>=ceil(sum_{x in W minus0} fl[class(x)]/2)`.

## U: three-dimensional multiplicity bounds

For a three-dimensional subspace `U`, let `m_u` be the number of factors whose restriction to `U` is the nonzero functional `u`; there are seven such functionals. These are nonnegative integers, and `sum_u m_u=live(U)`. For each nonzero `x in U`,

`wt(x)=sum_{u(x)=1} m_u`,

and for each plane `W <= U`,

`live(W)=sum_{u|W !=0} m_u`.

The current state gives fourteen lower inequalities for these seven multiplicities. Their exact integer minimum of `sum_u m_u` is therefore a valid lower bound on `live(U)`. Take its maximum with any independently certified restriction-rank lower bound. The reference checker obtains this integer minimum by complete branch and bound, never by accepting a numerical ILP status: it tests increasing totals and enumerates all seven-part weak compositions, pruning only when a constraint cannot be reached with the remaining total. Such pruning cannot discard a feasible multiplicity vector because every remaining component is nonnegative and their sum is the remaining budget.

The computation terminates: choosing every multiplicity at least the largest of the fourteen right-hand sides is feasible. The certificate/replay records the precise state, subspace and resulting integer bound, so the minimum can be recomputed independently.

## U dual certificates replacing integer enumeration

For each used local multiplicity system, `u_certificates.json` supplies nonnegative rational multipliers `lambda_j` for its fourteen lower inequalities. They satisfy `sum_j lambda_j A[j,u]<=1` at each of the seven multiplicities, and `sum_j lambda_j rhs[j]>b_U-1`. Therefore every feasible multiplicity vector satisfies

`sum_u m_u >= sum_j lambda_j sum_u A[j,u] m_u >= sum_j lambda_j rhs[j] > b_U-1`.

Since the total is an integer, it is at least `b_U`. The packaged proof needs only this lower bound; it does not assume that a numerical optimizer found a true minimum. If an independently certified 3D rank already implies `b_U`, that certificate is used directly instead. Thus complete replay can avoid all integer optimization and all search over multiplicity compositions. The discovery program rationalizes dual solutions, and the replay checks each coefficient and margin with exact fractions.

## Pmulti: plane obstruction without distinctness

Fix a plane `W` and a proposed value `live(W)=ell`. There are exactly `c=17-ell` factors vanishing on `W`. They form a multiset of nonzero covectors in the six-dimensional annihilator `ann(W)`; repetitions are permitted. Every three-dimensional extension `U` of `W` has

`#{t:f_t|W=0 and f_t|U !=0}=live(U)-ell>=b_U-ell`,

where `b_U` is the valid U-rule bound. Therefore the multiset must satisfy these63 extension inequalities. If no such multiset exists, `live(W)!=ell`; since the current state already has `live(W)>=ell`, the orbit bound may be raised to `ell+1`.

The finite obstruction is encoded with `c` slots, each containing six arbitrary binary coordinate variables in a chosen basis of `ann(W)`. A disjunction of the six bits requires each slot to be nonzero. For each extension, its evaluation is a linear functional on `ann(W)`, implemented by complete XOR equivalences; a sequential cardinality counter, used through a positive final threshold unit, requires at least `b_U-ell` of the slots to evaluate to1. Lexicographic sorting of the slots preserves existence: every finite multiset can be put in sorted order, and the extension inequalities are symmetric in the slots. Adjacent slots may be equal. Hence every valid multiset produces a satisfying Boolean assignment.

The encoder `code/sl3_F_2/point_multiset.py` also checks the asserted evaluation mask against all64 possible slot values. The XOR/AND auxiliaries and counter auxiliaries are assigned their intended values from the primary bits, so every defining clause holds. The inherited counter encoding guarantees only that a threshold bit implies the required count; it does not encode both directions of threshold equivalence. This suffices here because only positive final threshold units are asserted, and a valid multiset extends to an assignment with its intended threshold values. An LRAT-verified refutation of this CNF therefore excludes the proposed live count. Each proof is streamed through an anonymous RAM pipe by Agent1's `ram_cdcl.py`; no proof history is stored. The replay recipe and CNF hash, source hashes, solver/checker hashes, timing and clause/variable counts are retained instead.

## Pmulti also permits zero original factors

The Pmulti lower-cover obstruction remains sound even when some original retained factors are zero. Replace each zero retained factor by any fixed nonzero covector in `ann(W)`. The total number of slots remains `c`, and every cover count can only increase because a zero factor contributed nothing. All constraints are lower bounds, so the resulting nonzero multiset remains feasible whenever the original multiset was feasible. Thus nonzero slot clauses in the auxiliary Pmulti CNF do not require nonzero factors in the actual decomposition. This monotone replacement concerns only the auxiliary necessary-condition witness, not a claimed modification of the original tensor decomposition. The original rank17 proof still uses nonzero actual factors for its dual-distance2 Q/D certificates; an all-moments dual-distance1 variant can omit that premise entirely.

## Q and D: nonzero-coordinate quotient-code inference

Apply `../quotient_macwilliams/README.md` with the weakened dual-distance2 premise. Coordinate covectors are nonzero but may coincide, so the dual moment1 is exactly0 and every higher dual moment is only required to be nonnegative. Q applies to a plane quotient of dimension6 and its63 extensions, using the U-rule bounds. D applies to a direction quotient of dimension7 and its127 planes; for a proposed `wt(z)=w`, its extension word must have weight at least

`max(eff[orbit(W)]-w, ceil((fl[class(y)]+fl[class(y+z)]-w)/2),0)`.

All possible code dimensions, including rank-deficient evaluations, are considered. Exact rational Farkas certificates exclude each feasible dimension before the floor is raised.

## Full-domain replacement of all Q/D cases

`domain_certificates.json` supplies one exact rational certificate for each of the 53 Q/D steps, using the full-domain moment lemma in `../domain_macwilliams/README.md`. The system counts all inputs by weight, permits arbitrary evaluation kernels, uses total `2^d`, zero count at least1, vanishing first moment, nonnegative higher moments and prefix counts at most `H_k+1`. It needs neither image-code rank nor rank case splits. These certificates can replace the larger rank-specific certificate families in the Lean proof.

## Contradiction criterion and status

Every live count and direction weight is at most17. Thus any state with some `eff[i]>17` or `fl[K]>17` is impossible. Since each update preserves necessary conditions, a fully replayed contradiction chain proves that no 17-term decomposition exists and gives `rank(T)>=18`.

Numerical exploration is solely a way of finding a sequence of updates. In particular, a SciPy integer-optimizer status never proves a Pmulti update. Exact replay must re-encode and RAM-refute every such update; a timeout, solver unknown, checker failure, missing geometric bound, or missing semantic Lean theorem leaves the corresponding rank claim unproved. The upper bound19 is an independent existing result, so this work seeks the interval18..19 first and does not establish an exact rank by itself.

## Completed computational certificate (2026-10-13)

`replay.json` records 128 valid updates:49 plane weight identities,46 plane quotient-code inferences,26 multiset obstructions and7 direction inferences. The first computation took 70.425 seconds, including 25.698 seconds for the 26 streamed LRAT refutations. The final update proves `live(W)>=18` for plane orbit33, although the family has length17.

`u_certificates.json` contains 3,092 exact rational local dual certificates for the 72 Q/P instances; another 284 local bounds use the explicitly listed 3D restriction ranks. `sub3_dependencies.json` identifies the 22 rank3 orbit records actually used (all records except index 13) and a symmetry witness for each application. These are explicit premise dependencies, not assertions accepted merely from an optimizer output.

`verify.py` independently re-expands geometry, reconstructs all local dual systems and Q/D inequalities, regenerates every multiset CNF and streams all 26 new LRAT proofs through RAM again. The completed replay in `verification.json` took 29.815 seconds and accepted all 128 updates and 3,092 rational duals. It runs without SciPy, floating point, integer optimization, or enumeration of multiplicity compositions. No proof histories were written to disk. Input, solver and checker hashes, variable/clause counts, UTC timings and exact statuses are retained for every refutation.

The result is conditional on the existing rank17 lower bound, flag floor6, elementary floors, the70 pencil ranks and the 22 listed 3D rank records. The first four groups have existing formal proofs; Agent3 is completing the3D certificate checks and the semantic connection of the new chain rules. The exact rank of the full tensor remains unresolved: even after this lower-bound argument is fully certified, the current19-term witness leaves the possibilities18 and19.

The shorter terminal contradiction is the elementary Fano-plane identity in `../terminal_fano_identity/README.md`: after126 updates the state gives weight7 and four plane-live bounds14,16,16,16, whose sum69 must equal at most `4*17=68`. This replaces the last two Q steps in a streamlined Lean proof.

The single-system full-domain replacement also received an independent exact replay: `../domain_macwilliams/verification.json` verifies all 53 rational certificates and their full-input scaling in 2.392 seconds. The Lean-ready finite partition and integer Farkas data are `domain_tables.json`.

The all-moments replacement `domain_all_moments_certificates.json` and `domain_all_moments_tables.json` permits zero factors and uses only the total equality. Its independent replay is `../domain_macwilliams/verification_all_moments.json`. Together with the monotone Pmulti zero-slot replacement it removes the existing rank17/nonzero premise from the contradiction; the remaining tensor-specific inputs are flag floor6, elementary floors, pencil ranks and the 22 listed 3D ranks.

## Exact finite semantic maps for formal composition

`point_semantic_maps.json` supplies all26 point-refutation instances in their original CNF order. Each record gives a basis B_1,...,B_6 of the covectors annihilating its plane W, a6×8 binary extraction matrix E, and the8×6 embedding matrix with columns B_i. The checker exhausts all64 coordinates and all256 raw covectors to verify E B=I and B E f=f whenever f annihilates W. Therefore every retained actual covector has the required six coordinate bits, and embedding those bits recovers that covector.

For each positive covering constraint the record gives a raw direction y, the3D subspace U=W+span(y), its geometry identifier, and the six-bit mask with entries B_i(y). Exhaustive evaluation verifies that mask dot E f equals f(y) on every covector annihilating W. Such a covector vanishes on W, so being nonzero on U is equivalent to f(y)=1. Thus the generated Boolean evaluation agrees exactly with the actual retained-factor covering count. These are finite F2 identities and introduce no rank or distinctness assumption.

`plane_classification.json` gives all10,795 binary planes with an orbit index and an automorphism index in the existing336-element ordering. The generator independently checks that the indicated automorphism maps the stored representative to that plane. This supports transporting any representative-plane live bound to all planes in its orbit using the already established tensor automorphisms. Both data files are supplemental witnesses; the original chain, exact duals and CNF hashes remain unchanged.
