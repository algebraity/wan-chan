import T_7_2.joint_constant_slice_normal_form.Sorting

open scoped BigOperators
namespace TanukiT72.JointConstantSliceNormalForm
noncomputable section
set_option maxHeartbeats 0
open ResidualConstantSliceExtraction

def inactive {S : Type*} (u v : S → Input) (s : S) : Prop := u s=0 ∨ v s=0
noncomputable instance inactiveDecidable {S : Type*} (u v : S → Input) (s : S) :
    Decidable (inactive u v s) := Classical.propDecidable _
def cleanFirst {S : Type*} (u v : S → Input) (s : S) : Input :=
  if inactive u v s then constant else u s
def cleanSecond {S : Type*} (u v : S → Input) (s : S) : Input :=
  if inactive u v s then constant else v s
def cleanOutput {S : Type*} (u v : S → Input) (w : S → Output) (s : S) : Output :=
  if inactive u v s then 0 else w s

theorem clean_product {S : Type*} (u v : S → Input) (w : S → Output)
    (s : S) (i j k : Fin 6) :
    cleanFirst u v s i*cleanSecond u v s j*cleanOutput u v w s k=
      u s i*v s j*w s k := by
  classical
  by_cases h : inactive u v s
  · rcases h with hu|hv
    · simp [cleanFirst,cleanSecond,cleanOutput,inactive,hu]
    · simp [cleanFirst,cleanSecond,cleanOutput,inactive,hv]
  · simp only [cleanFirst,cleanSecond,cleanOutput,h,ite_false]

theorem clean_exact {S : Type*} [Fintype S] (c : Vec)
    (u v : S → Input) (w : S → Output) (h : DeformedExact c u v w) :
    DeformedExact c (cleanFirst u v) (cleanSecond u v) (cleanOutput u v w) := by
  intro i j k
  simp_rw [clean_product]
  exact h i j k

theorem clean_nonzero {S : Type*} (u v : S → Input) (s : S) :
    cleanFirst u v s≠0 ∧ cleanSecond u v s≠0 := by
  classical
  have hc : constant≠0 := by decide +kernel
  by_cases h : inactive u v s
  · simp only [cleanFirst,cleanSecond,h,ite_true]
    exact ⟨hc,hc⟩
  · simp only [cleanFirst,cleanSecond,h,ite_false]
    exact ⟨fun hu => h (Or.inl hu),fun hv => h (Or.inr hv)⟩

theorem pad_fourteen {r : Nat} (c : Vec) (u v : Fin r → Input)
    (w : Fin r → Output) (h : DeformedExact c u v w) (hr : r≤14) :
    ∃ u' v' : Fin 14 → Input, ∃ w' : Fin 14 → Output, DeformedExact c u' v' w' := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hr
  rw [hd]
  refine ⟨Fin.append u (fun _ : Fin d => 0),Fin.append v (fun _ : Fin d => 0),
    Fin.append w (fun _ : Fin d => 0),?_⟩
  intro i j k
  rw [Fin.sum_univ_add]
  simpa using h i j k

theorem fourteen_clean_formula (c : Vec) (h : DeformedBound c 14) :
    ∃ u v : Fin 14 → Input, ∃ w : Fin 14 → Output,
      DeformedExact c u v w ∧ ∀ s, u s≠0 ∧ v s≠0 := by
  obtain ⟨r,hr,u,v,w,he⟩ := h
  obtain ⟨u',v',w',hp⟩ := pad_fourteen c u v w he hr
  exact ⟨cleanFirst u' v',cleanSecond u' v',cleanOutput u' v' w',
    clean_exact c u' v' w' hp,clean_nonzero u' v'⟩

theorem inputLift_constant : inputLift constant=Masks.mask 1 := by decide +kernel

theorem inputLift_nonzero (u : Input) (h : u≠0) : inputLift u≠0 := by
  intro hz
  apply h
  funext i
  have he := congrFun hz i.castSucc
  simpa only [inputLift,Fin.lastCases_castSucc,Pi.zero_apply] using he

theorem low_mask_range (u : Vec) (h : u 6=0 ∧ u≠0) :
    1≤(Masks.chooseMask u).val ∧ (Masks.chooseMask u).val<64 := by
  apply (BilateralSocle.mask_tail_range _).mp
  simpa only [Masks.chooseMask_correct] using h

#print axioms clean_product
#print axioms clean_exact
#print axioms clean_nonzero
#print axioms pad_fourteen
#print axioms fourteen_clean_formula
#print axioms inputLift_constant
#print axioms inputLift_nonzero
#print axioms low_mask_range
end
end TanukiT72.JointConstantSliceNormalForm
