import T_7_2.joint_constant_slice_normal_form.Cleanup

namespace TanukiT72.JointConstantSliceNormalForm
noncomputable section
set_option maxHeartbeats 0
open ResidualConstantSliceExtraction

def TailGood (a b c : Vec) : Prop := a 6=0 ∧ b 6=0 ∧ a≠0 ∧ b≠0 ∧ c 0=0
def StrongNormalized (a b c : Fin 17 → Fin 128) : Prop :=
  BilateralSocle.Normalized a b c ∧ a 2=1 ∧ b 2=1 ∧ Masks.mask (c 2) 0=1 ∧
    ∀ s : Fin 14, Masks.mask (c s.succ.succ.succ) 0=0

/-- Construct the stronger normal form with this exact output parameter, by
    padding and cleaning the case formula and sorting only its fourteen triples. -/
theorem build_normal_form (c : Vec) (hc : c 0=1) (h : DeformedBound c 14) :
    ∃ a b d : Fin 17 → Fin 128,
      TanukiT72.coefficientExact (fun s => Masks.mask (a s)) (fun s => Masks.mask (b s))
        (fun s => Masks.mask (d s)) ∧ StrongNormalized a b d ∧ Masks.mask (d 2)=c := by
  obtain ⟨u,v,w,he,hn⟩ := fourteen_clean_formula c h
  let ur : Fin 15 → Input := Fin.cons constant u
  let vr : Fin 15 → Input := Fin.cons constant v
  let wr : Fin 15 → Vec := Fin.cons c (fun s => outputLift (w s))
  let uf : Fin 17 → Vec := Fin.cons socle (Fin.cons one (fun s => inputLift (ur s)))
  let vf : Fin 17 → Vec := Fin.cons one (Fin.cons socle (fun s => inputLift (vr s)))
  let wf : Fin 17 → Vec := Fin.cons socle (Fin.cons socle wr)
  have hfull : TanukiT72.coefficientExact uf vf wf :=
    lift_full ur vr wr (lift_residual c hc u v w he)
  have ht : ∀ i : Fin 14, TailGood (uf i.succ.succ.succ)
      (vf i.succ.succ.succ) (wf i.succ.succ.succ) := by
    intro i
    change inputLift (u i) 6=0 ∧ inputLift (v i) 6=0 ∧
      inputLift (u i)≠0 ∧ inputLift (v i)≠0 ∧ outputLift (w i) 0=0
    exact ⟨inputLift_top _,inputLift_top _,inputLift_nonzero _ (hn i).1,
      inputLift_nonzero _ (hn i).2,rfl⟩
  obtain ⟨us,vs,ws,hs,hfix,hsort,hgood⟩ := sort_fourteen_preserving
    (fun q => (Masks.chooseMask q).val) TailGood uf vf wf hfull ht
  have hf0 : us 0=socle ∧ vs 0=one ∧ ws 0=socle := hfix 0
  have hf1 : us 1=one ∧ vs 1=socle ∧ ws 1=socle := hfix 1
  have hf2 : us 2=inputLift constant ∧ vs 2=inputLift constant ∧ ws 2=c := hfix 2
  let a := fun s => Masks.chooseMask (us s)
  let b := fun s => Masks.chooseMask (vs s)
  let d := fun s => Masks.chooseMask (ws s)
  have ha : ∀ s, Masks.mask (a s)=us s := fun s => Masks.chooseMask_correct _
  have hb : ∀ s, Masks.mask (b s)=vs s := fun s => Masks.chooseMask_correct _
  have hd : ∀ s, Masks.mask (d s)=ws s := fun s => Masks.chooseMask_correct _
  have ha0 : a 0=64 := by
    change Masks.chooseMask (us 0)=64
    rw [hf0.1]
    exact Masks.chooseMask_mask _
  have hb0 : b 0=1 := by
    change Masks.chooseMask (vs 0)=1
    rw [hf0.2.1]
    exact Masks.chooseMask_mask _
  have hd0 : d 0=64 := by
    change Masks.chooseMask (ws 0)=64
    rw [hf0.2.2]
    exact Masks.chooseMask_mask _
  have ha1 : a 1=1 := by
    change Masks.chooseMask (us 1)=1
    rw [hf1.1]
    exact Masks.chooseMask_mask _
  have hb1 : b 1=64 := by
    change Masks.chooseMask (vs 1)=64
    rw [hf1.2.1]
    exact Masks.chooseMask_mask _
  have hd1 : d 1=64 := by
    change Masks.chooseMask (ws 1)=64
    rw [hf1.2.2]
    exact Masks.chooseMask_mask _
  have ha2 : a 2=1 := by
    change Masks.chooseMask (us 2)=1
    rw [hf2.1,inputLift_constant,Masks.chooseMask_mask]
  have hb2 : b 2=1 := by
    change Masks.chooseMask (vs 2)=1
    rw [hf2.2.1,inputLift_constant,Masks.chooseMask_mask]
  have hdc : Masks.mask (d 2)=c := (hd 2).trans hf2.2.2
  have har : ∀ s : Fin 15, 1≤(a s.succ.succ).val ∧ (a s.succ.succ).val<64 := by
    intro s
    refine Fin.cases ?_ (fun i => ?_) s
    · change 1≤(a 2).val ∧ (a 2).val<64
      rw [ha2]
      decide
    · exact low_mask_range _ ⟨(hgood i).1,(hgood i).2.2.1⟩
  have hbr : ∀ s : Fin 15, 1≤(b s.succ.succ).val ∧ (b s.succ.succ).val<64 := by
    intro s
    refine Fin.cases ?_ (fun i => ?_) s
    · change 1≤(b 2).val ∧ (b 2).val<64
      rw [hb2]
      decide
    · exact low_mask_range _ ⟨(hgood i).2.1,(hgood i).2.2.2.1⟩
  have hsorted : ∀ i j : Fin 15, i.val<j.val →
      (a i.succ.succ).val≤(a j.succ.succ).val := by
    intro i
    refine Fin.cases ?_ (fun i => ?_) i
    · intro j
      refine Fin.cases ?_ (fun j => ?_) j
      · intro hij
        have : ¬(0 : Nat)<0 := by omega
        exact False.elim (this hij)
      · intro _
        change (a 2).val≤(a j.succ.succ.succ).val
        rw [ha2]
        exact (har j.succ).1
    · intro j
      refine Fin.cases ?_ (fun j => ?_) j
      · intro hij
        have : ¬i.val+1<0 := by omega
        exact False.elim (this hij)
      · intro hij
        exact hsort i j (by simp only [Fin.val_succ] at hij;omega)
  have hnorm : BilateralSocle.Normalized a b d :=
    ⟨ha0,hb0,hd0,ha1,hb1,hd1,har,hbr,hsorted⟩
  refine ⟨a,b,d,?_,⟨hnorm,ha2,hb2,?_,?_⟩,hdc⟩
  · simpa only [ha,hb,hd] using hs
  · rw [hdc]
    exact hc
  · intro i
    rw [hd]
    exact (hgood i).2.2.2.2

theorem ordinary_iff_joint_normal_form : OrdinaryBound 17 ↔
    ∃ a b c : Fin 17 → Fin 128,
      TanukiT72.coefficientExact (fun s => Masks.mask (a s)) (fun s => Masks.mask (b s))
        (fun s => Masks.mask (c s)) ∧ StrongNormalized a b c := by
  constructor
  · intro h
    obtain ⟨z,hz⟩ := ordinary_seventeen_iff_sixty_four_fourteen.mp h
    obtain ⟨a,b,c,he,hn,_⟩ := build_normal_form (parameter z) (parameter_constant z) hz
    exact ⟨a,b,c,he,hn⟩
  · rintro ⟨a,b,c,he,hn⟩
    exact ⟨17,le_rfl,_,_,_,he⟩

#print axioms build_normal_form
#print axioms ordinary_iff_joint_normal_form
end
end TanukiT72.JointConstantSliceNormalForm
