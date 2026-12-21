# FLAG thirteen-live point upper bound twelve

`Main.every_mode_point_le_twelve` proves that any factor family with exactly thirteen live factors on an actual FLAG radical has point weight at most twelve. This holds for every ordinary decomposition length, with zero and repeated factors allowed. `Main.all_two_fives_upper` composes the frozen near-five profile to prove that at length at most eighteen, two point weights equal to five force the remaining weight at most twelve.

`Counting.point_weight_le_twelve_of_four_pencils` is the generic support argument. Each of four rank-ten pencils lies in the radical. Among the thirteen radical-live slots, at most three vanish on each pencil. Every slot active at the FLAG point vanishes on at least one of the four pencils. Covering those active slots by the four zero sets gives at most twelve. This directly proves the point upper bound; the stronger multiplicity refinement from the analytic package is not claimed here.

Twenty-one separate kernel checks instantiate this cover on all 256 raw covectors for each FLAG input, verify all 84 existing pencil witnesses, and verify that every pencil is contained in the actual radical. The original tensor decomposition, all factors, and all lifts outside the radical remain free.

No new native premise is used. The all-length point theorem inherits the existing seventy pencil certificates and the three standard axioms. The two-fives implication additionally uses the already admitted FLAG centralizer certificate through the frozen profile theorem. `verification.json` records the qualified theorem axiom sets and frozen source inventory. The matching CNF model lives in `flag_near5_upper12_capacity18`; its admission is separate.

This is a necessary full-decomposition condition. It preserves the bare rank-thirteen restriction theorem and makes no global rank-nineteen or scalar-extension claim. The certified ordinary rank interval remains eighteen through nineteen.
