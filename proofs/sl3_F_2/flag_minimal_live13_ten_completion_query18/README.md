# Free-factor/common-line completion queries for the middle-ten FLAG cover

This package strengthens the exact 196-coefficient FLAG restriction queries by necessary scalar conditions for an eighteen-term completion. It uses the [independently reviewed complete middle-ten cover](../flag_minimal_live13_middle_ten_codes18/README.md): sixty-four first-factor lists in ten actual orbits. Every one of the 182 opposite factor coordinates and all six common-line bits remains free. The circuit encodes no inverse, independent mode normalization, frame choice or fixed full extension.

These are necessary completion relaxations. No query result or branch refutation is claimed. A positive model need not lift to the full tensor. Independent encoder review and the parent replay have passed. Formal composition remains pending, and the certified global interval stays 18–19.

## Exact restriction and common outside block

Normalize the selected minimum-thirteen-live family B to the first mode, with FLAG input x=1, radical basis `W=[1,2,32,64]`, and opposite quotient input basis `Q=[2,4,8,16,32,64,128]`. Its fixed first family is one of the sixty-four thirteen-slot lists; repetitions are retained. On the thirteen selected live slots J, both opposite families annihilate x and thus have exactly seven independent full coordinates per slot. The base query imposes precisely

`sum_(t in J) q_t[k] A_t[i] C_t[j] = tau(W[k],Q[i],Q[j])`

for k=0,...,3 and i,j=0,...,6. All 196 actual coefficients and the 182 raw factor-bit identifiers are the unchanged generic encoder from [the original fixed-first package](../flag_near5_twelve_first_code18/README.md).

On the other five slots I, each opposite family's restriction to W is a common covector with value one at x. Its other three evaluations are arbitrary bits. For each of the two families, introduce three independent common-line bits ell, with **no chosen value**. These six variables represent every possible pair of common W covectors; their extensions outside W are not encoded or fixed.

Write `U=[2,32,64]` for the quotient input basis of W/<x>. These are Q coordinates 0,4,5. For a nonzero three-bit input v, let j(v) be the selected opposite family's inside weight on J, and ell(v) the linear evaluation of its three free common-line bits. At the physical input y=U(v) and its partner y+x, the exact full weights are

`j(v)+5ell(v), j(v)+5(1−ell(v))`.

Only these evaluation consequences of the outside five slots are imposed. No outside frame columns or their extensions are guessed.

## Necessary inside scalar conditions

The [strict-commuting theorem](../flag_near5_commuting_strict_live16_18/README.md) gives full opposite weights strictly larger than the actual matrix rank at every nonzero y in W distinct from x, because each opposite family has weight five at x. It also gives opposite W-live count at least sixteen, hence at least eleven nonzero J restrictions to W/<x>.

There is a further neighbor-FLAG improvement. If either opposite family had weight five at another commuting FLAG input, that family would repeat five at the two inputs. Exact middle ten at both triggers and the [double-ten obstruction](../flag_near5_double_ten_residual18/README.md) exclude this. Thus at each of the four neighbor FLAG inputs, both opposite full weights are at least six, rather than merely five.

The seven literal matrix-rank pairs on y,y+x are

`(4,4), (4,4), (6,6), (4,6), (4,6), (4,6), (6,4)`.

The first two are FLAG/FLAG, the third regular/regular, and the remaining pairs SEM/regular in the displayed order. Substitution in the paired-weight formula gives these complete necessary conditions for each opposite family:

| Quotient input v | Unconditional j(v) floor | Additional common-line condition |
|---:|---:|---|
| 1,2 | 6 | none |
| 3 | 7 | none |
| 4,5,6 | 5 | ell(v)=1 implies j(v)>=7 |
| 7 | 5 | ell(v)=0 implies j(v)>=7 |

The live condition is `#{t in J : A_t|W !=0}>=11`, and the same for C. Since all J factors annihilate x, this predicate is exactly the OR of their three raw bits in coordinates 0,4,5. It covers zero projections and repeated vectors without an extra assumption.

All actual ranks are reconstructed from the 196 target cells in the replay. For all 196 possibilities (seven input pairs, two common-line values, fourteen inside counts), the checker verifies equivalence between the table and the literal full paired-weight lower bounds. The same three common-line variables are used across all seven inputs, so their linear consistency is preserved. No independent line value is supplied at each input.

## Exact gate and counter semantics

For each case, the base coefficient clauses and all their raw/gate identifiers form an exact prefix. Six new free line variables are allocated afterward. Linear input evaluations and ell(v) use full-equivalence XOR gates. Point-inside counters use the thirteen corresponding evaluation bits; each live-inside counter uses thirteen exact OR3 gates.

All threshold counters in this package are **equivalences**, not one-direction auxiliary counters. Let p_j mean at least j among a prefix and append a bit b. The next threshold is

`q_j = p_j OR (b AND p_(j−1))`.

For the interior recurrence, one new variable q has four clauses

`(-p_j,q), (-b,-p_(j−1),q), (-q,p_j,b), (-q,p_j,p_(j−1))`.

At j=1 this is an exact OR gate, and at the new maximum j=i it is an exact AND gate. The initial threshold is the first input itself. Induction on the prefix proves that every allocated variable has its intended at-least meaning, every raw input assignment has an intended extension, and any satisfying extension has exactly those values. Point counters are truncated at seven and live counters at eleven; higher thresholds are unused and unnecessary.

The required point floors and live-eleven thresholds are positive units. The mixed conditions are `NOT ell(v) OR T7` for v=4,5,6, and `ell(v) OR T7` for v=7. Together there are twelve guard clauses per opposite family, twenty-four per case. These guards do not select ell. XOR gate truth tables, the three-input threshold recurrence truth table and OR3 are checked exhaustively at the gate level.

The replay reconstructs all counter records, all their input polynomials, every recurrence argument, every auxiliary variable and the exact multiset of tail clauses. There are no additional clauses. This retains the complete preimage of all factors and line bits satisfying the stated necessary conditions; no raw factor value is chosen.

## Complete sixty-four cases and ten actual orbits

`query.encode_case(index)` emits the strengthened actual query for any index 0,...,63, with all completion guards enabled. The ten representatives are

`0,1,2,3,4,5,10,14,26,27`.

The existing actual automorphism/whole-term cover also transports these strengthened queries. The same actual h acts on all full factors. A common W covector has four-bit form `(1,ell)`; its pullback still has first bit one. Its other three bits transform **affinely**, not necessarily by a homogeneous three-dimensional map, because h may add x to a quotient input. Data gives all eight line images for each of the sixteen stabilizer elements. Both opposite common covectors transform independently by this same affine action, so all six line bits remain covered.

The checker verifies every line action on all sixteen W inputs, its eight-value bijection and preservation of the literal full point floors. The J-live count is invariant under actual W pullback and whole-term permutation. Consequently any satisfying strengthened case transports to the corresponding representative and back, with the intended gate extensions recomputed. No linear action on auxiliary gate variables is assumed.

The sixty-four queries have 3,209–3,503 variables and 11,371–12,547 clauses. Data records every exact CNF SHA256 and case list. A SAT model is checked by `query.verify_model` against every clause, all 196 raw products, every threshold value, every line condition and both inside-live counts. It remains a restriction/completion relaxation, not a full eighteen-term tensor witness.

## Positive controls and their distinct scope

There is a **full-guard synthetic product control for each of the sixty-four cases**. Its inside projected code has nonzero multiplicities

`[1,1,0,1,3,3,2]`,

plus two zero columns, and common line ell=7. Its seven inside weights are `[6,6,8,9,5,5,5]`, and its nonzero count is eleven. Arbitrary independent coordinates annihilating W are added to obtain full seven-bit opposite factors. The selected first family is the exact case list. Their induced 196-coefficient target is explicitly synthetic. Every guard, factor product, counter and clause is checked. These controls demonstrate feasibility of the scalar conditions and circuit allocation; they are not actual tensor algorithms.

There are also two genuine actual C13 controls from the sharp rank-thirteen FLAG witness and its whole-term reversal/last-mode swap. For these controls the **completion-only guard clauses are explicitly disabled**. Every actual product coefficient and every counter/XOR/OR gadget remains present and is checked on the genuine factors, with arbitrary displayed line bits. These controls validate the actual coefficient target and gadget semantics. They do not assert that a bare C13 witness satisfies the new completion requirements. Their metadata marks `completion_guards_enforced=false`; no disabled-guard control is counted as a full strengthened-query SAT result.

This distinction preserves the genuine sharp restriction upper bound thirteen. The standard `encode_case` API always enables the completion guards. The generic `build(first,target=None,raw=None,lines=None,enforce=True)` exposes the disabled setting only for explicit controls.

## Frozen replay and status

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_minimal_live13_ten_completion_query18/verify.py`.

- Data SHA256: `9949d9c9d04a60d7961dae1f36388eb84bade03161f8e0ecf8ee1a7d05bf7275`.
- Encoder SHA256: `2198f222fa9b5e0bba4696a0d518cf839f82f027179c03ba646929ffbc4d90af`.
- Verifier SHA256: `6ebf26b7eb475b36c03b5ead33e8288ba5bee929b8a0a212b41298c5e18475e0`.

Own replay passed in 9.846 seconds. It checks all sixty-four actual hashes and prefixes/tails, 1,024 full counter records, all common-line affine transport tables, sixty-four full-guard synthetic controls and two genuine actual gadget controls. It invokes no solver and writes no proof history. The [independent review](INDEPENDENT_REVIEW.md) passed in 15.724 seconds, and the parent replay passed in 24.836 seconds. Formal cover/CNF composition and parent-owned bounded RAM outcomes remain separate. No remaining middle-ten branch or global rank-eighteen expression is refuted by this package.
