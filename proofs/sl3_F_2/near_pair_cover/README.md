# Near-tight factor-pair cover

This is a necessary filter for ordinary, unrestricted decompositions of the
actual trace tensor of `sl3(F2)`. It excludes nine specified first-factor
families. It does not improve the global certified interval `18 ≤ R ≤ 19`.
The generic slice lemmas already exist in Lean; the finite specialization
described below is awaiting its own matching formal audit. No new solver
clauses are admitted by this packet.

## Statement and proof

Let `τ(x,y,z)=tr([x,y]z)` in the documented eight-element basis, and suppose

`τ = Σ(t=0,...,r−1) a_t ⊗ b_t ⊗ c_t`.

All factors are arbitrary binary covectors; zero factors and repeated factors
are allowed. Write `M_x=τ(x,−,−)`, `w_A(x)=#{t:a_t(x)=1}`, and
`K_x=ker(M_x)`. Each `M_x` is symmetric. Define the tight and near direction
sets

`T={x≠0:w_A(x)=rank(M_x)}`, `N={x≠0:w_A(x)=rank(M_x)+1}`.

For a slot `t`, put

`L_t = {v : v(K_x)=0 for every x∈T with a_t(x)=1}`.

The tight-slice lemma gives `b_t,c_t∈L_t`. For any nonzero covector `v∈L_t`
define

`Bad_t(v)={x∈N:a_t(x)=1 and v does not vanish on K_x}`.

**Necessary pair condition.** If `b_t,c_t` are both nonzero, then
`Bad_t(b_t) ∩ Bad_t(c_t) = ∅`.

Indeed, for every `x∈N`, the near-tight slice lemma says that either every
active `b` factor vanishes on `K_x`, or every active `c` factor does. In
particular, for an active slot `t`, at least one of `b_t,c_t` vanishes there.
Thus no direction can belong to both bad sets. This is a consequence of the
already formalized `Decomp.near_tight_slice`; it introduces no new
independence, distinctness, nonzero-factor, or minimality premise.

**Empty pair domain.** If no ordered pair of nonzero elements `b,c∈L_t`
satisfies the disjointness condition, then `b_t=0` or `c_t=0`. Hence the
entire tensor summand at that slot is zero. Ordered pairs include `b=c`;
the finite test does not assume that opposite factors are independent.

**Two consequences.** If an empty-domain slot is active at a tight
direction, there is already a contradiction: a matrix of rank `w_A(x)`
cannot be a sum of fewer than `w_A(x)` nonzero rank-one matrices. If there
are at least two empty-domain slots in an 18-slot family, delete their zero
summands. This would give an ordinary decomposition of length at most 16,
contradicting the certified lower bound 17. The latter conclusion depends
on that existing lower bound. A one-slot failure with no tight activity
would only force one zero summand and is not excluded by the lower bound 17.
The subsequent independent certified lower bound 18 strengthens this last
consequence: a single forced zero summand already excludes an 18-slot family.
The direct-coordinate certificates below do not use either global bound.

## Finite certificates

`verify.py` derives all 255 contraction matrices directly from the actual
3×3 commutator and trace through the existing checked research core. It
computes each kernel, tight-allowed space, and every nonzero ordered pair
in that space. There are at most `255²=65,025` pairs per slot. A pair survives
exactly when its bad-direction bit masks have zero intersection.

For each family, the certificate records all empty domains and selects two
slots. For those slots it greedily removes near directions while retaining
the exclusion of every nonzero pair. It stores the remaining directions,
their contraction ranks, explicit radical bases, the allowed nonzero vectors,
and each vector's bad-direction mask. Every retained direction is active at
the selected slot and has exactly the required near-tight weight. These are
finite certificates; the greedy choice need not have minimum size.

`independent_audit.py` rebuilds the tensor using packed actual 3×3 matrices,
computes all ranks by exhaustive row spans, and computes all kernels by
exhausting 8-bit vectors. It imports none of the primary checker's Gaussian
or domain functions. It verifies the source-to-family mapping, every compact
certificate, and all full pair counts independently.

The input is the canonical frozen nine-family file at
`results/sl3_F_2/upper_trace_family_20261013/family_inputs702_717.json`.
All slot indices below are zero-based.

| Seed | Near directions | Forced zero slots | Count |
| --- | ---: | --- | ---: |
| 702 | 32 | 0,2,4,6,7,12,16 | 7 |
| 709 | 29 | 6,7,8,12,13,15,16 | 7 |
| 711 | 34 | 1,2,3,4,5,6,7,8,10,12,13,14,15,16,17 | 15 |
| 712 | 32 | 0,1,7,8,13,16,17 | 7 |
| 713 | 35 | 0,1,3,5,6,8,9,10,11,14,15,16,17 | 13 |
| 714 | 37 | 0,2,3,5,7,11,12,13,14,15,16,17 | 12 |
| 715 | 31 | 1,5,12,15,16 | 5 |
| 716 | 30 | 1,6,13,15,17 | 5 |
| 717 | 38 | 0,1,2,4,6,8,11,17 | 8 |

Seeds 709 and 711 also have empty-domain slots active at a tight direction,
so their exclusions do not require the global lower bound 17. All nine are
excluded by the two-zero consequence. This explains why tensor coefficient
equations were unnecessary for the independent geometric SAT refutations.

## Direct tensor-coordinate obstruction

There is a further certificate that does not use a global lower bound. Let
`P_t` consist of every ordered nonzero pair in `L_t` obeying the necessary
bad-set condition. Every possible nonzero summand belongs to
`{a_t⊗b⊗c:(b,c)∈P_t}`; a zero summand contributes zero in every coordinate.
If a tensor coordinate has value 1 in τ but value 0 in every one of these
permitted summands, the proposed decomposition is impossible. Indeed, its
sum would have value 0 in that coordinate. This argument allows arbitrary
zero factors, repeated factors, and any number of forced zero slots.

The primary checker ORs the coefficient supports of all permitted summands
and chooses the first missing target-one coordinate. The independent checker
rebuilds every pair domain, independently computes these supports, and checks
the actual 3×3 trace coefficient. Each of the nine families has such a
coordinate, so all nine are also excluded without the certified lower17:

| Seed | Coordinate (i,j,k), zero-based |
| --- | --- |
| 702 | (5,3,6) |
| 709 | (0,3,4) |
| 711 | (0,2,7) |
| 712 | (1,4,7) |
| 713 | (1,2,5) |
| 714 | (0,2,7) |
| 715 | (6,1,4) |
| 716 | (0,2,7) |
| 717 | (1,4,6) |

For this certificate it suffices to examine slots with `a_t(i)=1` and to
show that all their permitted pairs satisfy `b(j)c(k)=0`. Equality of τ
with a proposed sum then contradicts this one coefficient. All compatibility
tests remain consequences of the same tight and near-tight slice lemmas.
No complete classification of binary codes is used.

## Positive controls and reproduction

The primary and independent checkers each verify all 512 coefficients of
the original 19-term decomposition and five verified flip variants. In all
three trace modes, their actual opposite factors belong to the allowed
spaces and obey the pair condition. Thus 18 mode controls pass, including
cases with many tight and near directions.

From the repository root:

```
PYTHONDONTWRITEBYTECODE=1 python3 proofs/sl3_F_2/near_pair_cover/verify.py
PYTHONDONTWRITEBYTECODE=1 python3 proofs/sl3_F_2/near_pair_cover/independent_audit.py
```

This per-slot test retains less information than the full near-choice
system: it does not enforce a common choice of B or C for all active slots
at the same direction, and it does not enforce coefficient equations or
the opposite-mode rank floors. Passing remains only a necessary condition.
It is useful before expensive resynthesis and can also restrict surviving
factor pairs for constructive search.

The canonical [near-pair cell reconstruction tool](../../../code/sl3_F_2/reconstruct_near_pair_cells.py)
uses the affine hull of each finite local pair domain to solve the full
tensor equations and then checks actual domain membership. Its
[independent verification report](../../../results/sl3_F_2/near_pair_cell_reconstruction_20261013/VERIFY.md)
records complete enumeration of all 18 known 19-term family/mode systems,
with 1–18 free cells and exactly two 19-term solutions each. The nine
negative families fail an empty tight-active domain or affine consistency.

There is an equivalent partition formulation. Assign each selected active
near direction to B or C, and add the tight radical span to both sides.
If both resulting radical spans are proper, their annihilators contain
nonzero binary vectors b and c. These supply a pair obeying all selected
conditions. Therefore an empty pair domain is equivalent to every such
partition having at least one full eight-dimensional radical span. The
independent audit also checks every partition of each compact certificate,
up to exchanging the two colors. The largest certificate has 11 directions,
so this requires at most 1,024 partitions instead of 65,025 factor pairs.

This last formulation uses only explicit binary span witnesses: a full
binary radical span remains full after extending the scalar field. Thus
the same *fixed binary first-factor families* cannot be completed with
extension-field opposite factors either, provided the generic symmetric
near-tight lemma is used over that field. This does not exclude first
families with nonbinary coefficients and gives no algebraic-closure bound.

## Formal proof path

Use `Decomp.tight_slice` to derive membership in each finite allowed space;
use `Decomp.near_tight_slice` to prove bad-set disjointness. The finite
specialization can check all byte-valued covector pairs against the explicit
radical witnesses and derive that a selected slot's B or C factor is zero.
For the two selected slots, delete zero summands via the existing rank
restriction/deletion machinery and compose with the certified rank-17 lower
theorem. Alternatively, for seeds 709/711 compose one selected tight-active
slot with the elementary contraction-rank floor. Formalization ownership
remains with Agent3.

For the direct-coordinate certificate, instead prove for every active slot
that the finite necessary conditions imply `b(j)c(k)=0`, allowing either
factor to be zero. The decomposition coefficient equation yields 0, while
the actual coefficient of τ is independently and directly checked to be 1.
This is an alternative to both zero-summand deletion and rank-floor
composition, and may be the simplest finite formal specialization.
