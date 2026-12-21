import sl3_F_2.flag_commuting_no5_capacity18.CNF

namespace Sl3Rank.Sat.FlagCommutingNo5Capacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive Bits PC
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS forS FlagNearFiveLive16Capacity.pointCircuit FlagNearFiveLive16Capacity.modeCircuit
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

abbrev RS := FlagNearFiveLive16Capacity.RowSpec

def ModeSpec (m : ℕ) (rows : List CachedRow) (s : St) : Prop :=
  ∀ hm : m<3,List.Forall₂ (fun p row => RS D ch ⟨m,hm⟩ p row s) flagRecords rows

theorem ModeSpec.ext {m : ℕ} {rows : List CachedRow} {s s' : St}
    (h : ModeSpec D ch m rows s) (he : Ext s s') : ModeSpec D ch m rows s' := by
  intro hm
  exact (h hm).imp (fun _ _ hh => hh.ext D ch he)

theorem mode_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s) (m : Fin 3) :
    Inv ENV (FlagNearFiveLive16Capacity.modeCircuit m s).2 ∧
    Ext s (FlagNearFiveLive16Capacity.modeCircuit m s).2 ∧
    ModeSpec D ch m (FlagNearFiveLive16Capacity.modeCircuit m s).1 (FlagNearFiveLive16Capacity.modeCircuit m s).2 := by
  unfold FlagNearFiveLive16Capacity.modeCircuit
  obtain ⟨a,b,c⟩ := mapS_spec (env := ENV) (FlagNearFiveLive16Capacity.pointCircuit m.val) s flagRecords
    (fun p row s => RS D ch m p row s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (by intro p hp s' he hi;exact FlagNearFiveLive16Capacity.pointCircuit_spec D ch hi (h0.trans he) m p hp)
    s (Ext.refl _) hs
  exact ⟨a,b,fun _ => c⟩

theorem cached_spec (hs : Inv ENV FlagNearFiveLower10Capacity.encode)
    (h0 : Ext (TC.stInputs shape18) FlagNearFiveLower10Capacity.encode) :
    Inv ENV cached.2 ∧ Ext FlagNearFiveLower10Capacity.encode cached.2 ∧
    ∀ (m : Fin 3) (i : ℕ),i<21 → RS D ch m (flagAt i) (rowAt m i) cached.2 := by
  unfold cached
  obtain ⟨a,b,c⟩ := mapS_spec (env := ENV) FlagNearFiveLive16Capacity.modeCircuit FlagNearFiveLower10Capacity.encode (List.range 3)
    (ModeSpec D ch) (fun _ _ _ _ h he => h.ext D ch he)
    (by intro m hm s' he hi;exact mode_spec D ch hi (h0.trans he) ⟨m,List.mem_range.1 hm⟩)
    FlagNearFiveLower10Capacity.encode (Ext.refl _) hs
  refine ⟨a,b,?_⟩
  intro m i hi
  have hc := (forall2_range [] c).2 m m.isLt m.isLt
  have hh := forall2_getD hc (i := i) (by change i<21;exact hi) ⟨0,[]⟩ (⟨0,0,0⟩ : CachedRow)
  exact hh

theorem clause_loop_ext (cs : List (List ℤ)) (s : St) : Ext s (forS (fun c s => addClause c s) cs s) := by
  induction cs generalizing s with
  | nil => simpa only [forS] using Ext.refl s
  | cons c cs ih => simpa only [forS] using (Ext.add_clause c s).trans (ih (addClause c s))

theorem cached_ext_prefix : Ext cached.2 FlagNearFiveLive16Capacity.encode := by
  exact clause_loop_ext _ _

theorem actual_pair (hD : D.eval=tau) (p : ℕ × ℕ) (hp : p∈pairs) (m n : Fin 3) :
    rawWeight D m (flagAt p.1).x≠5 ∨ rawWeight D n (flagAt p.2).x≠5 := by
  obtain ⟨hi,hj,hx,hy,hne,hcomm⟩ := pairs_ready p hp
  by_contra hh
  push_neg at hh
  have hx5 : D.wt1 (vec 8 (flagAt p.1).x)=5 ∨ D.wt2 (vec 8 (flagAt p.1).x)=5 ∨ D.wt3 (vec 8 (flagAt p.1).x)=5 := by
    fin_cases m <;> simp only [rawWeight,Fin.isValue,ite_true,ite_false] at hh <;> aesop
  have hy5 : D.wt1 (vec 8 (flagAt p.2).x)=5 ∨ D.wt2 (vec 8 (flagAt p.2).x)=5 ∨ D.wt3 (vec 8 (flagAt p.2).x)=5 := by
    fin_cases n <;> simp only [rawWeight,Fin.isValue,ite_true,ite_false] at hh <;> aesop
  exact FlagDoubleTen.commuting_any_fives_impossible (by omega) D hD _ _ hx hy hne hcomm hx5 hy5

theorem guard_ready (hD : D.eval=tau)
    (ht : ∀ (m : Fin 3) (i : ℕ),i<21 → RS D ch m (flagAt i) (rowAt m i) FlagNearFiveLive16Capacity.encode)
    (p : ℕ × ℕ) (hp : p∈pairs) (m n : Fin 3) :
    ∃ bs,List.Forall₂ (Holds ENV FlagNearFiveLive16Capacity.encode) (guard p m n) bs ∧ bs.any id=true := by
  have hf := pairs_ready p hp
  have hm := ht m p.1 hf.1
  have hn := ht n p.2 hf.2.1
  refine ⟨[decide (rawWeight D m (flagAt p.1).x≤4),decide (6≤rawWeight D m (flagAt p.1).x),
    decide (rawWeight D n (flagAt p.2).x≤4),decide (6≤rawWeight D n (flagAt p.2).x)],
    .cons hm.1 (.cons hm.2.1 (.cons hn.1 (.cons hn.2.1 .nil))),?_⟩
  have ha := actual_pair D hD p hp m n
  simp only [List.any_cons,List.any_nil,id_eq,Bool.or_eq_true,decide_eq_true_eq]
  omega

theorem append_spec (hD : D.eval=tau) (hs : Inv ENV FlagNearFiveLower10Capacity.encode)
    (h0 : Ext (TC.stInputs shape18) FlagNearFiveLower10Capacity.encode) :
    Inv ENV encode ∧ Ext FlagNearFiveLower10Capacity.encode encode := by
  obtain ⟨a,b,c⟩ := cached_spec D ch hs h0
  have h17 := FlagNearFiveLive16Capacity.append_spec D ch hD hs h0
  have ht : ∀ (m : Fin 3) (i : ℕ),i<21 → RS D ch m (flagAt i) (rowAt m i) FlagNearFiveLive16Capacity.encode :=
    fun m i hi => (c m i hi).ext D ch cached_ext_prefix
  obtain ⟨g1,g2⟩ := forS_spec (env := ENV) (fun c s => addClause c s) FlagNearFiveLive16Capacity.encode clauses
    (by
      intro clause hc s' he hi
      obtain ⟨p,hp,hc⟩ := List.mem_flatMap.1 hc
      obtain ⟨m,hm,hc⟩ := List.mem_flatMap.1 hc
      obtain ⟨n,hn,rfl⟩ := List.mem_map.1 hc
      obtain ⟨bs,hbs,htrue⟩ := guard_ready D ch hD ht p hp ⟨m,List.mem_range.1 hm⟩ ⟨n,List.mem_range.1 hn⟩
      exact step_clause hi (Forall₂_ext hbs he) htrue)
    FlagNearFiveLive16Capacity.encode (Ext.refl _) h17.1
  exact ⟨g1,h17.2.trans g2⟩

end Sl3Rank.Sat.FlagCommutingNo5Capacity
#print axioms Sl3Rank.Sat.FlagCommutingNo5Capacity.append_spec
