# Full original frame and physical dual-input bridge

The public theorem `Sl3Rank.Sl3.SemP3H4Frame.exists_original_full_outside_coordinates` removes the formerly supplied physical-dual-input hypothesis from the full outside C converse. Given the full original five-column matrix equation, original circuit B4=B2+B3 and dimension four of the span of all five full B columns, it constructs the four physical dual inputs and derives the exact full C_I common-lift formula.

The proof first shows that B4 belongs to the span of B2,B3. Thus the first four original columns span the same full four-dimensional space as all five. Four vectors spanning dimension four are linearly independent. Their four-by-eight evaluation matrix consequently has rank four, so its linear evaluation map onto F2^4 is surjective. Preimages of the four standard coordinate vectors are simultaneous full physical dual inputs. No external dual catalogue, projected normalization or guessed lift is used.

The previously verified complete matrix converse then gives C0=M(d0), C1=M(d1), C2=C4+M(d2), C3=C4+M(d3). The common full lift is exactly the original C4. Both free original H-middle lifts and their formulas remain covered by the imported `FullCoordinates.lean` theorem.

The remaining original-factor task is deriving the full five-column rank-four frame and its original three-slot circuit from every actual original point-seven/P3 setup, including the whole-term indexing of that support. The full H-plane image, H multiplicity classification, remaining A_P formulas, full G-rank theorem and finite literal context coverage also remain separate. This bridge does not claim the complete P3/H4 normal form or any global tensor-rank result.

The fresh three-module composition compiled Frame, FullCoordinates and FrameCoordinates in 7.169615s, from 2026-10-16T06:15:01.835107+00:00 to 2026-10-16T06:15:09.004718+00:00. It rechecked 8 transitive source pins and the frozen prior full-coordinate receipt before and after. All five public gates have exactly propext, Classical.choice and Quot.sound, with no native premise or sorryAx. Earlier receipt/source bytes and all production objects are preserved.

Reproduce:

```sh
python3 code/sl3_F_2/verify_sem_P3H4_frame_coordinates_lean.py --output .work/replay_sem_frame_coordinates --result .work/replay_sem_frame_coordinates/verification.json --cpu 57
```

The frozen receipt is `lean/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/frame_coordinates_verification.json`, with a matching result copy. See [the full-coordinate semantics](FULL_COORDINATES_LEAN_SEMANTICS.md) for the matrix equations and the preserved original-factor freedoms.
