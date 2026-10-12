import P_6_2.hankel_column_basis_selection.Field

open scoped BigOperators
namespace TanukiP62.SelectedColumnCoordinates
noncomputable section
set_option maxHeartbeats 400000

abbrev Indices := Fin 5 → Fin 13

def positions (indices : Indices) (s : Fin 13) : Finset (Fin 5) :=
  Finset.univ.filter fun d => indices d=s

def leader (indices : Indices) (d : Fin 5) : Fin 5 :=
  (positions indices (indices d)).min' ⟨d,by simp [positions]⟩

theorem leader_index (indices : Indices) (d : Fin 5) :
    indices (leader indices d)=indices d := by
  have h := Finset.min'_mem (positions indices (indices d)) ⟨d,by simp [positions]⟩
  exact (Finset.mem_filter.mp h).2

theorem leader_le (indices : Indices) (d : Fin 5) : leader indices d ≤ d := by
  exact Finset.min'_le _ _ (by simp [positions])

theorem leader_eq_of_index (indices : Indices) (d e : Fin 5) (h : indices d=indices e) :
    leader indices d=leader indices e := by
  unfold leader
  simp only [h]

theorem leader_idempotent (indices : Indices) (d : Fin 5) :
    leader indices (leader indices d)=leader indices d :=
  leader_eq_of_index indices _ _ (leader_index indices d)

theorem leader_zero (indices : Indices) : leader indices 0=0 := by
  have h := leader_le indices 0
  omega

theorem leader_succ (indices : Indices)
    (ho : ∀ i j : Fin 5, i.val < j.val → indices i ≤ indices j) (d : Fin 4) :
    leader indices d.succ=d.succ ↔ indices d.castSucc≠indices d.succ := by
  constructor
  · intro h he
    have hle : leader indices d.succ ≤ d.castSucc := by
      unfold leader
      exact Finset.min'_le _ _ (by simp [positions,he])
    rw [h] at hle
    simp only [Fin.le_def,Fin.val_succ,Fin.val_castSucc] at hle
    omega
  · intro hn
    have hl := leader_le indices d.succ
    by_contra he
    have hlt : (leader indices d.succ).val < d.succ.val := by omega
    have hprev : leader indices d.succ ≤ d.castSucc := by
      simp only [Fin.le_def,Fin.val_succ,Fin.val_castSucc] at *
      omega
    have hix : indices (leader indices d.succ) ≤ indices d.castSucc := by
      rcases eq_or_lt_of_le hprev with heq | hless
      · rw [heq]
      · exact ho _ _ hless
    have hiz := ho d.castSucc d.succ (by simp)
    rw [leader_index indices d.succ] at hix
    exact hn (le_antisymm hiz hix)

def combined (indices : Indices) (Z : Matrix (Fin 5) (Fin 13) F2) : Matrix (Fin 5) (Fin 13) F2 :=
  fun d s => ∑ e : Fin 5, if leader indices e=d then Z e s else 0

def refined (indices : Indices) (Z : Matrix (Fin 5) (Fin 13) F2) : Matrix (Fin 5) (Fin 13) F2 :=
  fun j s => if h : ∃ d : Fin 5, indices d=s then
    if j=leader indices (Classical.choose h) then 1 else 0
    else combined indices Z j s

theorem combined_inactive (indices : Indices) (Z : Matrix (Fin 5) (Fin 13) F2)
    (d : Fin 5) (hn : leader indices d≠d) : ∀ s, combined indices Z d s=0 := by
  intro s
  unfold combined
  apply Finset.sum_eq_zero
  intro e _
  have he : leader indices e≠d := by
    intro h
    apply hn
    rw [← h,leader_idempotent]
  exact if_neg he

theorem refined_inactive (indices : Indices) (Z : Matrix (Fin 5) (Fin 13) F2)
    (d : Fin 5) (hn : leader indices d≠d) : ∀ s, refined indices Z d s=0 := by
  intro s
  unfold refined
  split
  · next h =>
    have he : d≠leader indices (Classical.choose h) := by
      intro hh
      apply hn
      rw [hh,leader_idempotent]
    exact if_neg he
  · exact combined_inactive indices Z d hn s

theorem refined_unit (indices : Indices) (Z : Matrix (Fin 5) (Fin 13) F2)
    (d : Fin 5) (hd : leader indices d=d) : ∀ j,
    refined indices Z j (indices d)=if j=d then 1 else 0 := by
  intro j
  unfold refined
  split
  · next h =>
    have he := leader_eq_of_index indices (Classical.choose h) d (Classical.choose_spec h)
    rw [he,hd]
  · next h => exact False.elim (h ⟨d,rfl⟩)

theorem grouped_sum (indices : Indices) (b z : Fin 5 → F2) :
    (∑ d : Fin 5, b d*(∑ e : Fin 5, if leader indices e=d then z e else 0))=
      ∑ e : Fin 5, b (leader indices e)*z e := by
  simp only [Finset.mul_sum,mul_ite,mul_zero]
  rw [Finset.sum_comm]
  simp only [Finset.sum_ite_eq,Finset.mem_univ,ite_true]

theorem combined_product (indices : Indices) (M : Matrix (Fin 25) (Fin 13) F2)
    (B : Matrix (Fin 25) (Fin 5) F2) (Z : Matrix (Fin 5) (Fin 13) F2)
    (hm : M=B*Z) (hb : ∀ r d, B r d=M r (indices d)) :
    M=B*combined indices Z := by
  ext r s
  rw [Matrix.mul_apply]
  change M r s = ∑ d : Fin 5, B r d * (∑ e : Fin 5, if leader indices e=d then Z e s else 0)
  rw [grouped_sum indices (fun d => B r d) (fun e => Z e s)]
  have hh : M r s = ∑ e : Fin 5, B r e*Z e s := congrFun (congrFun hm r) s
  rw [hh]
  apply Finset.sum_congr rfl
  intro e _
  have he : B r (leader indices e)=B r e := by
    rw [hb,hb,leader_index indices e]
  rw [he]

theorem refined_product (indices : Indices) (M : Matrix (Fin 25) (Fin 13) F2)
    (B : Matrix (Fin 25) (Fin 5) F2) (Z : Matrix (Fin 5) (Fin 13) F2)
    (hm : M=B*Z) (hb : ∀ r d, B r d=M r (indices d)) :
    M=B*refined indices Z := by
  have hc := combined_product indices M B Z hm hb
  ext r s
  rw [Matrix.mul_apply]
  by_cases hs : ∃ d : Fin 5, indices d=s
  · have hp : indices (leader indices (Classical.choose hs))=s :=
      (leader_index indices _).trans (Classical.choose_spec hs)
    simp only [refined,dif_pos hs,mul_ite,mul_one,mul_zero,
      Finset.sum_ite_eq',Finset.mem_univ,ite_true]
    rw [hb,hp]
  · simp only [refined,dif_neg hs]
    exact congrFun (congrFun hc r) s

#print axioms leader_succ
#print axioms refined_unit
#print axioms refined_inactive
#print axioms refined_product
end
end TanukiP62.SelectedColumnCoordinates
