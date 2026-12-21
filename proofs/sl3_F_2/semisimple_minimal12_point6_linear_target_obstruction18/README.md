# All 1,018 literal linear-target exclusions

All 1,018 `LINEAR_TARGET` representative records in the frozen SEM12 point-six static certificate family now have a composed Lean theorem. Every entry excludes an ordinary twelve-slot solution of the actual canonical tensor restriction in its displayed full outer-factor domains. The actual profile normalization, transport from an arbitrary decomposition to an entry, other certificate families and whole point-six exclusion remain separate.

## Mathematical statement and original factors

`Main.lean` defines `allLinearTargetCases : Fin 1018 → CheckedPlainLinearCase` and proves `all_linear_target_ordinary_impossible`. For an arbitrary entry, its premises are:

- Twelve original full first and third factors `af, cf : Fin 12 → Fin 8 → F2`.
- The 256 actual canonical restriction equations with that entry's twelve four-bit middle profiles.
- Membership of each original full outer factor in its displayed five-vector full eight-coordinate domain.

The conclusion is `False`. The factors may be zero, repeat, or use any full lifts in those domains. There is no independent matrix-completion assumption, added common-point equation, minor premise, or nonzero-factor assumption.

Choosing five coordinates for each original full factor gives the same original 300-vector `a[t,i] * c[t,j]`, indexed by `25*t + 5*i + j`. The generic coefficient theorem derives the 256 full scalar equations from these original factors. The packed-row theorem proves their exact Boolean encoding for arbitrary literal profiles and full basis vectors.

Each leaf's closed kernel proof checks the source indices it cites, matches every cited raw row and right-hand bit to the generic original-factor rows, and verifies that their XOR is `0 = 1`. Unused raw rows do not enter this criterion. The generic cited-row proof derives the contradiction directly from the original source equations. It does not use elimination failure or a solver result.

The canonical physical middle basis is `[1,4,64,128]`. The preserved `CanonicalTarget.lean` proves all 256 target bits equal the actual `tau` restriction using coordinate-unit equalities and the actual `tauTab` theorem. Thus the target in the final statement is the actual tensor restriction.

## Two immutable batches and their composition

The first batch contains the 942 records marked `diagonal_all_six = false`. Its already verified first leaf `[10,0,1]` was authenticated and reused; the other 941 leaves and collection were freshly compiled. The batch checks 943 exact export bytes, including its new collection and the preserved first leaf, and authenticates the canonical-target bytes while exporting every case.

The second batch contains the 76 records marked `diagonal_all_six = true`. All 76 static XOR witnesses actually cite only indices below 256. Its exporter explicitly rejects any witness citing an extra common-point row and reconstructs the unaugmented 256-row system. The same original-factor criterion therefore excludes these cases without added common-point hypotheses. Their 76 leaves and collection were freshly compiled.

The final composition uses the 942-entry block followed by the 76-entry block. Each checked record carries its kernel-proved good criterion and equality with the canonical target. The final generic proof uses these fields directly. No checked leaf was rebuilt during composition.

The reproducer also authenticates the frozen shards, verifies that both ordered case lists are distinct and disjoint, and checks their union equals exactly the 1,018 frozen `LINEAR_TARGET` keys. This authenticates the exported table against the supplied static data. The separate mathematical reduction from an arbitrary original decomposition to this table remains pending.

## Isolated verification evidence

| Gate | New sources | Seconds | Exact public gates | Receipt SHA-256 |
|---|---:|---:|---:|---|
| 942 plain representatives | 942 | 1477.022863 | 1884 | `e5a18cb3d2012b2f1541f34aa8a4f9e7e4756cb047fbb85de62c8c890b9dfa9b` |
| 76 flagged representatives, original rows only | 77 | 289.423086 | 154 | `9b029d833f417bfb1b9c15fb0144fe68a596942e87fc06effd8cdda147c36c65` |
| Full 1,018-entry composition | 1 | 5.133915 | 2 | `cb173ec298a988b9c177e570f10446ebaa200f9131fccb6f83011afc5154fc44` |

The receipts are preserved in their matching Lean directories `semisimple_minimal12_point6_plain_linear_targets18`, `semisimple_minimal12_point6_extra_linear_targets18` and `semisimple_minimal12_point6_linear_target_obstruction18`.

The final isolated composition authenticates 1,026 prior rebuilt objects, 1,049 formal source pins, 3,360 unique prior source/input/tool/object/log pins and 22 inherited cache objects. Every public gate has exactly `propext`, `Classical.choice`, and `Quot.sound`; new native premises are zero. Reproducers are `verify_sem12_plain_linear_targets_lean.py`, `verify_sem12_remaining_linear_targets_lean.py` and `verify_sem12_all_linear_targets_lean.py` in `code/sl3_F_2`.

All frozen previous source, input, object, log and receipt bytes were preserved. No solver or CNF was created and production was unchanged.

## Remaining scope

The frozen static family also has 6,974 minor-constant records, 76 active-line-zero records and 896 common-point records. The first minor record has its own actual original-factor Lean gate; the common-point family's finite profile/count checks have a separate conditional original-geometry bridge. Those results do not complete their actual original-decomposition application here.

The actual selected-count cover, profile normalization to 40 representatives, physical symmetry/whole-slot transport, full nonlinear minor chains, forced-zero instantiations and the whole SEM12 completion proof remain pending. The certified global rank interval remains 18–19. This package makes no extension-field rank claim and was not admitted as a production constraint.
