import sl3_F_2.flag_no5_live14_capacity18.Points

namespace Sl3Rank.Sat.FlagNoFiveLive14Capacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive Bits PC
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS forS liveCircuit modeCircuit
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem cached_flag_mem (i : ℕ) (hi : i<21) :
    FlagCommutingNo5Capacity.flagAt i∈flagRecords := by
  unfold FlagCommutingNo5Capacity.flagAt
  have hlen : i<flagRecords.length := by
    rw [FlagLive14Capacity.flagRecords_length];exact hi
  rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hlen]
  exact List.getElem_mem _

theorem raw_weight_ne_five (hD : D.eval=tau) (m : Fin 3) (p : FlagRec)
    (hp : p∈flagRecords) : rawWeight D m p.x≠5 := by
  have hx := (p.facts (List.all_eq_true.1 flagRecords_ready p hp)).1
  have hall := FlagNoFive.all_weights_ne_five (by omega) D hD p.x hx
  fin_cases m
  · exact hall.1
  · exact hall.2.1
  · exact hall.2.2

theorem point_ready (hD : D.eval=tau)
    (ht : ∀ (m : Fin 3) (i : ℕ),i<21 →
      FlagCommutingNo5Capacity.RS D ch m (FlagCommutingNo5Capacity.flagAt i)
        (FlagCommutingNo5Capacity.rowAt m i) FlagCommutingNo5Capacity.encode)
    (m : Fin 3) (i : ℕ) (hi : i<21) :
    ∃ bs,List.Forall₂ (Holds ENV FlagCommutingNo5Capacity.encode) (pointGuard m i) bs ∧
      bs.any id=true := by
  have h := ht m i hi
  refine ⟨[decide (rawWeight D m (FlagCommutingNo5Capacity.flagAt i).x≤4),
    decide (6≤rawWeight D m (FlagCommutingNo5Capacity.flagAt i).x)],
    .cons h.1 (.cons h.2.1 .nil),?_⟩
  have hn := raw_weight_ne_five D hD m _ (cached_flag_mem i hi)
  simp only [List.any_cons,List.any_nil,id_eq,Bool.or_eq_true,decide_eq_true_eq]
  omega

/-- The same actual E and the same Boolean environment interpret every
cached point counter and every fresh raw-factor live counter. -/
theorem append_spec (hD : D.eval=tau)
    (hs : Inv ENV FlagNearFiveLower10Capacity.encode)
    (h0 : Ext (TC.stInputs shape18) FlagNearFiveLower10Capacity.encode) :
    Inv ENV encode ∧ Ext FlagNearFiveLower10Capacity.encode encode := by
  obtain ⟨a,b,c⟩ := FlagCommutingNo5Capacity.cached_spec D ch hs h0
  obtain ⟨h18,he18⟩ := FlagCommutingNo5Capacity.append_spec D ch hD hs h0
  have h17_18 : Ext FlagNearFiveLive16Capacity.encode FlagCommutingNo5Capacity.encode :=
    FlagCommutingNo5Capacity.clause_loop_ext _ _
  have hcached18 := FlagCommutingNo5Capacity.cached_ext_prefix.trans h17_18
  have ht : ∀ (m : Fin 3) (i : ℕ),i<21 →
      FlagCommutingNo5Capacity.RS D ch m (FlagCommutingNo5Capacity.flagAt i)
        (FlagCommutingNo5Capacity.rowAt m i) FlagCommutingNo5Capacity.encode :=
    fun m i hi => (c m i hi).ext D ch hcached18
  let q := mapS modeCircuit (List.range 3) FlagCommutingNo5Capacity.encode
  obtain ⟨q1,q2,q3⟩ := mapS_spec (env := ENV) modeCircuit FlagCommutingNo5Capacity.encode
    (List.range 3) (fun _ rows s => RowsReady D ch rows s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (by
      intro m hm s' he hinv
      exact modeCircuit_spec D ch hD hinv ((h0.trans he18).trans he)
        ⟨m,List.mem_range.1 hm⟩)
    FlagCommutingNo5Capacity.encode (Ext.refl _) h18
  obtain ⟨f1,f2⟩ := forS_spec (env := ENV) (fun c s => addClause c s) q.2
    (pointClauses ++ q.1.flatten.map (fun z => [z]))
    (by
      intro clause hc s' he hinv
      rcases List.mem_append.1 hc with hp | hl
      · obtain ⟨m,hm,hmi⟩ := List.mem_flatMap.1 hp
        obtain ⟨i,hi,rfl⟩ := List.mem_map.1 hmi
        obtain ⟨bs,hbs,htrue⟩ := point_ready D ch hD ht
          ⟨m,List.mem_range.1 hm⟩ i (List.mem_range.1 hi)
        exact step_clause hinv (Forall₂_ext hbs (q2.trans he)) htrue
      · obtain ⟨z,hz,rfl⟩ := List.mem_map.1 hl
        obtain ⟨rows,hrows,hz⟩ := List.mem_flatten.1 hz
        obtain ⟨m,hm,hready⟩ := forall2_mem_right q3 hrows
        have hh := (hready z hz).ext D ch he
        exact step_clause hinv (.cons hh .nil) (by simp))
    q.2 (Ext.refl _) q1
  exact ⟨f1,he18.trans (q2.trans f2)⟩

end Sl3Rank.Sat.FlagNoFiveLive14Capacity
#print axioms Sl3Rank.Sat.FlagNoFiveLive14Capacity.append_spec
