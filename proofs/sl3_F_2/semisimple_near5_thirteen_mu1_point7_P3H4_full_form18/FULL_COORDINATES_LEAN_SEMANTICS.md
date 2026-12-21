# Full original-coordinate converse formulas

`FullCoordinates.lean` proves two exact full-factor converse formulas from the normal-form argument. It uses the entire original eight-coordinate covectors and ordinary matrix identities; it neither replaces factors by projected markers nor applies Boolean square reductions. Both public theorems have exactly the standard three axioms.

These are algebraic converse bridges. Original frame/dual-input extraction, full H-plane image and multiplicity classification, the remaining A_P parameterization, full G rank-seven proof, and finite context coverage remain separate. The complete P3/H4 normal-form theorem is not claimed by this receipt.

## Outside C columns

Let B_i,C_i be the five original full columns, indexed as L0,L1,P0,P1,P2. Assume their complete original point-slice matrix equation

`M=sum_i C_i tensor B_i`,

and the original three-slot circuit equation `B4=B2+B3`. Supply four physical dual inputs d_j satisfying `B_i(d_j)=delta_ij` for i=0,1,2,3. Put u_j=M(d_j). The kernel proves, in the full original eight-coordinate covector space,

`C0=u0, C1=u1, C2=C4+u2, C3=C4+u3`.

Thus c=C4 is precisely the original entire free common C lift in `C_I=[u0,u1,c+u2,c+u3,c]`. The proof evaluates the full original matrix at each physical d_j. The fifth original B column contributes zero at d0,d1 and one at d2,d3 because of its actual circuit equation. The proof does not assume that individual projected C factors determine their full lifts.

The actual application must still construct these original B-frame indices and physical dual inputs from the original full independent-frame hypotheses, and prove that the displayed M is the actual point matrix. The theorem does not infer those conditions from a finite marker or an unproved normal-form coverage assertion.

## Full H middle columns

Let u,v be independent full original covectors and suppose the four original H first columns, after a whole-term permutation, are `[v,v+u,u,u]`. If the full actual defect matrix is

`u tensor du + v tensor dv = sum_H A_h tensor B_h`,

independence of u,v gives the complete full coefficient equations

`B1+B2+B3=du`, `B0+B1=dv`.

The proof takes each full matrix column and writes its equality as a two-column linear relation on the full vectors u,v. `Fintype.linearIndependent_iff` forces both scalar coefficients to vanish at every full coordinate. Binary cancellation then gives

`B1=du+B2+B3`,

`B0=dv+du+B2+B3`.

Consequently the two free original full lifts are exactly b=B2 and b'=B3, yielding the analytic formula `[dv+du+b+b',du+b+b',b,b']`. No radical restriction has been substituted for a full equation and no individual lift has been fixed by a projected zero product.

The actual application must still derive the full H-plane image, the original multiplicity type, its whole-term ordering and the two-plane defect decomposition. These remain named upstream obligations. The original C_H freedoms and outside A_P formulas are unaffected by these two converse theorems.

## Fresh verification

The source freshly compiled in 3.080277 seconds, from 2026-10-16T06:11:36.709906+00:00 to 2026-10-16T06:11:39.790175+00:00. 6 transitive source pins, 2 reviewed analytic inputs, 2 tool pins and 5 inherited cached objects were rechecked after compilation. Both public gates are exactly `propext`, `Classical.choice`, `Quot.sound`, without any native premise or `sorryAx`. Earlier source inventories, compiled proof objects, running searches and RAM packets were preserved.

Reproduce from the repository root:

```sh
python3 code/sl3_F_2/verify_sem_P3H4_full_coordinates_lean.py --output .work/replay_sem_full_coordinates --result .work/replay_sem_full_coordinates/verification.json --cpu 57
```

The frozen receipt is `lean/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/full_coordinates_verification.json`, with a matching copy in `results/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/full_coordinates_primary_verification.json`. This is ordinary binary full-factor algebra only; no global rank, production admission or extension-field claim follows.
