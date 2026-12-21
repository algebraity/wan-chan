# Historical finite audit scope

The separate finite parameter reconstruction in this directory reproduced all 3,528 local profiles, 3,456 physical contexts, 431,976 first families and 3,566,712 controls in 35.864547 seconds. This verifies the finite payload but does **not** repair the frozen primary ordinary-replay failure: the primary compute result used tuples where the loaded JSON contains lists.

The original verifier, data and receipt remain unchanged. The separate audit and receipt here are retained as historical finite reconstruction evidence only. The completed gate must use the corrected `own_point8_H3_product_plane_R_full_domain18` package, its ordinary replay, normalized full-payload comparison and separately pinned audit. Do not use this historical receipt as a completed primary replay or admission gate.
