import sl3_F_2.triangle_free_min6_blocked_lifts18.Inputs

namespace Sl3Rank.Sat.TriangleFreeLifts
open Sl3Rank.TriangleFreeLifts Bits Matrix Finset
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

noncomputable def listedForms (r : List ℕ) : Fin 5 → Fin 7 → F2 := fun t => vec 7 (r.getD t.val 0)

noncomputable def blockValues (q : Fin 5 → Fin 7 → F2) (r : List ℕ) : List Bool :=
  (List.finRange 5).flatMap fun t => (List.finRange 7).map fun i =>
    if (r.getD t.val 0).testBit i.val then !decide (q t i=1) else decide (q t i=1)

theorem forall2_flatMap {α β γ : Type} (l : List α) (f : α → List β) (g : α → List γ)
    (R : β → γ → Prop) (h : ∀ a∈l,List.Forall₂ R (f a) (g a)) :
    List.Forall₂ R (l.flatMap f) (l.flatMap g) := by
  induction l with
  | nil => exact .nil
  | cons a l ih => exact forall2_append (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

theorem block_holds (q : Fin 5 → Fin 7 → F2) {s : St}
    (he : Ext (TC.stInputs shape) s) (r : List ℕ) :
    List.Forall₂ (Holds (env q) s) (blockClause r) (blockValues q r) := by
  unfold blockClause blockValues
  rw [show List.range 5=(List.finRange 5).map Fin.val from by decide +kernel,List.flatMap_map]
  apply forall2_flatMap
  intro t ht
  rw [show List.range 7=(List.finRange 7).map Fin.val from by decide +kernel,List.map_map]
  apply AffineCap12.forall2_maps
  intro i hi
  dsimp only [Function.comp_def]
  split_ifs
  · exact (raw_holds q he t i).neg
  · exact raw_holds q he t i

theorem mismatch_true : ∀ (a : F2) (b : Bool),a≠(if b then 1 else 0) →
    (if b then !decide (a=1) else decide (a=1))=true := by decide +kernel

theorem block_true (q : Fin 5 → Fin 7 → F2) (r : List ℕ) (hn : q≠listedForms r) :
    (blockValues q r).any id=true := by
  have hex : ∃ t : Fin 5,∃ i : Fin 7,q t i≠vec 7 (r.getD t.val 0) i := by
    by_contra h
    apply hn
    funext t i
    by_contra hti
    exact h ⟨t,i,hti⟩
  obtain ⟨t,i,hi⟩ := hex
  let b := if (r.getD t.val 0).testBit i.val then !decide (q t i=1) else decide (q t i=1)
  apply List.any_eq_true.2
  refine ⟨b,?_,mismatch_true _ _ hi⟩
  apply List.mem_flatMap.2
  refine ⟨t,List.mem_finRange t,?_⟩
  exact List.mem_map.2 ⟨i,List.mem_finRange i,rfl⟩

theorem odd_xor (q : Fin 5 → Fin 7 → F2) (i : Fin 7) :
    xorList ((List.range 5).map fun t => decide (q ⟨t%5,by omega⟩ i=1))=
      decide ((∑ t : Fin 5,q t i)=1) := by
  apply bF_injective
  rw [bF_xorList_map_range,bF_decide_eq_one]
  apply sum_congr rfl
  intro t ht
  simp [Nat.mod_eq_of_lt t.isLt,bF_decide_eq_one]

theorem odd_spec (q : Fin 5 → Fin 7 → F2) (hodd : ∃ i : Fin 7,(∑ t : Fin 5,q t i)=1)
    {s : St} (hs : Inv (env q) s) (he : Ext (TC.stInputs shape) s) :
    Inv (env q) (oddCircuit s) ∧ Ext s (oddCircuit s) := by
  let column := fun i : ℕ => (List.range 5).map fun t => ((7*t+i+1 : ℕ) : ℤ)
  let v := fun i : ℕ => decide ((∑ t : Fin 5,q t ⟨i%7,by omega⟩)=1)
  obtain ⟨a1,a2,a3⟩ := mapS_spec (env := env q) (fun i s => xorAll (column i) s) s (List.range 7)
    (fun i z s => Holds (env q) s z (v i)) (fun _ _ _ _ h e => h.ext e)
    (by
      intro i hi s' hs' hinv
      have hi7 := List.mem_range.1 hi
      have hc : List.Forall₂ (Holds (env q) s') (column i)
          ((List.range 5).map fun t => decide (q ⟨t%5,by omega⟩ ⟨i,hi7⟩=1)) := by
        apply AffineCap12.forall2_maps
        intro t ht
        have ht5 := List.mem_range.1 ht
        simpa [Nat.mod_eq_of_lt ht5] using raw_holds q (he.trans hs') ⟨t,ht5⟩ ⟨i,hi7⟩
      obtain ⟨h1,h2,h3⟩ := xorAll_spec hinv hc (by simp [column])
      refine ⟨h1,h2,?_⟩
      simpa [v,Nat.mod_eq_of_lt hi7] using h3.of_eq (odd_xor q ⟨i,hi7⟩))
    s (Ext.refl _) hs
  have hv := forall2_holds_map a3
  obtain ⟨i,hi⟩ := hodd
  have htrue : ((List.range 7).map v).any id=true := by
    apply List.any_eq_true.2
    refine ⟨v i.val,List.mem_map.2 ⟨i.val,List.mem_range.2 i.isLt,rfl⟩,?_⟩
    simp [v,Nat.mod_eq_of_lt i.isLt,hi]
  obtain ⟨b1,b2⟩ := step_clause a1 hv htrue
  exact ⟨b1,a2.trans b2⟩

end Sl3Rank.Sat.TriangleFreeLifts
#print axioms Sl3Rank.Sat.TriangleFreeLifts.odd_spec
#print axioms Sl3Rank.Sat.TriangleFreeLifts.block_true
