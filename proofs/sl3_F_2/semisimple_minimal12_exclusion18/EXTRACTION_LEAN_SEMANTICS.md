# Actual SEM12 original-completion extraction

`Extraction.lean` formalizes the actual original-factor entry point to the SEM12 completion exclusion. The intrinsic ordinary restriction bound used here is the true lower bound twelve. It does not assume or prove an intrinsic SEM restriction lower bound thirteen. The sharp local twelve-term controls are preserved and pinned as scope checks.

For any ordinary actual full decomposition D and actual rank-four input x, the inherited theorem `rrank_radical_ge_12` gives at least twelve original B restrictions live on W_x. If exactly twelve are live, let J be those twelve original slots and I all remaining original slots. The existing generic minimal-live absorption theorem forces every original full A_j and C_j, j in J, to evaluate to zero at x. The C conclusion is obtained by the actual whole-mode swap (A,B,C) to (C,B,A), preserving the same original selected B slots. No projected marker or replacement factor is introduced.

The formal source constructs an equivalence between Fin12 and exactly the original selected set J. Its twelve-term ordinary expression retains full original A_j and C_j and restricts only B_j to the actual basis of W_x. The source proves equality of every coefficient with the actual one-mode tensor `tau(V,W_x,V)`: terms outside J have zero B restriction, and every selected original term remains. The constructed expression also carries the original A/C point-zero facts. Its second input is typed by the actual finrank of W_x rather than an assumed coordinate dimension.

For original length r<=18, the same support definitions give exactly twelve selected slots, exactly r-12 outside slots and at most six outside slots. The selected/outside sets are disjoint and cover every original slot. Every outside original B factor annihilates the full physical W_x. Original full zero factors, repeated factors and all first/third radical lifts remain covered.

These actual statements apply to all actual rank-four inputs, hence in particular the SEM inputs used by the analytic master. They provide its original completion entry, not its exclusion. The source still needs the actual selected-point upper-eight result and the full point cases4,5,6,7/8 before deriving a no-SEM-live-at-most-twelve completion theorem. That completion theorem, not an intrinsic rank13 assertion, is the upstream floor needed by the later precise SEM13 normal forms.

The fresh gate passed in 2.564014s, from 2026-10-16T06:19:48.836639+00:00 to 2026-10-16T06:19:51.400650+00:00, rechecking 33 transitive source pins, 3 input pins, both tool pins and all inherited cached object pins. Three public actual gates have exactly five inherited axioms: propext, Classical.choice, Quot.sound, plus the existing rank-eleven centralizer-certificate check axioms `Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1` and `Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1`. The two support-only gates have exactly the standard three. There is no new native premise or sorryAx. No production object, solver state, RAM packet or old frozen receipt changed.

Reproduce:

```sh
python3 code/sl3_F_2/verify_sem12_actual_extraction_lean.py --output .work/replay_sem12_actual_extraction --result .work/replay_sem12_actual_extraction/verification.json --cpu 57
```

The frozen receipt is `lean/sl3_F_2/semisimple_minimal12_exclusion18/extraction_verification.json`, with a matching result copy. Full original selected-term restriction construction is certified; all five actual point exclusions and the final universal completion floor remain named obligations. No new global or extension-field tensor-rank result is claimed.
