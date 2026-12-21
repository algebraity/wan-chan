# Stage-fifteen continuation for the same sorted factors

`sorted_inv_ext_raw` exposes an intended assignment for a supplied sorted actual decomposition E, preserving every raw factor value. It gives `Inv (TC.envD E ch)` for the unchanged stage-fifteen encoder, its `Ext` relation from all raw input definitions, each factor literal's `Holds` value `TC.fbD E`, and all first 432 raw literals' values from E independent of ch. `sorted_inv_ext` is the shorter Inv/Ext interface for subsequent stages that only inspect factors.

The proof repeats the frozen stage-fifteen witness construction through its public component lemmas: the fourteen-stage prefix's intended values are retained, the same E supplies its common-line/marker witnesses, and `InputRebase.choices` preserves the first 432 keys. The actual full-factored E remains in every `envD`; an arbitrary existential prefix model is never used. It imports rather than edits stage fifteen.

With cap/lift unsatisfiability and lower18 supplied as hypotheses, the conditional theorem has the inherited 76 qualified axioms, all within the production 127 baseline. Instantiating those certified premises in the full stage-sixteen model is separately checked against exact127. This continuation adds no native premise, production guard or rank claim.
