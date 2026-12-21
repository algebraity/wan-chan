import sl3_F_2.flag_six_common_lines_capacity18.Witness

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive PC Matrix Finset Bits
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

def lineBits (u : Fin 4 → F2) (j : ℕ) : Bool := if hj : j<4 then decide (u ⟨j,hj⟩=1) else false
noncomputable def markBits (p : FlagRec) (f : Fin 18 → Fin 8 → F2) (t : ℕ) : Bool :=
  if ht : t<18 then decide (FlagSlack.rows p*ᵥ f ⟨t,ht⟩≠0) else false

theorem nonzero_line (u : Fin 4 → F2) (hu : u≠0) :
    ((List.range 4).map (lineBits u)).any id=true := by
  classical
  obtain ⟨j,hj⟩ : ∃ j,u j=1 := by
    by_contra hn
    push Not at hn
    exact hu (funext fun j => (F2.eq_zero_or_eq_one (u j)).resolve_right (hn j))
  rw [List.any_eq_true]
  exact ⟨lineBits u j,List.mem_map.2 ⟨j,List.mem_range.2 j.isLt,rfl⟩,by simp [lineBits,j.isLt,hj]⟩

theorem rawWeight_ordered (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : Fin 3) (p : FlagRec) :
    rawWeight D m p.x=(orderedD D m).wt1 (vec 8 p.x) := by fin_cases m <;> rfl

theorem active_iff_bit (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : Fin 3) (p : FlagRec) (t : Fin 18) :
    t∈FlagSlack.active (orderedD D m) (vec 8 p.x) ↔ aBit D m p t=true := by
  simp only [FlagSlack.active,Finset.mem_filter,Finset.mem_univ,true_and,
    aBit,dotv_family,decide_eq_true_eq,ordered_a]

theorem proj_eq_coord (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : Fin 3) (p : FlagRec)
    (t : Fin 18) (j : Fin 4) :
    projBit D m p t j=decide ((FlagSlack.rows p*ᵥ family D m t) j=1) := by
  rw [projBit,dotv_family]
  congr 1
  change (family D m t ⬝ᵥ vec 8 (p.rows.getD j.val 0)=1)=
    (vec 8 (p.rows.getD j.val 0) ⬝ᵥ family D m t=1)
  rw [dotProduct_comm]

theorem coordinate_common_line (p : FlagRec) (f : Fin 18 → Fin 8 → F2)
    (u : Fin 4 → F2) (hu : u≠0) (t : Fin 18) (j : Fin 4)
    (h : FlagSlack.rows p*ᵥ f t=0 ∨ FlagSlack.rows p*ᵥ f t=u) :
    decide ((FlagSlack.rows p*ᵥ f t) j=1)= (markBits p f t && lineBits u j) := by
  rcases h with hz | he
  · have hm : markBits p f t=false := by simp only [markBits,dif_pos t.isLt,hz,ne_eq,not_true_eq_false,decide_false]
    rw [hm,hz]
    rfl
  · have hm : markBits p f t=true := by simp only [markBits,dif_pos t.isLt,he,ne_eq,hu,not_false_eq_true,decide_true]
    rw [hm,he,Bool.true_and]
    simp only [lineBits,dif_pos j.isLt]

theorem support_count (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : Fin 3) (p : FlagRec)
    (f : Fin 18 → Fin 8 → F2) :
    cntT ((List.range 18).map fun t => aBit D m p t && markBits p f t)=
      (FlagSlack.activeLive (FlagSlack.rows p) f (FlagSlack.active (orderedD D m) (vec 8 p.x))).card := by
  classical
  rw [cntT_map_range]
  congr 1
  ext t
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,FlagSlack.activeLive,
    Bool.and_eq_true,markBits,t.isLt,dif_pos,decide_eq_true_eq]
  rw [active_iff_bit]

 theorem scalar_mark (p : FlagRec) (f : Fin 18 → Fin 8 → F2) (t : Fin 18) :
    bF (markBits p f t)=FlagSlack.scalar (FlagSlack.rows p) f t := by
  classical
  by_cases h : FlagSlack.rows p*ᵥ f t=0 <;> simp [markBits,t.isLt,FlagSlack.scalar,h,bF]

theorem parity_values (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : Fin 3) (p : FlagRec)
    (b c : Fin 18 → Fin 8 → F2)
    (h : ∑ t∈FlagSlack.active (orderedD D m) (vec 8 p.x),
      FlagSlack.scalar (FlagSlack.rows p) b t*FlagSlack.scalar (FlagSlack.rows p) c t=0) :
    xorList ((List.range 18).map fun t => (aBit D m p t && markBits p b t) &&
      (aBit D m p t && markBits p c t))=false := by
  apply bF_injective
  rw [bF_xorList_map_range]
  have he : (∑ t : Fin 18,bF ((aBit D m p t && markBits p b t) &&
      (aBit D m p t && markBits p c t)))=
      ∑ t∈FlagSlack.active (orderedD D m) (vec 8 p.x),
        FlagSlack.scalar (FlagSlack.rows p) b t*FlagSlack.scalar (FlagSlack.rows p) c t := by
    unfold FlagSlack.active
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro t ht
    by_cases ha : aBit D m p t=true
    · rw [show aBit D m p t=true from ha]
      have htA : (orderedD D m).a t ⬝ᵥ vec 8 p.x=1 := by
        have hm := (active_iff_bit D m p t).2 ha
        exact (Finset.mem_filter.1 hm).2
      rw [if_pos htA]
      simp only [Bool.true_and,bF_and,scalar_mark]
    · have haf : aBit D m p t=false := Bool.eq_false_iff.2 ha
      have htA : ¬(orderedD D m).a t ⬝ᵥ vec 8 p.x=1 := by
        intro hm
        exact ha ((active_iff_bit D m p t).1 (Finset.mem_filter.2 ⟨Finset.mem_univ _,hm⟩))
      rw [haf,if_neg htA]
      rfl
  rw [he,h]
  rfl

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.parity_values
