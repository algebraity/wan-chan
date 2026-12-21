# Complete near-radical cover for the remaining middle-twelve orbit

For representative 8 of the [complete middle-twelve code cover](../flag_near5_twelve_first_code18/README.md), every actual thirteen-term restriction expression belongs to one of sixty-four explicit near-slice radical choices. Fifty-six choices have static linear impossibility certificates. The remaining eight choices form four pairs under interchanging the two opposite tensor modes. Thus four necessary branch queries, indexed **21,22,25,26**, cover the still-open representative-8 case.

This is a complete branch reduction and encoder, not a negative result for the four remaining queries. Its eight positive linear relaxations are sums of arbitrary slot matrices, not product decompositions. Independent review and formal composition are pending. No global minimum-six or original factor distinctness is assumed, and the certified global interval remains 18–19.

## First code and the six near slices

Use the existing canonical FLAG input x=1, radical input basis `W=[1,2,32,64]`, and opposite input quotient basis `Q=[2,4,8,16,32,64,128]`. The sorted selected first family for case 8 is

`[1,1,2,3,3,5,5,7,9,11,13,15,15]`,

with each value interpreted as its four evaluation bits on W. The two opposite factor families annihilate x and therefore have all 182 coordinates available on Q. This is the same full-coordinate convention as the reviewed base query; no opposite normalization is imposed.

The selected weights exceed the corresponding actual contraction ranks by exactly one at the following six inputs, and there are no tight inputs in W:

| Choice bit | Local W input | Physical input | Matrix rank | Selected weight |
|---:|---:|---:|---:|---:|
| 0 | 6 | 34 | 6 | 7 |
| 1 | 7 | 35 | 6 | 7 |
| 2 | 8 | 64 | 4 | 5 |
| 3 | 9 | 65 | 6 | 7 |
| 4 | 12 | 96 | 4 | 5 |
| 5 | 13 | 97 | 6 | 7 |

The data stores the full radical basis and direct actual rank for all fifteen nonzero W inputs, so these six and the absence of other tight or near inputs are completely checked.

## Necessary one-sided annihilation at a near slice

Let a matrix M of rank d be expressed as `M=U V^T` using n=d+1 selected terms. The matrix ranks of U and V are both at least d. Sylvester's inequality gives

`rank U + rank V <= rank M+n = 2d+1`.

Hence at least one of U,V has rank exactly d. Its column space contains the image of M and has the same dimension, so it equals that image. For the actual symmetric contraction, this image is the annihilator of its radical. Thus at least one entire active opposite family annihilates the radical at every near slice.

This argument permits zero selected summands and repeated factors. It does not assume which side annihilates the radical, and it does not require the other side to have larger rank. If both do, either choice is permitted. Choosing one valid side independently at each of six slices gives a complete sixty-four-case cover.

A choice bit one constrains the **second** factor family on every slot active at that near input; a zero bit constrains the **third** family instead. The base condition that both families annihilate x is retained. For each slot, intersect all of its chosen actual annihilator spaces. Data gives a basis of the resulting full eight-coordinate covector space and a complete independent list of homogeneous linear equations on the seven quotient coordinates.

Every allowed factor in that slot is an arbitrary vector of the specified space. The checker compares its basis span and the truth set of its defining equations on all 128 seven-coordinate vectors, for every slot and all sixty-four choices. No factor value is fixed and no independent transformation of a factor mode is used.

## Fifty-six static tensor-space contradictions

Fix a choice. Let U_t,V_t be the two allowed covector spaces at slot t. Every actual product contribution belongs to

`q_t tensor (U_t tensor V_t)`.

Therefore the actual 196-coefficient restriction tensor must lie in the linear span of

`q_t tensor u tensor v`

for every t and every pair of recorded basis vectors u in U_t and v in V_t. This is a necessary relaxation which allows arbitrary matrices in each slot; it never requires the actual slot matrix to be one of the generators.

For each of fifty-six choices, data supplies an explicit 196-coordinate linear functional h whose value is zero on every such generator but one on the actual target. These literal pairing identities prove that no product expression exists in that choice. No Gaussian search failure or rank estimate is used as the negative certificate.

For each of the other eight choices, data instead gives an explicit coefficient mask expressing the target in the generator span. These are positive controls for the relaxed linear system. They establish no rank-one factor assignment. The verifier checks these masks directly, without trusting completeness of a linear solver.

The eight remaining choices are exactly

`21,22,25,26,37,38,41,42`.

All fifty-six negative certificates are linear identities with binary coefficients. Their fixed-first-family consequences remain valid after a characteristic-two field extension, but no transfer of the binary code classification or global algebraic-closure bound is asserted.

## Four queries cover the remaining eight orientations

The actual tensor is symmetric in its last two modes, with the same selected first family. Swapping the entire second and third factor families changes every choice bit, so sends choice c to `63 xor c`. It preserves the exact target and all factor coordinates. The recorded complete pairs are

`(21,42), (22,41), (25,38), (26,37)`.

Data verifies literal equality of the first choice's second-factor domains with the complementary choice's third-factor domains, and conversely. Hence satisfiability is equivalent in each pair. The four representative branch queries 21,22,25,26 suffice.

This mode swap is applied to a whole factor family. It assumes no relation between the two families within a term and no symmetry of an individual rank-one summand.

## Exact branch circuit and free factor coverage

`query.encode_orientation(choice)` starts with the unchanged 196-coefficient case-8 query and its raw factor variables 1,...,182. It then adds only the independent linear equations defining the selected domains. For each slot/family and nonzero seven-bit equation row r, it enforces

`sum_i r_i raw_factor_i = 0`.

A row of weight one gives a negative unit. Larger rows use the exact XOR equivalence circuit from the base query followed by a negative unit. New auxiliary variables are allocated after the last base gate. All base clauses and gate identifiers are an exact prefix. There are no extra nonzero, distinctness, lexicographic, product-independence, frame, or opposite-extension restrictions.

Every factor choice in a recorded domain has a unique intended extension through its XOR gates. Every satisfying circuit assignment has its raw factor in that domain. Thus the branch circuit preserves the entire allowed affine preimage, including arbitrary free coefficients in all slot domains. The defining domain equations reduce the independent raw factor parameters to 124–126; no one of their values is selected.

All four representative instances have 2,118 variables:

| Choice | Clauses | DIMACS SHA256 |
|---:|---:|---|
| 21 | 7359 | `2c6e366437b3a8544fd5797b77f33605ce4966f70ad777775977156856dac0a2` |
| 22 | 7359 | `01acd0d3d7dcd5e3121cffeed2c12be64096cff8429b8bed11d836028ff9b667` |
| 25 | 7361 | `9e47084315a45ece813da0f9ddf468b6ac22eb23afc5cf61d08a80d8afc47359` |
| 26 | 7361 | `0b2d3878b0c5892d685577e743f42f965fced3f6516ec1a52fd43ddbd2cd2e76` |

The module exposes `verify_model(encoded, model)` to check every clause, all 196 product coefficients and every domain equation. The generic `build(first,choice,target=None,raw=None)` uses the same construction for positive controls. There are no solver calls or proof-history files.

## Positive controls and replay

For all eight surviving choices, the data has an explicit product assignment in its recorded domains, with its induced synthetic target. This tests every surviving branch circuit and its complete allocation without claiming to solve the actual target.

There are also two **genuine actual** rank-thirteen controls from the sharp FLAG witness and its whole-term reversal/last-mode swap. For each, the same emitter derives all of that control's tight and near inputs, selects valid radical sides using its actual factors, and checks every new equation and all actual 196 coefficients. Each resulting circuit has 1,847 variables and 6,279 clauses. These controls are not claimed to have selected middle weight twelve. They preserve the genuine restriction upper bound thirteen and validate the domain circuit on actual tensor coefficients.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_near5_twelve_near_domains18/verify.py`. Own replay passed in 4.344 seconds: all sixty-four cases, 212,992 complete domain-membership checks, 15,956 static separator pairings, all branch CNF hashes/prefixes/tails, eight synthetic product controls and both genuine actual controls.

- Data SHA256: `f0d21cd043927df13572a573745006a0b324f0ea48b424974f6edd04a428561f`.
- Encoder SHA256: `db862971a3b427331f31ab898494a4d91ae32b214f7dc3157128ff64275d9d4b`.
- Verifier SHA256: `c32107a6be6d2776a0d622add042334b50c10812348c2413b691a5374da4a5ce`.

Independent review, the formal near-slice/domain/CNF bridge, and any parent-owned RAM query outcomes are separate. No remaining orientation is declared impossible by this package. Its complete reduction is conditional on the reviewed actual middle-twelve first-code foundation; all earlier frozen sources remain unchanged.
