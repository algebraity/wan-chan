# Packed residual-pencil preparation

This is Python-only input preparation, not an accepted Lean cover or an independent peer review. It preserves the immutable full paired frames and six-core cover data byte-for-byte and invokes neither original verifier nor any compiler/solver/production tool.

The self-contained packed3x3 trace computation uses basis matrix codes `[2,4,8,32,64,128,17,272]`, quotient inputs `[1,4,128]` and off-radical inputs `[2,8,16,32]`. It reconstructs actual packed4x4 target slices `[576,4104,260]`, with entry `(i,j)` at bit `4*i+j`. For each of the59 original paired frames, it retains all four original products and all16 subset sums. The three coefficient words run in lexicographic order from `(0,0,0)` to `(15,15,15)`; flat index is `4096*frame+256*b0+16*b1+b2`.

Every existing positive4-minor tag was parsed separately and its four specified original stacked row/column vectors were checked to have rank4. There are241625 such positive tags. At the39zero tags, both full stacked ranks were checked to be exactly3; all39 complete frame/bit/matrix/profile records match the immutable input. Zero/repeated projected columns and all4096 ordered coefficient choices per frame remain present.

Prepared output: `.work/agent3/sem12_tight4_residual_pencil_literal_preparation/preparation.json`, SHA256 `ebe343a7219979591f2c5a061d805f40855a6d0242010445c2b2cbb4ed3dc4d0`; producer `code/sl3_F_2/prepare_sem12_tight4_residual_pencil_literals.py` is pinned in that output. This preparation completed at `2026-10-16T21:20:08.586711+00:00`. It is frozen for future input use.

Actual whole-frame normalization, original residual equations, encoded-to-field matrix semantics, complete finite Lean cover and all later full-lift/outside-completion arguments remain separate. No tight4/SEM12/global rank or extension-field classification follows from this preparation.
