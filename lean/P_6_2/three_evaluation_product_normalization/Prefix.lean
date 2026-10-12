import P_6_2.three_evaluation_product_normalization.Exchange

open scoped BigOperators
namespace TanukiP62.ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Exactly the already selected prefix, with all three evaluation output rows
required to be the corresponding unit rows when their index is selected. -/
def Partial (n : Nat) (u v : Rows) (w : Outputs) : Prop :=
  ∀ a : Fin 3, a.val<n → u (slot a)=selected a ∧ v (slot a)=selected a ∧
    ∀ s : Fin 16, evaluation a (w s)=if s=slot a then 1 else 0

theorem fresh_pivot (u v : Rows) (w : Outputs) (he : coefficientExact u v w)
    (a : Fin 3) (hh : Partial a.val u v w) :
    ∃ p : Fin 16, a.val≤p.val ∧ evaluation a (w p)≠0 := by
  by_contra hnone
  push Not at hnone
  apply no_previous_combination a (fun b => evaluation a (w (slot b)))
  intro i j
  have hcon := formula_contraction u v w he a i j
  calc
    _ = ∑ s : Fin 16,u s i*v s j*evaluation a (w s) := hcon.symm
    _ = _ := by
      rw [Fin.sum_univ_add (a := 3) (b := 13)]
      have hz : ∀ s : Fin 13, evaluation a (w (s.natAdd 3))=0 := by
        intro s
        exact hnone _ (by simp only [Fin.val_natAdd];omega)
      simp_rw [hz,mul_zero,Finset.sum_const_zero,add_zero]
      apply Finset.sum_congr rfl
      intro b _
      change u (slot b) i*v (slot b) j*evaluation a (w (slot b))=_
      by_cases hb : b.val<a.val
      · rw [ite_eq_left hb,(hh b hb).1,(hh b hb).2.1]
        unfold product
        ring
      · rw [ite_eq_right hb,hnone (slot b) (by change a.val≤b.val;omega),mul_zero]

theorem permutation_exact (u v : Rows) (w : Outputs) (he : coefficientExact u v w)
    (sigma : Equiv.Perm (Fin 16)) :
    coefficientExact (fun s => u (sigma s)) (fun s => v (sigma s)) (fun s => w (sigma s)) := by
  intro i j k
  exact (Equiv.sum_comp sigma (fun s => u s i*v s j*w s k)).trans (he i j k)

theorem prefix_step (u v : Rows) (w : Outputs) (he : coefficientExact u v w)
    (a : Fin 3) (hh : Partial a.val u v w) :
    ∃ u' v' : Rows, ∃ w' : Outputs, coefficientExact u' v' w' ∧ Partial (a.val+1) u' v' w' := by
  obtain ⟨p,hp,hne⟩ := fresh_pivot u v w he a hh
  let sigma : Equiv.Perm (Fin 16) := Equiv.swap p (slot a)
  let up := exchangeInputs u a p
  let vp := exchangeInputs v a p
  let wp := exchangeOutputs w a p
  let u' : Rows := fun s => up (sigma s)
  let v' : Rows := fun s => vp (sigma s)
  let w' : Outputs := fun s => wp (sigma s)
  have hex : coefficientExact up vp wp := exchange_exact u v w he a p hne
  have ha : sigma (slot a)=p := Equiv.swap_apply_right _ _
  refine ⟨u',v',w',permutation_exact up vp wp hex sigma,?_⟩
  intro b hb
  by_cases hba : b.val<a.val
  · have hbp : slot b≠p := by intro heq;have hv:=congrArg Fin.val heq;change b.val=p.val at hv;omega
    have hbx : slot b≠slot a := by intro heq;have hv:=congrArg Fin.val heq;change b.val=a.val at hv;omega
    have hfix : sigma (slot b)=slot b := Equiv.swap_apply_of_ne_of_ne hbp hbx
    have hprev := hh b hba
    refine ⟨?_,?_,?_⟩
    · simpa only [u',up,hfix,exchangeInputs,ite_eq_right hbp] using hprev.1
    · simpa only [v',vp,hfix,exchangeInputs,ite_eq_right hbp] using hprev.2.1
    · intro s
      have hzero : evaluation b (w p)=0 := by
        rw [hprev.2.2 p,ite_eq_right (Ne.symm hbp)]
      have heval := exchange_preserves_zero_evaluation w a b p hzero (sigma s)
      change evaluation b (exchangeOutputs w a p (sigma s))=_
      rw [heval,hprev.2.2]
      have hiff : sigma s=slot b ↔ s=slot b := by
        constructor
        · intro hs
          exact sigma.injective (hs.trans hfix.symm)
        · intro hs
          rw [hs]
          exact hfix
      simp only [hiff]
  · have heq : b=a := Fin.ext (by omega)
    subst b
    refine ⟨?_,?_,?_⟩
    · simp only [u',up,ha,exchangeInputs,ite_true]
    · simp only [v',vp,ha,exchangeInputs,ite_true]
    · intro s
      change evaluation a (exchangeOutputs w a p (sigma s))=_
      rw [exchange_unit_evaluation w a p hne]
      have hiff : sigma s=p ↔ s=slot a := by
        rw [← ha]
        exact sigma.injective.eq_iff
      simp only [hiff]

theorem prefix_exists (n : Nat) (hn : n≤3) (u v : Rows) (w : Outputs)
    (he : coefficientExact u v w) :
    ∃ u' v' : Rows, ∃ w' : Outputs, coefficientExact u' v' w' ∧ Partial n u' v' w' := by
  induction n with
  | zero => exact ⟨u,v,w,he,by intro a ha;omega⟩
  | succ n ih =>
    obtain ⟨un,vn,wn,hen,hpn⟩ := ih (by omega)
    exact prefix_step un vn wn hen ⟨n,by omega⟩ hpn

theorem three_fixed_exists (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    ∃ u' v' : Rows, ∃ w' : Outputs, coefficientExact u' v' w' ∧
      ∀ a : Fin 3, u' (slot a)=selected a ∧ v' (slot a)=selected a ∧
        ∀ s, evaluation a (w' s)=if s=slot a then 1 else 0 := by
  obtain ⟨un,vn,wn,hen,hpn⟩ := prefix_exists 3 le_rfl u v w he
  exact ⟨un,vn,wn,hen,fun a => hpn a a.isLt⟩

#print axioms fresh_pivot
#print axioms permutation_exact
#print axioms prefix_step
#print axioms prefix_exists
#print axioms three_fixed_exists
end
end TanukiP62.ThreeEvaluation
