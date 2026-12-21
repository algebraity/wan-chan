# Complete selected point-six count diagnostic for SEM12 rank seven

This is a **count-only necessary-cover diagnostic**, not a tensor algorithm, full rank-seven contradiction, solver result, or production packet. Under the reviewed analytic no-FLAG-five premise, it checks what the new selected pencil-live floor ten says about the remaining SEM12 point-six first profiles. All full factor lifts remain free; the full selected rank-eight case is untouched.

Normalize the actual semisimple input to `x=64`, with `W=[1,4,64,128]`. The selected family has twelve nonzero restrictions `q_j in W*`, retaining repeated masks. Its point weight at `x` is six. In the rank-seven case its full selected inside kernel is one of twelve actual inputs: six FLAG and six SEM, in pairs sharing one of six actual two-planes `U=W_x intersect W_v`.

The complete replay gives:

| Necessary stage | First profiles remaining |
|---|---:|
| All twelve-column multisets of selected point weight six | 1,585,584 |
| All fifteen actual point matrix floors | 32,953 |
| All thirty-five actual pencil floors inside W | 853 |
| No weight five on the three FLAG inputs inside W | 268 |
| At least one rank-seven candidate U with selected live at least ten | 183 |

Thus **85 of the 268 conditional profiles cannot have selected full inside rank seven**. Since the independent inside full-rank theorem gives rank at least seven, a full tensor completion of one of these profiles would have selected full inside rank eight. This does not exclude the profile from the full rank-eight branch.

No individual physical rank-seven kernel is eliminated across all profiles. Each of the six candidate pencils has sixty surviving profiles: fifty-two with selected live ten and eight with selected live eleven. Before applying the ten-live floor, each pencil has 115 profiles of live eight and 93 of live nine. Among the 268 profiles, 85 admit no pencil, 48 admit one, 114 admit two and 21 admit four. There are 360 surviving ordered profile/pencil pairs, or 720 profile/kernel pairs because each pencil has one FLAG and one SEM kernel candidate. These are necessary count survivors, not full tensor controls.

## Complete count coverage

The eight nonzero `W` covectors with `q(x)=1` have total multiplicity six; the other seven nonzero covectors also have total multiplicity six. Their multiplicity lists are independently arbitrary weak compositions. There are

`binomial(13,7) * binomial(12,6) = 1716 * 924 = 1,585,584`

ordered pairs of compositions. This gives a bijection with the original multisets; no nonzero covector type is discarded and no multiplicity bound is assumed. Whole-term permutations justify representing a first family by its fifteen multiplicities only. This does not normalize any full covector extension.

The [C++ replay](count.cpp) enumerates this full set directly. It rejects 1,552,631 point-floor failures and 32,100 further pencil-floor failures. Of the 853 survivors, exactly 585 have weight five at one of the three actual FLAG inputs. The remaining sorted 268 lists have compact-JSON SHA256 `6fbc7e73771fcadfc28520004b19d164533662c008b8e96d75396f9ef6128528`, agreeing with Agent2's separately generated weighted-pencil cover. The present replay does not read that scratch list or its enumerator.

The Python [verifier](verify.py) builds the actual point and pencil input from direct three-by-three matrix multiplication and the inherited pencil-witness table. It compiles the pure finite counter into `.work`, checks the returned sets and all survivor inequalities, then computes the selected live count on all six actual pencils. The data retains all 853 broad profiles, all 268 conditional profiles and every per-profile pencil/kernel filter. Twenty-eight actual normalizations are checked on all 512 tensor coefficients and on the whole FLAG set, so the canonical count statement transports to every actual semisimple input.

## Scope of the tensor inputs

The selected live floor ten comes from [the reviewed rank-seven selected-pencil theorem](../semisimple_minimal12_rank7_selected_Ulive10_18/README.md). Both opposite families are also at least ten-live by the separate reviewed theorem, but this first-family count check cannot test their unknown columns. It does not assert that any surviving profile/pencil pair can satisfy those two additional floors or the tensor equations.

Removing FLAG-five profiles explicitly uses [the analytic universal FLAG-five exclusion](../flag_near5_exclusion18/README.md), whose full Lean composition is still separate. Without that input, the complete point/pencil cover has 853 profiles. There is no global minimum-six premise: weight-four and other weight-five semisimple inputs are retained wherever allowed by the displayed constraints. Full factors, zero restrictions on smaller subspaces and repeated covectors are not removed. No SEM13 claim is made.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18/verify.py`.

- Data SHA256: `959685faf8bc07b68ae683a45513329dddfc07777834ebfa4f433bb19c8bf7a7`.
- Python verifier SHA256: `d4b89bcf4f77719512a51b66627c3704f7e6090900fcc6dd0e4f9316f69d69da`.
- C++ counter SHA256: `b6e5764d2f5390b8c182f76cf3fe3b73ff60efb13e157bfad4c600027473341e`.

Local replay passes. Independent review and any desired Lean count-cover formalization remain pending. The certified global ordinary interval remains eighteen to nineteen.
