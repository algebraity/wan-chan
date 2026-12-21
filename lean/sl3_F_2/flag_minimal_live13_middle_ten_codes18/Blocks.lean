import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverBasic
namespace Sl3Rank.Sl3.FlagTenCodes
set_option maxHeartbeats 1000000

theorem forall2_blocks {α β : Type*} {P : α → β → Prop} (xs : List α) (ys : List β)
    (hx : xs.length=11520) (hy : ys.length=11520)
    (h : ∀ k : Fin 30, List.Forall₂ P ((xs.drop (384*k.val)).take 384)
      ((ys.drop (384*k.val)).take 384)) : List.Forall₂ P xs ys := by
  apply List.forall₂_iff_get.2
  refine ⟨by omega, ?_⟩
  intro i hix hiy
  have hi : i<11520 := by omega
  have hk : i/384<30 := by omega
  have hr : i%384<384 := Nat.mod_lt _ (by omega)
  have hid : 384*(i/384)+i%384=i := by omega
  have hbx : i%384<((xs.drop (384*(i/384))).take 384).length := by
    simp only [List.length_take,List.length_drop,hx]
    omega
  have hby : i%384<((ys.drop (384*(i/384))).take 384).length := by
    simp only [List.length_take,List.length_drop,hy]
    omega
  have hh := (List.forall₂_iff_get.1 (h ⟨i/384,hk⟩)).2 (i%384) hbx hby
  change P (((xs.drop (384*(i/384))).take 384)[i%384])
    (((ys.drop (384*(i/384))).take 384)[i%384]) at hh
  simp only [List.getElem_take,List.getElem_drop] at hh
  change P xs[i] ys[i]
  simpa only [hid] using hh
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.forall2_blocks
