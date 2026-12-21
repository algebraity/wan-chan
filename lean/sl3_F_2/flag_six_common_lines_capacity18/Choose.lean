import sl3_F_2.flag_six_common_lines_capacity18.ActualValues

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive PC Matrix Finset Bits
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

def BlockValues (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : Fin 3) (p : FlagRec)
    (ls ms : ℕ → ℕ → Bool) : Prop :=
  rawWeight D m p.x=6 →
    (∀ k<2,((List.range 4).map (ls k)).any id=true) ∧
    (∀ k<2,∀ t<18,∀ j<4,aBit D m p t=true →
      projBit D ((others m).getD k 0) p t j=(ms k t && ls k j)) ∧
    (∀ k<2,2≤cntT ((List.range 18).map fun t => aBit D m p t && ms k t)) ∧
    xorList ((List.range 18).map fun t =>
      (aBit D m p t && ms 0 t) && (aBit D m p t && ms 1 t))=false

theorem other_bound (m : Fin 3) (k : ℕ) (hk : k<2) : (others m.val).getD k 0<3 := by
  fin_cases m <;> interval_cases k <;> decide +kernel

theorem block_witness (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (m : Fin 3) (p : FlagRec) (hp : p∈flagRecords) :
    ∃ ls ms : ℕ → ℕ → Bool,BlockValues D m p ls ms := by
  classical
  by_cases hw : rawWeight D m p.x=6
  · have hw' : (orderedD D m).wt1 (vec 8 p.x)=6 := (rawWeight_ordered D m p).symm.trans hw
    obtain ⟨u,v,hu,hv,hB,hC,hbs,hcs,hpar⟩ := FlagSlack.six_line_witnesses (by omega)
      p hp (orderedD D m) (ordered_eval D hD m) hw'
    have he := ordered_others D m
    rw [he.1] at hB hbs hpar
    rw [he.2] at hC hcs hpar
    let b := family D ((others m.val).getD 0 0)
    let c := family D ((others m.val).getD 1 0)
    let ls := fun k => if k=0 then lineBits u else lineBits v
    let ms := fun k => if k=0 then markBits p b else markBits p c
    refine ⟨ls,ms,fun _ => ⟨?_,?_,?_,?_⟩⟩
    · intro k hk
      have hk' : k=0 ∨ k=1 := by omega
      rcases hk' with rfl | rfl
      · exact nonzero_line u hu
      · exact nonzero_line v hv
    · intro k hk t ht j hj ha
      have hat := (active_iff_bit D m p (⟨t,ht⟩ : Fin 18)).2 ha
      have hk' : k=0 ∨ k=1 := by omega
      rcases hk' with rfl | rfl
      · rw [show projBit D ((others m.val).getD 0 0) p t j=
          decide ((FlagSlack.rows p*ᵥ b ⟨t,ht⟩) ⟨j,hj⟩=1) from
            proj_eq_coord D ⟨_,other_bound m 0 (by omega)⟩ p ⟨t,ht⟩ ⟨j,hj⟩]
        exact coordinate_common_line p b u hu ⟨t,ht⟩ ⟨j,hj⟩ (hB _ hat)
      · rw [show projBit D ((others m.val).getD 1 0) p t j=
          decide ((FlagSlack.rows p*ᵥ c ⟨t,ht⟩) ⟨j,hj⟩=1) from
            proj_eq_coord D ⟨_,other_bound m 1 (by omega)⟩ p ⟨t,ht⟩ ⟨j,hj⟩]
        exact coordinate_common_line p c v hv ⟨t,ht⟩ ⟨j,hj⟩ (hC _ hat)
    · intro k hk
      have hk' : k=0 ∨ k=1 := by omega
      rcases hk' with rfl | rfl
      · change 2≤cntT ((List.range 18).map fun t => aBit D m p t && markBits p b t)
        rw [support_count]
        exact hbs
      · change 2≤cntT ((List.range 18).map fun t => aBit D m p t && markBits p c t)
        rw [support_count]
        exact hcs
    · exact parity_values D m p b c hpar
  · exact ⟨fun _ _ => false,fun _ _ => false,fun h => (hw h).elim⟩

theorem witnesses_exist (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    ∃ lines marks,WitnessSpec D lines marks := by
  classical
  have hh (i : Fin 21) (m : Fin 3) := block_witness D hD m
    (FlagLive14Capacity.flagAt i) (FlagLive14Capacity.flagAt_mem i.isLt)
  choose ls ms hs using hh
  let lines := fun i m k j => if hi : i<21 then if hm : m<3 then ls ⟨i,hi⟩ ⟨m,hm⟩ k j else false else false
  let marks := fun i m k t => if hi : i<21 then if hm : m<3 then ms ⟨i,hi⟩ ⟨m,hm⟩ k t else false else false
  refine ⟨lines,marks,?_⟩
  intro i hi m hm hw
  simpa only [lines,marks,dif_pos hi,dif_pos hm] using hs ⟨i,hi⟩ ⟨m,hm⟩ hw

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.witnesses_exist
