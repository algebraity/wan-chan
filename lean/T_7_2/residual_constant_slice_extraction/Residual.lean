import T_7_2.residual_constant_slice_extraction.Extraction
import T_7_2.normalized_residual_support.Core

open scoped BigOperators
namespace TanukiT72.ResidualConstantSliceExtraction
noncomputable section
set_option maxHeartbeats 0

abbrev Input := Fin 6 → F2
abbrev Output := Fin 6 → F2
def constant : Input := fun i => if i=0 then 1 else 0
def deformed (c : Vec) (i j k : Fin 6) : F2 :=
  Residual.tensor i j k.succ+constant i*constant j*c k.succ
def DeformedExact {S : Type*} [Fintype S]
    (c : Vec) (u v : S → Input) (w : S → Output) : Prop := Exact (deformed c) u v w
def ResidualBound (n : Nat) : Prop :=
  ∃ r : Nat, r≤n ∧ ∃ u v : Fin r → Input, ∃ w : Fin r → Vec,
    Residual.coefficientExact u v w
def DeformedBound (c : Vec) (n : Nat) : Prop :=
  ∃ r : Nat, r≤n ∧ ∃ u v : Fin r → Input, ∃ w : Fin r → Output,
    DeformedExact c u v w

theorem residual_constant : ∀ i j : Fin 6,
    Residual.tensor i j 0=constant i*constant j := by decide +kernel

theorem retained_card {S : Type*} [Fintype S] (j : S) :
    Fintype.card (Retained j)=Fintype.card S-1 := by
  classical
  change Fintype.card {s : S // ¬s=j}=_
  rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq]

theorem move_binary {x y z : F2} (h : x+y=z) : y=z+x := by
  have hx := binary_add_self x
  linear_combination h-hx

/-- A single actual residual term supplies the parameter and is then removed. -/
theorem extract_residual {r : Nat} (u v : Fin r → Input) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) :
    ∃ j : Fin r, w j 0=1 ∧ DeformedExact (w j)
      (fun s : Retained j => u s.val) (fun s => v s.val)
      (fun s k => adjusted w (fun t => w t 0) j s.val k.succ) := by
  have hs : ∀ i j, (∑ s, u s i*v s j*w s 0)=constant i*constant j :=
    fun i j => (h i j 0).trans (residual_constant i j)
  have hn : ∃ i j, constant i*constant j≠0 := ⟨0,0,by decide⟩
  obtain ⟨j,hj⟩ := nonzero_slice_has_term u v _ constant constant hs hn
  refine ⟨j,hj,?_⟩
  intro i k o
  have he := (replacement_identity u v w (fun t => w t 0) j hj
    constant constant hs i k o.succ).trans (h i k o.succ)
  exact move_binary he

theorem extract_length {r : Nat} (u v : Fin r → Input) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) :
    ∃ c : Vec, c 0=1 ∧ DeformedBound c (r-1) := by
  classical
  obtain ⟨j,hj,he⟩ := extract_residual u v w h
  let e := Fintype.equivFin (Retained j)
  refine ⟨w j,hj,Fintype.card (Retained j),?_,
    (fun s => u (e.symm s).val), (fun s => v (e.symm s).val),
    (fun s k => adjusted w (fun t => w t 0) j (e.symm s).val k.succ),?_⟩
  · simp only [retained_card, Fintype.card_fin]
    exact le_rfl
  · intro i k o
    exact (Equiv.sum_comp e.symm (fun s : Retained j =>
      u s.val i*v s.val k*adjusted w (fun t => w t 0) j s.val o.succ)).trans (he i k o)

def outputLift (w : Output) : Vec := Fin.cons 0 w

/-- Append the actual constant input pair and lift all other outputs with leading zero. -/
theorem lift_residual {r : Nat} (c : Vec) (hc : c 0=1)
    (u v : Fin r → Input) (w : Fin r → Output) (h : DeformedExact c u v w) :
    Residual.coefficientExact (Fin.cons constant u) (Fin.cons constant v)
      (Fin.cons c (fun s => outputLift (w s))) := by
  intro i j k
  rw [Fin.sum_univ_succ]
  refine Fin.cases ?_ (fun k => ?_) k
  · simp only [Fin.cons_zero, Fin.cons_succ, outputLift, hc, mul_one, mul_zero, Finset.sum_const_zero,
      add_zero, residual_constant]
  · simp only [Fin.cons_zero, Fin.cons_succ, outputLift]
    have he := h i j k
    change (∑ s, u s i*v s j*w s k)=
      Residual.tensor i j k.succ+constant i*constant j*c k.succ at he
    rw [he]
    have hx := binary_add_self (constant i*constant j*c k.succ)
    linear_combination hx

theorem ordinary_residual_iff_deformed (n : Nat) :
    ResidualBound (n+1) ↔ ∃ c : Vec, c 0=1 ∧ DeformedBound c n := by
  constructor
  · rintro ⟨r,hr,u,v,w,h⟩
    obtain ⟨c,hc,m,hm,u',v',w',he⟩ := extract_length u v w h
    refine ⟨c,hc,m,?_,u',v',w',he⟩
    omega
  · rintro ⟨c,hc,r,hr,u,v,w,h⟩
    exact ⟨r+1,by omega,_,_,_,lift_residual c hc u v w h⟩

/-- The literal output projection realizing the deformed tensor. -/
def projection (c v : Vec) : Output := fun k => v k.succ+c k.succ*v 0

theorem projection_tensor (c : Vec) (i j k : Fin 6) :
    projection c (Residual.tensor i j) k=deformed c i j k := by
  simp only [projection, deformed, residual_constant]
  ring

theorem projection_lift (c : Vec) (d : Output) : projection c (outputLift d)=d := by
  funext k
  simp [projection, outputLift]

theorem projection_kernel (c v : Vec) (hc : c 0=1) :
    projection c v=0 ↔ v=0 ∨ v=c := by
  constructor
  · intro h
    rcases binary_zero_or_one (v 0) with hv | hv
    · left
      funext k
      refine Fin.cases ?_ (fun k => ?_) k
      · exact hv
      · have he := congrFun h k
        simpa only [projection, hv, mul_zero, add_zero, Pi.zero_apply] using he
    · right
      funext k
      refine Fin.cases ?_ (fun k => ?_) k
      · exact hv.trans hc.symm
      · have he := congrFun h k
        simp only [projection, hv, mul_one, Pi.zero_apply] at he
        exact ((move_binary he).trans (zero_add _)).symm
  · rintro (rfl|rfl)
    · funext k
      simp [projection]
    · funext k
      simp [projection, hc, binary_add_self]

#print axioms extract_residual
#print axioms extract_length
#print axioms lift_residual
#print axioms ordinary_residual_iff_deformed
#print axioms projection_tensor
#print axioms projection_lift
#print axioms projection_kernel
end
end TanukiT72.ResidualConstantSliceExtraction
