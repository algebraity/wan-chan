import sl3_F_2.triangle_free_min6_blocked_lifts18.Directions

namespace Sl3Rank.Sat.TriangleFreeLifts
open Sl3Rank.TriangleFreeLifts Bits Matrix Finset
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

theorem directions_complete (k : Fin 2) (x : Fin 128) (hx : 0<x.val)
    (hw : residualCount k (vec 7 x.val)=4 ∨ residualCount k (vec 7 x.val)=6) :
    ∃ d∈directions k,d.x=x.val := by
  have h : ∀ (k : Fin 2) (x : Fin 128),0<x.val →
      (residualCount k (vec 7 x.val)=4 ∨ residualCount k (vec 7 x.val)=6) →
      (directions k).any (fun d => decide (d.x=x.val))=true := by decide +kernel
  obtain ⟨d,hd,he⟩ := List.any_eq_true.1 (h k x hx hw)
  exact ⟨d,hd,of_decide_eq_true he⟩

theorem absent_false (k : Fin 2) (q : Fin 5 → Fin 7 → F2) (z : ℕ) (hz0 : 0<z) (hz : z<256)
    (hz1 : z≠1) (habs : ∀ d∈directions k,d.x≠z/2) : flagValue k q z=false := by
  have hx : 0<z/2 := by omega
  have h4 : residualCount k (vec 7 (z/2))≠4 := by
    intro hh
    obtain ⟨d,hd,he⟩ := directions_complete k ⟨z/2,by omega⟩ hx (Or.inl hh)
    exact habs d hd he
  have h6 : residualCount k (vec 7 (z/2))≠6 := by
    intro hh
    obtain ⟨d,hd,he⟩ := directions_complete k ⟨z/2,by omega⟩ hx (Or.inr hh)
    exact habs d hd he
  simp [flagValue,hz1,h4,h6]

theorem flagsFrom_holds (k : Fin 2) (q : Fin 5 → Fin 7 → F2) {s : St} (truth : ℤ)
    (ht : Holds (env q) s truth true) (z : ℕ) (hz1 : z≠1)
    (ds : List Direction) (ps : List (ℤ × ℤ))
    (hd : ∀ d∈ds,0<d.x ∧ d.x<128 ∧ (d.weight=4 ∨ d.weight=6) ∧ residualCount k (vec 7 d.x)=d.weight)
    (hp : List.Forall₂ (fun d p => RowFacts q d p s) ds ps)
    (ha : (∀ d∈ds,d.x≠z/2) → flagValue k q z=false) :
    Holds (env q) s (flagsFrom truth ds ps z) (flagValue k q z) := by
  induction hp with
  | nil =>
    simpa only [flagsFrom,Bool.not_true,ha (by simp)] using ht.neg
  | @cons d p ds ps hrow hrest ih =>
    have hready := hd d (by simp)
    have hdr := fun d hd' => hd d (List.mem_cons_of_mem _ hd')
    by_cases hm : d.x=z/2
    · unfold flagsFrom
      rw [if_pos hm]
      by_cases hzmod : z%2=0
      · rw [if_pos hzmod]
        exact hrow.1.of_eq (by
          rcases hready.2.2.1 with hw | hw <;>
            simp [flagValue,hz1,←hm,hready.2.2.2,hw,hzmod])
      · rw [if_neg hzmod]
        exact hrow.2.of_eq (by
          rcases hready.2.2.1 with hw | hw <;>
            simp [flagValue,hz1,←hm,hready.2.2.2,hw,hzmod])
    · rw [flagsFrom,if_neg hm]
      exact ih hdr (by
        intro habs
        apply ha
        intro d' hd'
        rcases List.mem_cons.1 hd' with rfl | hmem
        · exact hm
        · exact habs d' hmem)

theorem flag_holds (k : Fin 2) (q : Fin 5 → Fin 7 → F2) {s : St} (truth : ℤ)
    (ht : Holds (env q) s truth true) (ps : List (ℤ × ℤ))
    (hp : List.Forall₂ (fun d p => RowFacts q d p s) (directions k) ps)
    (z : ℕ) (hz0 : 0<z) (hz : z<256) :
    Holds (env q) s (flag truth (directions k) ps z) (decide (liftWeight k q z=6)) := by
  have hf : Holds (env q) s (flag truth (directions k) ps z) (flagValue k q z) := by
    unfold flag
    by_cases hz1 : z=1
    · rw [if_pos hz1]
      simpa [flagValue,hz1] using ht
    · rw [if_neg hz1]
      exact flagsFrom_holds k q truth ht z hz1 (directions k) ps (directions_ready k) hp
        (absent_false k q z hz0 hz hz1)
  exact hf.of_eq (flagValue_weight k q z hz)

end Sl3Rank.Sat.TriangleFreeLifts
#print axioms Sl3Rank.Sat.TriangleFreeLifts.flag_holds
