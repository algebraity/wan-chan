import T_7_2.residual_constant_slice_extraction.Data

open scoped BigOperators
namespace TanukiT72.ResidualConstantSliceExtraction
noncomputable section
set_option maxHeartbeats 0

def OrdinaryBound (n : Nat) : Prop :=
  ∃ r : Nat, r≤n ∧ ∃ u v w : Fin r → Vec, TanukiT72.coefficientExact u v w

def inputLift (u : Input) : Vec := Fin.lastCases 0 u
theorem inputLift_top (u : Input) : inputLift u (6 : Fin 7)=0 := by rfl
def socle : Vec := Masks.mask 64
def one : Vec := Masks.mask 1

theorem full_tensor_split : ∀ i j k : Fin 7,
    socle i*one j*socle k+one i*socle j*socle k+
      (if i.val<6 ∧ j.val<6 then TanukiT72.tensor i j k else 0)=
      TanukiT72.tensor i j k := by decide +kernel

theorem lifted_residual_coefficients {r : Nat}
    (u v : Fin r → Input) (w : Fin r → Vec) (h : Residual.coefficientExact u v w)
    (i j k : Fin 7) :
    (∑ s, inputLift (u s) i*inputLift (v s) j*w s k)=
      if i.val<6 ∧ j.val<6 then TanukiT72.tensor i j k else 0 := by
  refine Fin.lastCases ?_ (fun i => ?_) i
  · simp [inputLift_top]
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp [inputLift_top]
    · simpa only [inputLift, Fin.lastCases_castSucc, Fin.val_castSucc,
        show i.val<6 from i.isLt, show j.val<6 from j.isLt, and_self,
        ite_true, Residual.tensor, TanukiT72.tensor] using h i j k

/-- Any ordinary residual formula lifts to the genuine quotient tensor, with two
    independent canonical socle terms. This is the full converse to extraction. -/
theorem lift_full {r : Nat} (u v : Fin r → Input) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) :
    TanukiT72.coefficientExact
      (Fin.cons socle (Fin.cons one (fun s => inputLift (u s))))
      (Fin.cons one (Fin.cons socle (fun s => inputLift (v s))))
      (Fin.cons socle (Fin.cons socle w)) := by
  intro i j k
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ]
  simp only [Fin.cons_zero, Fin.cons_succ]
  rw [lifted_residual_coefficients u v w h]
  simpa only [add_assoc] using full_tensor_split i j k

theorem ordinary_full_iff_residual : OrdinaryBound 17 ↔ ResidualBound 15 := by
  constructor
  · rintro ⟨r,hr,u,v,w,h⟩
    obtain ⟨u',v',w',he⟩ := ZeroPadding.extend_seventeen u v w h hr
    obtain ⟨a,b,c,hc,hn⟩ := BilateralSocle.existence_masks u' v' w' he
    exact ⟨15,le_rfl,_,_,_,Residual.normalized_residual a b c hc hn⟩
  · rintro ⟨r,hr,u,v,w,h⟩
    exact ⟨r+2,by omega,_,_,_,lift_full u v w h⟩

/-- Exactly the 64 public, actual 6×6×6 coefficient tensors occur. -/
theorem ordinary_residual_iff_sixty_four (n : Nat) :
    ResidualBound (n+1) ↔ ∃ z : Fin 64, CaseBound z n := by
  rw [ordinary_residual_iff_deformed]
  constructor
  · rintro ⟨c,hc,h⟩
    obtain ⟨z,rfl⟩ := exhaustive_parameter c hc
    exact ⟨z,h⟩
  · rintro ⟨z,h⟩
    exact ⟨parameter z,parameter_constant z,h⟩

/-- A global equivalence for ordinary tensor rank of genuine T_7(2), covering
    every natural witness length and making no assumption about any of the cases. -/
theorem ordinary_seventeen_iff_sixty_four_fourteen :
    OrdinaryBound 17 ↔ ∃ z : Fin 64, CaseBound z 14 := by
  rw [ordinary_full_iff_residual]
  exact ordinary_residual_iff_sixty_four 14

theorem case_witness_lifts {z : Fin 64} {r : Nat}
    (u v : Fin r → Input) (w : Fin r → Output)
    (h : DeformedExact (parameter z) u v w) : OrdinaryBound (r+3) := by
  have he := lift_residual (parameter z) (parameter_constant z) u v w h
  exact ⟨(r+1)+2,by omega,_,_,_,lift_full _ _ _ he⟩

/-- The constructed formula multiplies arbitrary elements of the actual polynomial
    quotient; coordinate arrays here are the quotient's verified power basis. -/
theorem case_witness_quotient {z : Fin 64} {r : Nat}
    (u v : Fin r → Input) (w : Fin r → Output)
    (h : DeformedExact (parameter z) u v w) :
    ∃ u' v' w' : Fin (r+3) → Vec, TanukiT72.coefficientExact u' v' w' ∧
      ∀ a b : Vec, reconstructed u' v' w' a b=
        coordinates (fromCoordinates a*fromCoordinates b) := by
  have he := lift_residual (parameter z) (parameter_constant z) u v w h
  have hf := lift_full _ _ _ he
  refine ⟨_,_,_,hf,?_⟩
  intro a b
  exact (coefficient_sound _ _ _ hf a b).trans (quotient_multiplication a b).symm

#print axioms full_tensor_split
#print axioms lifted_residual_coefficients
#print axioms lift_full
#print axioms ordinary_full_iff_residual
#print axioms ordinary_residual_iff_sixty_four
#print axioms ordinary_seventeen_iff_sixty_four_fourteen
#print axioms case_witness_lifts
#print axioms case_witness_quotient
end
end TanukiT72.ResidualConstantSliceExtraction
