# Complete middle-ten first-code cover: sixty-four lists in ten actual orbits

Suppose an ordinary binary decomposition of the actual `sl3` trace tensor has at most eighteen terms, and a selected factor family is exactly thirteen-live on the radical W of a FLAG input x. Its restrictions to W belong, after an actual tensor automorphism and one permutation of thirteen whole terms, to one of the sixty-four explicit lists in `data.json`. The lists form ten actual stabilizer orbits, with representatives

`0,1,2,3,4,5,10,14,26,27`.

This package is a complete necessary first-factor cover. It refutes none of the sixty-four lists, classifies no restriction algorithms, and fixes no opposite factor coordinate. No solver is called. Independent analytic review passed; formal composition remains pending. The certified global rank interval stays 18–19.

## Full-decomposition premises and coordinate coverage

The [minimum-live profile](../flag_near5_live_profile18/README.md) gives eighteen terms: thirteen selected W-live slots J, and five other slots I. Both opposite families have weight five at x, with shared support I. Every opposite factor on J annihilates x, and every selected factor on I annihilates W.

The [reviewed hand theorem](../flag_minimal_live13_middle_ten18/README.md) now gives the selected point weights

`wt(x)=10, wt(y)=wt(x+y)=8`,

where y,x+y is the unique regular/regular pair in W. Its upper-ten proof is independent of a first-code enumeration. Exact ten composes that proof with the earlier reviewed lower-ten theorem. This cover uses the exact-ten corollary, and does not silently replace its lower-ten premise by the new upper bound alone.

Normalize x to `1=E12` by an actual tensor automorphism, with ordered radical basis

`W=[1,2,32,64]`.

The regular pair is local inputs 6,7, physically 34,35. A selected restriction covector is a nonzero four-bit evaluation mask q in 1,...,15; let n_q be its multiplicity. Zero does not occur on J by its definition. Repeated q and arbitrary full selected lifts annihilating W remain allowed.

Data gives an explicit actual automorphism for all twenty-one FLAG inputs and checks all actual tensor coefficients. Pulling the full decomposition back by this automorphism sends every opposite Ann(x) factor to a full Ann(1) factor. A permutation of the selected lists is always applied to all three factors of each whole term. No independent change of coordinates in opposite modes or global factor lexicographic order is imposed.

## Direct complete 11,520-element parameterization

We have thirteen selected W-live covectors, exactly ten odd masks because x is W's first basis input. Hence exactly three even nonzero masks remain. The two regular weights sum to sixteen. Each odd q contributes one to their sum; each even q contributes zero or two. Therefore every one of the three even masks evaluates one at local input 6. Their complete allowed values are

`beta in {2,4,10,12}`.

In particular n_6=n_14=0. These statements do not enumerate or assume the form of the three even columns; repetition is permitted.

The four existing rank-ten pencil capacities in W are

| Physical pencil | Annihilating nonzero local covectors |
|---|---|
| 34,64,98 | 1,6,7 |
| 35,67,96 | 3,13,14 |
| 35,66,97 | 5,11,14 |
| 34,65,99 | 6,9,15 |

At most three of the thirteen selected covectors vanish on each pencil. With n_6=n_14=0, the four odd pairs

`(1,7), (3,13), (5,11), (9,15)`

have respective totals t1,t2,t3,t4 at most three. At regular input 6 the first and fourth pairs evaluate zero and the second and third evaluate one. Its selected weight eight therefore says `t2+t3=5`, after subtracting the three even contributions. Since the odd totals sum to ten, `t1+t4=5` too. Each of these two pairs of totals must consequently be either (2,3) or (3,2).

There are four possible ordered total patterns. Each has two totals two and two totals three; splitting a total t across its ordered covector pair has t+1 choices. Thus each total pattern gives `3*3*4*4=144` splits. The three even columns are an unordered multiset from four allowed values, with `choose(6,3)=20` choices. The complete initial cover has

`4*144*20=11,520`

distinct multiplicity vectors. The verifier constructs every one directly from these parameters and verifies uniqueness. No prior scratch list or binary-code catalogue is read.

## Literal exclusions and the remaining sixty-four lists

The verifier reconstructs the actual contraction rank at all fifteen nonzero W inputs by direct 3-by-3 matrix arithmetic. A selected point weight below that rank is impossible. It also reconstructs all thirty-five W pencils, checks their exact existing seventy-orbit/336-automorphism witness, and applies their already certified ordinary pencil lower bounds. These point and pencil tests exclude 10,172 and 1,196 multisets, leaving 152. Each record has a specific violated input or pencil and its integer count.

The remaining completion condition excludes selected weight five at any of the four other commuting FLAG inputs, whose local masks are 2,3,4,5. To prove it, suppose the selected family B had weight five at such an input v. At x both opposite families A,C already have weight five. The near-five profile at v says one of A,C also has weight five there. That common family therefore has commuting triggers x,v. The [cross-trigger theorem](../flag_near5_cross_trigger18/README.md), followed by exact middle ten at each trigger, gives the double-ten configuration. It is impossible by [flag_near5_double_ten_residual18](../flag_near5_double_ten_residual18/README.md), whose full-extension reduction has independent analytic and root replay PASS.

This argument is specific to the full completion; it does not forbid weight five in an arbitrary bare rank-thirteen restriction algorithm. It excludes 88 more multisets. Exactly sixty-four survive all stated necessities. Their indices are fixed by lexicographically sorting the fifteen multiplicities. All fifteen point weights, the sorted thirteen-slot lists, and exact generic restriction-query sizes/hashes are recorded.

Selected weight four at a commuting neighbor is not excluded by this cover. Eight of the sixty-four lists have one such four; the other fifty-six have commuting-neighbor weights six or eight. No additional point constraint has been inferred from the count of cases.

## Ten actual orbits and explicit whole-term witnesses

The verifier enumerates exactly the sixteen actual tensor automorphisms fixing x=1. Each preserves W. The selected action is the literal covector pullback on the ordered W inputs; the two opposite full factors are pulled back by the same automorphism. Their seven-coordinate input complement is

`Q=[2,4,8,16,32,64,128]`.

Every opposite factor on J annihilates x, so these coordinates describe its entire full covector. Data records both input and covector quotient maps and an actual inverse automorphism. Replay checks all 128 full Ann(x) covectors, their inverse images, and all seven evaluation identities. Full opposite factor freedom is preserved in both directions; no product coordinate is fixed.

The sixty-four lists have these complete disjoint orbits:

| Representative | Orbit size |
|---:|---:|
| 0 | 4 |
| 1 | 8 |
| 2 | 8 |
| 3 | 8 |
| 4 | 8 |
| 5 | 4 |
| 10 | 8 |
| 14 | 8 |
| 26 | 4 |
| 27 | 4 |

For every one of the sixty-four cases, data gives a representative, actual automorphism, actual inverse, and thirteen-slot permutation. Pullback followed by that permutation sends the representative selected list to the case list exactly. The same permutation applies to all factors, including repeated selected factors. Applying the inverse automorphism and inverse whole-term permutation supplies the reverse correspondence. This is a literal cover, rather than an unrecorded equivalence search.

The sixty-four recorded CNF hashes refer only to the already reviewed generic `flag_near5_twelve_first_code18/query.py` function `build(fixed_first)`. Its name reflects its earlier use; this generic function imposes exactly the 196 actual restriction coefficients with all 182 opposite bits free for any thirteen nonzero selected masks. The cover does not call its twenty-case `encode_case` API. No new branch query or necessary completion floor is silently added. A positive model of such a generic query remains only a restriction algorithm and requires further completion analysis.

## Replay and status

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_minimal_live13_middle_ten_codes18/verify.py`.

Data SHA256: `08bd58af9e92bd8232427b3621e82750dbe8d099d2a2ebddbda04ed76cab5861`.

Verifier SHA256: `79c68c9cdd351d5fc7559545fbfd938a95f5f66f285f980d2db84dc3f76a1dc9`.

Own replay passed in 4.05 seconds. It rebuilds every source and exclusion, all thirty-five certified pencil witnesses, twenty-one physical FLAG normalizations, the complete sixteen-element stabilizer, ten complete orbits and sixty-four whole-term witnesses. It checks 24,064 actual automorphism tensor coefficients and 14,336 full opposite covector evaluation identities. All frozen dependencies are unchanged.

Independent analytic replay passed in 4.16 seconds; its [review](ANALYTIC_INDEPENDENT_REVIEW.md) and `analytic_independent_audit.py/json` independently check the complete source keys, all survivors, actual transport and full opposite freedom. Data and primary verifier pins are unchanged.

Lean semantics remain pending. The cover uses binary incidence, the existing binary lower-ten proof and the binary double-ten obstruction. It gives no extension-field classification, rank-thirteen restriction refutation, full ordinary eighteen-term witness or global rank-nineteen conclusion.
