import P_6_3.four_evaluation_product_normalization.Shape

open scoped BigOperators
namespace TanukiP63.FourEvaluation
open ProjectiveNormalization
noncomputable section
set_option maxHeartbeats 0
/-- The unsigned base3 first-factor key; repeated keys remain allowed. -/
def key (u : VecIn) : Nat := ∑ i : Fin 6,(LinearForms.scalarEquiv.symm (u i)).val*3^i.val

def tail (s : Fin 10) : Fin 14 := s.succ.succ.succ.succ

theorem slot_castAdd (a : Fin 4) : slot a=a.castAdd 10 := by
  apply Fin.ext
  rfl

theorem shape_sorted_exists (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    ∃ u' v' : Rows, ∃ w' : Outputs, coefficientExact u' v' w' ∧ Shape u' v' w' ∧
      ∀ i j : Fin 10,i.val<j.val → key (u' (tail i))≤key (u' (tail j)) := by
  obtain ⟨un,vn,wn,hen,hs⟩ := shape_exists u v w he
  let p : VecIn → VecIn → VecOut → Prop := fun x y z =>
    normalized x ∧ normalized y ∧ x≠0 ∧ y≠0 ∧ ∀ a : Fin 4,evaluation a z=0
  have hp : ∀ s : Fin 10,p (un (tail s)) (vn (tail s)) (wn (tail s)) := by
    intro s
    refine ⟨(hs.2.1 _).1,(hs.2.1 _).2.1,(hs.2.1 _).2.2.1,(hs.2.1 _).2.2.2,?_⟩
    intro a
    rw [hs.2.2]
    have hne : tail s≠slot a := by intro h;have hv:=congrArg Fin.val h;change s.val+4=a.val at hv;omega
    exact ite_eq_right hne
  obtain ⟨us,vs,ws,hes,hfixed,horder,hps⟩ :=
    FourEvaluationSorting.sort_remaining_preserving key p un vn wn hen hp
  have hf : ∀ a : Fin 4,us (slot a)=un (slot a) ∧ vs (slot a)=vn (slot a) ∧ ws (slot a)=wn (slot a) := by
    intro a
    simpa only [slot_castAdd] using hfixed a
  refine ⟨us,vs,ws,hes,?_,horder⟩
  constructor
  · intro a
    exact ⟨(hf a).1.trans (hs.1 a).1,(hf a).2.1.trans (hs.1 a).2⟩
  constructor
  · intro s
    by_cases hl : s.val<4
    · let a : Fin 4 := ⟨s.val,hl⟩
      have heq : s=slot a := Fin.ext rfl
      rw [heq]
      rw [(hf a).1,(hf a).2.1]
      exact hs.2.1 _
    · let b : Fin 10 := ⟨s.val-4,by omega⟩
      have heq : s=tail b := Fin.ext (by dsimp [tail,b];omega)
      rw [heq]
      exact ⟨(hps b).1,(hps b).2.1,(hps b).2.2.1,(hps b).2.2.2.1⟩
  · intro a s
    by_cases hl : s.val<4
    · let b : Fin 4 := ⟨s.val,hl⟩
      have heq : s=slot b := Fin.ext rfl
      rw [heq]
      rw [(hf b).2.2]
      exact hs.2.2 _ _
    · let b : Fin 10 := ⟨s.val-4,by omega⟩
      have heq : s=tail b := Fin.ext (by dsimp [tail,b];omega)
      rw [heq]
      have hz : evaluation a (ws (tail b))=0 := (hps b).2.2.2.2 a
      rw [hz]
      have hne : tail b≠slot a := by intro h;have hv:=congrArg Fin.val h;change b.val+4=a.val at hv;omega
      exact (ite_eq_right hne).symm


#print axioms shape_sorted_exists
end
end TanukiP63.FourEvaluation
