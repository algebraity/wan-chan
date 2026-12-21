# Agent4 independent review

**PASS.** Primary data `06620f5acd611f1159ccccc796d46d871971df3bab9544e1551c9f9397557102` and verifier `724812166120a4c0f7e95f8f0e3edb1957cd732602d8db5d394d57f21f2e01f5` remain unchanged.

The exact-span proof is sound. At the common point `y_A` of the outside `A` kernel and active `A` line kernel, only remainder terms contribute to the full `A=y_A` matrix slice. Therefore its full last-factor image `Ann(W_yA)` and the fixed actual image `D` both lie in the full `C_R` span. The reviewed exact-five result gives dimension five. Since `D` contains a covector nonzero at `y_A`, the sum with the matrix image is five-dimensional and equals the full remainder span. This identifies `C_R`, the mode **opposite** the source active `A` line. The reversed argument identifies `A_R` from the active `C` line. No factor extension or opposite mode choice is identified implicitly.

The separate [audit](independent_audit.py) imports no primary verifier. Packed three-by-three matrix multiplication reconstructs all 252 actual five-spaces and their two-dimensional common-annihilator planes. It checks that all nine are distinct in each semisimple radical, match exactly one prior 35-domain record each, and have the stated actual matrix image as the kernel of evaluation at the associated point. Every full basis and full span is checked in eight coordinates.

The active-line coupling is checked as an exact set: all 756 source-line/opposite-domain pairs and all 3,024 outside-kernel preimages. Each of the nine rank-four points has exactly three compatible active lines and four possible outside kernels per line. Independently enumerating all actual planes and line kernels reproduces precisely these 108 physical choices per semisimple input. The point types are 84 FLAG and 168 SEM across the 252 records.

This is a necessary exact-domain cover. The two opposite choices remain separate, and neither 27 choices per source role nor 729 ordered choices assert full tensor realizability or exclusion. No no-FLAG-five theorem, global minimum-six condition, global lower-eighteen premise, solver or extension-field classification is used. Lean composition remains pending.
