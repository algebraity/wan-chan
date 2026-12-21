import sl3_F_2.two_eights_capacity18.Circuits

namespace Sl3Rank.Sat.TwoEightsCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix
set_option maxHeartbeats 1400000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem four_decides_true {P Q R S : Prop} [Decidable P] [Decidable Q] [Decidable R] [Decidable S]
    (h : P∨Q∨R∨S) : [decide P,decide Q,decide R,decide S].any id=true := by
  rcases h with h | h | h | h <;> simp [h]

theorem liveGuard_spec (hD : D.eval=tau) {s : St} {tables : List (List (List ℤ))}
    (ht : TableSpec D ch tables s) (g : GuardKey) (hg : g∈guardTargets) :
    ∃ bs,List.Forall₂ (Holds ENV s) (liveGuard tables g) bs ∧ bs.any id=true := by
  obtain ⟨hm,hp,hi,hj,hij,hb,hbm⟩ := guardTargets_facts g hg
  let m : Fin 3 := ⟨g.mode,hm⟩
  let b : Fin 3 := ⟨g.opposite,hb⟩
  let i : Fin 3 := ⟨g.i,hi⟩
  let j : Fin 3 := ⟨g.j,hj⟩
  have ho := ht g.mode hm g.plane hp
  have hx := ht g.opposite hb g.plane hp
  refine ⟨[decide (14≤liveCount D g.mode (planeAt g.plane)),
    decide (9≤pointCount D g.mode (planeAt g.plane) g.i),
    decide (9≤pointCount D g.mode (planeAt g.plane) g.j),
    decide (14≤liveCount D g.opposite (planeAt g.plane))],?_,?_⟩
  · exact .cons ho.2.2.2 (.cons (ho.point D ch i) (.cons (ho.point D ch j) (.cons hx.2.2.2 .nil)))
  · exact four_decides_true (live_bits_guard D hD (planeAt g.plane) (planeAt_mem hp) m b i j
      (by intro h;exact hbm (congrArg Fin.val h)) (by intro h;exact hij (congrArg Fin.val h)))

theorem pointGuard_spec (hD : D.eval=tau) {s : St} {tables : List (List (List ℤ))}
    (ht : TableSpec D ch tables s) (g : GuardKey) (hg : g∈guardTargets) (k : ℕ) (hk : k<3) :
    ∃ bs,List.Forall₂ (Holds ENV s) (pointGuard tables g k) bs ∧ bs.any id=true := by
  obtain ⟨hm,hp,hi,hj,hij,hb,hbm⟩ := guardTargets_facts g hg
  let m : Fin 3 := ⟨g.mode,hm⟩
  let b : Fin 3 := ⟨g.opposite,hb⟩
  let i : Fin 3 := ⟨g.i,hi⟩
  let j : Fin 3 := ⟨g.j,hj⟩
  let z : Fin 3 := ⟨k,hk⟩
  have ho := ht g.mode hm g.plane hp
  have hx := ht g.opposite hb g.plane hp
  refine ⟨[decide (14≤liveCount D g.mode (planeAt g.plane)),
    decide (9≤pointCount D g.mode (planeAt g.plane) g.i),
    decide (9≤pointCount D g.mode (planeAt g.plane) g.j),
    decide (9≤pointCount D g.opposite (planeAt g.plane) k)],?_,?_⟩
  · exact .cons ho.2.2.2 (.cons (ho.point D ch i) (.cons (ho.point D ch j) (.cons (hx.point D ch z) .nil)))
  · exact four_decides_true (point_bits_guard D hD (planeAt g.plane) (planeAt_mem hp) m b i j z
      (by intro h;exact hbm (congrArg Fin.val h)) (by intro h;exact hij (congrArg Fin.val h)))

theorem appendClauses_spec {s : St} (hs : Inv ENV s) (cs : List (List ℤ))
    (hc : ∀ c∈cs,∃ bs,List.Forall₂ (Holds ENV s) c bs ∧ bs.any id=true) :
    Inv ENV (appendClauses cs s) ∧ Ext s (appendClauses cs s) := by
  unfold appendClauses
  exact forS_spec (env := ENV) (fun c s => addClause c s) s cs
    (fun c hmem s' he hinv => by
      obtain ⟨bs,hbs,htrue⟩ := hc c hmem
      exact step_clause hinv (Forall₂_ext hbs he) htrue) s (Ext.refl _) hs

theorem append_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) :
    Inv ENV (append s) ∧ Ext s (append s) := by
  let t := tablesCircuit s
  obtain ⟨t1,t2,t3⟩ := tablesCircuit_spec D ch hs h0
  let l := appendClauses (guardTargets.map (liveGuard t.1)) t.2
  obtain ⟨l1,l2⟩ := appendClauses_spec D ch t1 (guardTargets.map (liveGuard t.1)) (by
    intro c hc
    obtain ⟨g,hg,rfl⟩ := List.mem_map.1 hc
    exact liveGuard_spec D ch hD t3 g hg)
  have ht := t3.ext D ch l2
  obtain ⟨p1,p2⟩ := appendClauses_spec D ch l1
    (guardTargets.flatMap fun g => (List.range 3).map (pointGuard t.1 g)) (by
      intro c hc
      obtain ⟨g,hg,hc⟩ := List.mem_flatMap.1 hc
      obtain ⟨k,hk,rfl⟩ := List.mem_map.1 hc
      exact pointGuard_spec D ch hD ht g hg k (List.mem_range.1 hk))
  exact ⟨p1,t2.trans (l2.trans p2)⟩

end Sl3Rank.Sat.TwoEightsCapacity
#print axioms Sl3Rank.Sat.TwoEightsCapacity.append_spec
