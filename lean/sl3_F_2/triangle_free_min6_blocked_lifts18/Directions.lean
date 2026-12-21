import sl3_F_2.triangle_free_min6_blocked_lifts18.Inputs
import sl3_F_2.triangle_free_min6_blocked_lifts18.Flags

namespace Sl3Rank.Sat.TriangleFreeLifts
open Sl3Rank.TriangleFreeLifts Bits Matrix Finset
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS

def evalBs (q : Fin 5 → Fin 7 → F2) (x : ℕ) (t : Fin 5) : Bool := decide (q t ⬝ᵥ vec 7 x=1)

noncomputable def RowFacts (q : Fin 5 → Fin 7 → F2) (d : Direction) (p : ℤ × ℤ) (s : St) : Prop :=
  Holds (env q) s p.1 (decide (countForms q (vec 7 d.x)=if d.weight=4 then 2 else 0)) ∧
    Holds (env q) s p.2 (if d.weight=4 then decide (countForms q (vec 7 d.x)=4) else false)

theorem RowFacts.ext {q : Fin 5 → Fin 7 → F2} {d : Direction} {p : ℤ × ℤ} {s s' : St}
    (h : RowFacts q d p s) (he : Ext s s') : RowFacts q d p s' := ⟨h.1.ext he,h.2.ext he⟩

theorem evalRows_spec (q : Fin 5 → Fin 7 → F2) {s : St} (hs : Inv (env q) s)
    (he : Ext (TC.stInputs shape) s) (x : ℕ) (hx0 : 0<x) (hx : x<128) :
    let r := mapS (fun t s => evaluation (rawRow t) x s) (List.range 5) s
    Inv (env q) r.2 ∧ Ext s r.2 ∧ List.Forall₂ (Holds (env q) r.2) r.1 ((List.finRange 5).map (evalBs q x)) := by
  obtain ⟨h1,h2,h3⟩ := mapS_spec (env := env q) (fun t s => evaluation (rawRow t) x s) s (List.range 5)
    (fun t z s => Holds (env q) s z (evalBs q x ⟨t%5,by omega⟩))
    (fun _ _ _ _ h e => h.ext e)
    (by
      intro t ht s' hs' hinv
      have ht5 := List.mem_range.1 ht
      obtain ⟨a1,a2,a3⟩ := evaluation_holds q hinv (he.trans hs') ⟨t,ht5⟩ x hx0 hx
      exact ⟨a1,a2,by simpa [evalBs,Nat.mod_eq_of_lt ht5] using a3⟩)
    s (Ext.refl _) hs
  refine ⟨h1,h2,?_⟩
  have h := forall2_holds_map h3
  have heq : (List.range 5).map (fun i => evalBs q x ⟨i%5,by omega⟩)=
      (List.finRange 5).map (evalBs q x) := by
    rw [show List.range 5=(List.finRange 5).map Fin.val from by decide +kernel,List.map_map]
    apply List.map_congr_left
    intro i hi
    simp [Nat.mod_eq_of_lt i.isLt]
  rw [heq] at h
  exact h

theorem direction_spec (k : Fin 2) (q : Fin 5 → Fin 7 → F2) (hq : Valid k q)
    {s : St} (hs : Inv (env q) s) (he : Ext (TC.stInputs shape) s)
    (truth : ℤ) (htruth : Holds (env q) s truth true) (d : Direction) (hd : d∈directions k) :
    Inv (env q) (directionCircuit truth d s).2 ∧ Ext s (directionCircuit truth d s).2 ∧
      RowFacts q d (directionCircuit truth d s).1 (directionCircuit truth d s).2 := by
  obtain ⟨hx0,hx,hw,hr⟩ := directions_ready k d hd
  obtain ⟨e1,e2,e3⟩ := evalRows_spec q hs he d.x hx0 hx
  let e := mapS (fun t s => evaluation (rawRow t) d.x s) (List.range 5) s
  have heq : cntT ((List.finRange 5).map (evalBs q d.x))=countForms q (vec 7 d.x) := eval_count q _
  unfold directionCircuit
  by_cases hd4 : d.weight=4
  · rw [if_pos hd4]
    have hc := hq.count4 (vec 7 d.x) (hr.trans hd4)
    obtain ⟨v1,v2⟩ := AffineCap12.appendCs_spec e1
      (((List.range 32).filter fun m => maskCount m∉[2,3,4]).map (forbid e.1)) (by
        intro c hc'
        obtain ⟨m,hm,rfl⟩ := List.mem_map.1 hc'
        obtain ⟨hm32,hnot⟩ := List.mem_filter.1 hm
        refine ⟨forbidValues (evalBs q d.x) m,forbid_holds e3 m,?_⟩
        exact forbid_truth _ ⟨m,List.mem_range.1 hm32⟩ (by rw [heq];exact hc.1) (by rw [heq];exact hc.2) (by simpa using hnot))
    let v := AffineCap12.appendCs (((List.range 32).filter fun m => maskCount m∉[2,3,4]).map (forbid e.1)) e.2
    obtain ⟨a1,a2,a3⟩ := exactly_spec v1 (Forall₂_ext e3 v2) (⟨2,by decide⟩ : Fin 6) (exactKey d.x 2) (by rw [heq];exact env_exact q d.x ⟨2,by decide⟩)
    obtain ⟨b1,b2,b3⟩ := exactly_spec a1 (Forall₂_ext (Forall₂_ext e3 v2) a2)
      (⟨4,by decide⟩ : Fin 6) (exactKey d.x 4) (by rw [heq];exact env_exact q d.x ⟨4,by decide⟩)
    refine ⟨b1,e2.trans (v2.trans (a2.trans b2)),?_⟩
    unfold RowFacts
    simpa only [hd4,ite_true,heq] using And.intro (a3.ext b2) b3
  · rw [if_neg hd4]
    obtain ⟨a1,a2,a3⟩ := exactly_spec e1 e3 (⟨0,by decide⟩ : Fin 6) (exactKey d.x 0) (by rw [heq];exact env_exact q d.x ⟨0,by decide⟩)
    refine ⟨a1,e2.trans a2,?_⟩
    unfold RowFacts
    simpa only [hd4,ite_false,heq,Bool.not_true] using And.intro a3 ((htruth.ext (e2.trans a2)).neg)

end Sl3Rank.Sat.TriangleFreeLifts
#print axioms Sl3Rank.Sat.TriangleFreeLifts.direction_spec
