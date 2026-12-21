# Complete twenty-code cover for the FLAG middle-twelve branch

Suppose the actual binary `sl3` tensor has an ordinary decomposition of length at most eighteen and one factor family B is exactly thirteen-live on the radical W of a FLAG input x, with B(x) of weight twelve. After an actual tensor automorphism and a permutation of the thirteen W-live terms, its restrictions to W are one of the twenty explicit lists in `data.json`. Every such completion supplies a satisfying assignment of the corresponding 196-coefficient query in `query.py`.

This package is a complete necessary case cover and coefficient encoder. It contains no negative solver result and excludes none of the twenty cases. A satisfying restriction algorithm need not extend to eighteen terms. The genuine FLAG restriction rank remains thirteen, and the certified global interval remains 18–19. All opposite factor lifts relevant to this restriction remain free.

## Existing mathematical premises

The dependencies pinned in `data.json` are the [near-five profile](../flag_near5_live_profile18/README.md), [four-pencil count](../flag_minimal_live13_high_count18/README.md), [paired-input necessities](../flag_minimal_live13_pair_weights18/README.md), and [commuting cross-trigger](../flag_near5_cross_trigger18/README.md), together with the already certified ordinary pencil bounds. No global minimum-distance, original-factor distinctness or code catalogue premise is used.

The near-five profile gives length exactly eighteen. Writing J for the thirteen B-live slots and I for the other five, both opposite families have weight five at x with common support I. Every opposite factor in J annihilates x. The five B factors in I annihilate W. In particular all selected B weights on W are determined entirely by the thirteen nonzero restrictions in J.

Transport x to the physical input `1=E12`. The ordered radical basis is

`W=[1,2,32,64]`.

The twenty-one actual FLAG transports in the data preserve this ordered convention; their full tensor identities are checked. Therefore normalizing x loses no physical FLAG or factor-mode case. A selected mode may be placed first by the symmetry of the actual tensor, with its opposite two modes treated symmetrically.

A restriction covector q is its four evaluation bits on this W basis. Write n_q for its multiplicity, with q=1,...,15. No q=0 occurs in J. Repeated q are permitted throughout. We have `sum n_q=13` and

`sum_(q odd) n_q=12`.

## Four exact pencil capacities

The following physical pencils have certified ordinary restriction rank ten. Their local coordinates and annihilating nonzero W covectors are:

| Physical points | Local points | Zero covectors |
|---|---|---|
| 34,64,98 | 6,8,14 | 1,6,7 |
| 35,67,96 | 7,11,12 | 3,13,14 |
| 35,66,97 | 7,10,13 | 5,11,14 |
| 34,65,99 | 6,9,15 | 6,9,15 |

In a thirteen-term restriction, at most three selected covectors can vanish on any of these pencils. Summing these four capacities gives

`12 + 2(n_6+n_14) <= 12`.

Thus n_6=n_14=0. The odd covectors form the four disjoint pairs

`(1,7), (3,13), (5,11), (9,15)`.

Each pair has total multiplicity at most three, and their totals sum to twelve. Each pair therefore has total exactly three. Precisely one even, nonzero covector beta occurs, of multiplicity one.

At local inputs 6 and 7, the twelve odd columns each contribute six evaluations equal to one, independently of their splits within the four pairs. The two selected point weights are both `6+beta·6`. These physical inputs are 34 and 35, the regular pair in W. The reviewed paired-input theorem excludes selected weights (6,6), so beta·6=1. Together with beta not in {6,14}, this leaves exactly

`beta in {2,4,10,12}`.

For each pair `(a,b)` choose n_a in {0,1,2,3} and put n_b=3−n_a. Consequently there are exactly `4^4 * 4=1024` possible multisets before the remaining necessary inequalities. This is a direct parameterization, not a claim of completeness for a previously generated list.

## Static exclusion of 1,004 multisets

The verifier reconstructs all fifteen nonzero W inputs and all thirty-five two-dimensional W subspaces. For each input it computes the actual contraction rank, four or six, by direct 3×3 matrix arithmetic. The selected weight must be at least that rank. For each pencil it checks the existing witness `orbit_index*336+automorphism_index` against the immutable seventy-orbit table, its physical transport and certified rank eight or ten. At most `13−pencil_rank` columns may vanish on it.

These point and pencil necessities discard 876 and 104 multisets respectively, leaving 44. Every discarded record carries an explicit violated input or pencil with its integer count.

For each of the other four commuting FLAG inputs in W, of local coordinate v in {2,3,4,5}, the cross-trigger gives the further implication

`B(v)=5 => B(v+1)=12−5=7`.

Indeed the weight-five profile at v forces one of the original opposite weight-five families to repeat weight five at x and v. Its minimal-live opposite mode must switch; the cross-trigger formula for the remaining selected B weight is exactly k−5 with k=12. No conclusion that two families share a restriction minimum is assumed.

Twenty-four more multisets have B(v)=5 and a different paired weight; their records give v and the offending value. Exactly twenty necessary first-code multisets survive. Four have no other commuting FLAG weight-five input, and sixteen have a paired (5,7) trigger. All twenty survive every inequality used here; no sufficiency is asserted.

The output is a sorted thirteen-slot list for each multiset. Any actual list is put in that order by a simultaneous permutation of all factors in J. This term permutation preserves the tensor equations. There is no imposed global factor lexicographic order and no independent change of coordinates in opposite modes.

## Exact 196-coefficient query and all free opposite factors

For J, the opposite factors annihilate x. They are therefore arbitrary seven-coordinate covectors on V/<x>. Choose the ordered physical input complement

`Q=[2,4,8,16,32,64,128]`.

For each of thirteen terms t, the query has independent bits U[t,i], V[t,j], i,j=0,...,6. These are all 182 opposite-factor coordinates. They are not restricted to be nonzero or distinct. No inverse, diagonal compatibility, frame normalization or common-extension choice is imposed.

For fixed q_t in the twenty-case list, the exact equations are

`sum_t q_t[k] U[t,i] V[t,j] = tau(W[k],Q[i],Q[j])`

for all k=0,...,3 and i,j=0,...,6: exactly 196 coefficients. The right side is rebuilt from the actual matrix bracket and trace. Since the actual restriction and all these opposite factors annihilate x in both opposite modes, the equations determine the entire W×V×V restriction. Every actual eighteen-term completion yields these equations by deleting the five selected factors annihilating W. A SAT result supplies only a thirteen-term restriction algorithm with this first family.

Raw variables 1,...,91 encode U, in term-major order; 92,...,182 encode V. One AND gate is allocated for each of 637 products U[t,i]V[t,j]. It has the three exact clauses

`(-a,-b,z), (a,-z), (b,-z)`.

For each coefficient the contributing product gates are combined by a chain of XOR gates with clauses

`(a,b,-z), (-a,-b,-z), (a,-b,z), (-a,b,z)`.

A final positive or negative unit fixes the actual coefficient. Both gate encodings are equivalences: every valid input has its intended extension, and any satisfying gate assignment has the stated polynomial value. No other clauses are emitted. The twenty instances have 2,044–2,191 variables and 7,007–7,595 clauses. Data records the exact DIMACS SHA256 of each instance; the checker independently reconstructs its complete gate and clause sequence and every coefficient polynomial.

API: `query.encode_case(index)` returns the twenty frozen actual instances for index 0,...,19. `query.verify_model(encoded, model)` checks every CNF clause and all 196 raw product coefficients. `query.build(first,target=None,raw=None)` exposes the same circuit for controls; omitted target always means the actual restriction. The module contains no solver calls or proof-history output.

## Genuine and per-instance positive controls

The original sharp rank-thirteen witness is pinned from `results/claude_rank17_20261010/constraints/flag_centralizer_rank13_witness.json`. Its opposite entries are coefficients in the covector basis `[128,16,8,4,32,192,2]`; they are converted to full binary covectors and then evaluated on Q. They are not mistakenly interpreted as evaluations on that old list. The converted witness satisfies all actual 196 coefficients and all 6,027 clauses of its query. Reversing whole terms and interchanging the last two modes gives a second genuine actual control, also checked coefficient by coefficient. Neither control is asserted to have selected middle weight twelve or to extend to a full eighteen-term algorithm.

Each of the twenty case circuits also has a deterministic synthetic control with its exact selected family and arbitrary free opposite vectors. Its induced target checks every gate, clause and product coefficient with the same variable allocation. These controls test every case-specific circuit; they are explicitly synthetic and make no actual-tensor existence claim.

## Frozen replay and status

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_near5_twelve_first_code18/verify.py`. The replay writes `verification.json` and invokes no solver. It checks all 1,024 cover records, all forty frozen query/control hashes, both genuine controls, all complete gate sequences and 19,968 actual automorphism coefficient identities.

- Data SHA256: `9da98fdb591429acd06104a90e9bf578762b63a160f70b27f328f0f1709a6b49`.
- Encoder SHA256: `128462473b23aa580734af6c9fccee5130d0d21053360e0142c037b2413be0dc`.
- Verifier SHA256: `012b9345d8a03da962a35121cc3e29237772190af2bd4b71a7719b3d3b517cba`.

Independent review passed in 4.22 seconds; see [INDEPENDENT_REVIEW.md](INDEPENDENT_REVIEW.md) and [independent_audit.json](independent_audit.json). Formal composition is pending. No solver campaign is launched by this package, no negative case is reported, and production admissions remain Agent1/Agent3 work. The isolated middle-ten, middle-eleven and middle-twelve branches remain open except for separately proved conditional subcases.
