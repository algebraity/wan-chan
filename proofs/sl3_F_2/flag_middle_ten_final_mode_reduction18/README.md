# Compact complete FLAG middle-ten representatives0 and10

This supplement gives a smaller complete proof for the same two conditional ordinary-completion obstructions as [the frozen final-near-lines package](../flag_middle_ten_final_near_lines18/README.md). It replaces the old common-outside-covector capacity tests with explicit linear duals and three simple necessary bounds. It preserves the original final32 single-minor leaves. It does not claim a global rank bound; the certified interval remains18–19.

Use the previously reviewed near-five completion context at the actual FLAG input x=1. The selected family has its prescribed thirteen nonzero radical covectors, indexed0 or10 in the complete first-code cover. The two opposite families each have weight five at x. Their inside thirteen full factors annihilate x, and their outside five restrictions to `W=span[1,2,32,64]` are common covectors evaluating one at x. All seven other coordinates of every inside full factor remain free subject to the displayed necessary domains. No opposite coordinate transformation or full-lift choice is made.

## Simple bounds and their acyclic prerequisites

Each of the two opposite families has own-W live count at least sixteen by [the strict/live-sixteen theorem](../flag_near5_commuting_strict_live16_18/README.md). At most five live terms are outside the selected thirteen-slot block, so its inside W-live count is at least eleven.

For quotient inputs `v=1,...,7`, let `y=lin([2,32,64],v)` and write j for the inside evaluation weight. The full paired weights at y and y+x are `j+5e` and `j+5(1-e)` for a common outside bit e. Their actual rank pairs are

`(4,4),(4,4),(6,6),(4,6),(4,6),(4,6),(6,4)`.

The strict theorem makes every full weight greater than its actual matrix rank. In the first two pairs all four inputs are commuting FLAG neighbors of x; [the earlier commuting-trigger exclusion](../flag_commuting_any_near5_pair18/README.md) also forbids weight five there. Consequently the seven uniform inside floors are

`[6,6,7,5,5,5,5]`.

The data checks all196 possibilities for a quotient input, j in0..13 and e in0..1. This is a uniform consequence, so no eight-way common-outside-line split is needed. These prerequisites precede the full FLAG near-five exclusion and do not use its final master conclusion.

Both first lists have selected weight six at the three FLAG inputs with W-local masks2,3,5. Each commutes with x; pairwise commuting is unnecessary. The [FLAG slack-line theorem](../flag_slack_lines18/README.md) gives a nonzero one-dimensional restriction in each opposite mode and at least two nonzero restricted columns among its six active slots. All inside factors annihilate x, hence each line has exactly seven choices on the corresponding radical. The activity bound used below is precisely the necessary support-at-least-two statement. Zero and repeated original full factors remain allowed.

## Complete domains and static classification

The six near-tight selected slices have all64 orientations of an annihilating opposite mode. Tight slices constrain both modes. Every resulting full domain is an actual radical annihilator intersection; all full lifts are kept.

For each near orientation that survives its base test, the selected mode table covers every one of the343 ordered triples of seven radical lines. A line upper space includes zero restrictions. At a selected active slot, intersect the full base domain with the three chosen line preimages. A table is omitted only if one completely covered mode already excludes the entire orientation.

`domain_catalogue.json` preserves the formal exporter's2226 exact raw-equation/basis records and IDs. Seven-bit masks b denote full covectors2b. For every record the checker enumerates all128 quotient covectors, proves equality between its equation kernel and basis span, and recomputes eleven Boolean statistics: seven possible point evaluations, W-live and three possible radical activities. Distinct raw equation lists can present the same subspace; none is discarded. Every catalogue ID is used by the reconstructed complete base/mode tables.

A SIMPLE leaf contradicts inside-live11, one of the seven point floors, or FLAG-six activity2. A LINEAR leaf supplies a196-bit functional of the actual `tau(W,Q,Q)` coefficients, `Q=[2,4,8,16,32,64,128]`, equal to one on the target and zero on every allowed product generator. In a chosen-mode line leaf the other mode retains its entire **base near domain**; no unmentioned line is imposed there.

| representative | base linear | base simple | orientations needing line tables | mode SIMPLE | mode linear | retained mode choices |
|---:|---:|---:|---:|---:|---:|---:|
|0|8|44|12|4666|104|32|
|10|32|20|12|4746|16|40|

There are28 selected343-mode tables in total. Their9412 SIMPLE leaves comprise8856 live bounds,540 point bounds and16 activity bounds. The activity leaves occur only in representative10, orientation9 on V and orientation54 on U, eight each. No generic old capacity predicate, pencil capacity or common-I-line case split is invoked.

Only representative0 orientations26/37 and representative10 orientations13/50 retain both modes. Their retained mode sets equal the original `U_survivors` and `V_survivors` exactly, using original line-choice indices. Thus all ordered remaining pairs are explicit and retain their original full domains. The checker verifies224 static pair duals and the original32 single-minor contradictions, all in representative0. It does not modify those frozen certificates or their parent sources. Complete affine-preimage converses and Boolean minor-XOR identities in those32 leaves are replayed using the parent checker. Their square reductions have F2 scope only.

Combining the exact64 near choices, each selected complete343 table and every retained ordered pair excludes both conditional representatives. All full factor coordinates, zero factors and repetitions allowed by the necessary completion context remain covered.

## Replay and immutable status

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_middle_ten_final_mode_reduction18/verify.py`.

The checker verifies44412 literal generator/dual pairings, all2226 full annihilator preimages and all196 scalar-floor cases. It calls no solver and does not overwrite any frozen parent artifact. The new data pins mathematical sources, parent static data, the shared domain catalogue and the static input witnesses; mutable READMEs and operational receipts are not dependencies.

Data SHA256: `d9aa88a8b48b65cc0970d0068ac704583e871f0ac5aa17552d5f88de72c130d6`.
Verifier SHA256: `9af44cb067a9a93f7651068ea4adab73e46f1a3a76221733c809aebd4cc0b52a`.
Catalogue SHA256: `a398eabc5a503f14441c12901b791ce5baa5f94f3059d6d2d35186f2c802ff63`.
Static witness input SHA256: `7b62c1c150f153310556d634e9c2d7eeb30ed44d49fa318d7e7ae6845e629eff`.

Primary freeze and ordinary replay pass in17.318/17.027 seconds. Independent review passes in4.800 seconds, audit `960c2239b93b004e51935ee02d196a40dac2fae7df8ec2f86f4863c90a09b132`, receipt `9b59ce1b7e8fe4b85f8134a4a87581c28ecbe070919da249befe49c34be79525`. The new compact Lean composition is pending. The earlier full analytic two-representative proof remains frozen and independently reviewed.
