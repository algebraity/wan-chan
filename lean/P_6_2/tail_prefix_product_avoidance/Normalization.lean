import P_6_2.tail_prefix_product_avoidance.Classification
import P_6_2.tail_sorting.Shape

open scoped BigOperators
namespace TanukiP62.TailPrefixAvoidance
open ThreeEvaluation
noncomputable section
set_option maxHeartbeats 400000

abbrev tail := ThreeEvaluation.tail

def replacementFirst : VecIn := ![0,1,0,0,0,0]
def replacementSecond : VecIn := selected 0

theorem replacement_valid : replacementFirst≠0 ∧ replacementSecond≠0 ∧ Good replacementFirst replacementSecond := by
  unfold replacementFirst replacementSecond Good selected
  decide +kernel

theorem tail_ne_slot (q : Fin 13) (a : Fin 3) : tail q≠slot a := by
  intro h
  have hh := congrArg Fin.val h
  change q.val+3=a.val at hh
  omega

def moveInput (u : Rows) (q : Fin 13) (replacement : VecIn) : Rows :=
  fun s => if s=tail q then replacement else u s

def moveOutput (w : Outputs) (a : Fin 3) (q : Fin 13) : Outputs :=
  fun s => if s=tail q then 0 else if s=slot a then w (slot a)+w (tail q) else w s

/-- Absorb one matching tail output into its unchanged prefix dyad. -/
theorem move_exact (u v : Rows) (w : Outputs) (he : coefficientExact u v w) (hs : Shape u v w)
    (a : Fin 3) (q : Fin 13) (hm : u (tail q)=selected a ∧ v (tail q)=selected a) :
    coefficientExact (moveInput u q replacementFirst) (moveInput v q replacementSecond) (moveOutput w a q) := by
  intro i j k
  let t : F2 := u (tail q) i*v (tail q) j*w (tail q) k
  have hterm : ∀ s : Fin 16,
      moveInput u q replacementFirst s i*moveInput v q replacementSecond s j*moveOutput w a q s k =
        u s i*v s j*w s k+(if s=slot a then t else 0)-(if s=tail q then t else 0) := by
    intro s
    by_cases hq : s=tail q
    · subst s
      simp [moveInput,moveOutput,tail_ne_slot,t]
    · by_cases ha : s=slot a
      · subst s
        simp only [moveInput,moveOutput,ite_eq_right hq,ite_true,Pi.add_apply]
        rw [(hs.1 a).1,(hs.1 a).2]
        dsimp [t]
        rw [hm.1,hm.2]
        ring
      · simp only [moveInput,moveOutput,ite_eq_right hq,ite_eq_right ha,add_zero,sub_zero]
  simp_rw [hterm]
  rw [Finset.sum_sub_distrib,Finset.sum_add_distrib]
  simp only [Finset.sum_ite_eq',Finset.mem_univ,ite_true]
  rw [he]
  ring

theorem move_shape (u v : Rows) (w : Outputs) (hs : Shape u v w) (a : Fin 3) (q : Fin 13) :
    Shape (moveInput u q replacementFirst) (moveInput v q replacementSecond) (moveOutput w a q) := by
  refine ⟨?_,?_,?_⟩
  · intro b
    simpa only [moveInput,ite_eq_right (tail_ne_slot q b).symm] using hs.1 b
  · intro s
    by_cases h : s=tail q
    · simp only [moveInput,ite_eq_left h]
      exact ⟨replacement_valid.1,replacement_valid.2.1⟩
    · simp only [moveInput,ite_eq_right h]
      exact hs.2.1 s
  · intro b s
    have hz : evaluation b (w (tail q))=0 := by
      rw [hs.2.2]
      exact ite_eq_right (tail_ne_slot q b)
    by_cases hq : s=tail q
    · subst s
      simp only [moveOutput,ite_true,evaluation,outputEval,Pi.zero_apply,mul_zero,
        Finset.sum_const_zero,ite_eq_right (tail_ne_slot q b)]
    · by_cases ha : s=slot a
      · subst s
        simp only [moveOutput,ite_eq_right hq,ite_true,evaluation_add,hz,add_zero]
        exact hs.2.2 b (slot a)
      · simp only [moveOutput,ite_eq_right hq,ite_eq_right ha]
        exact hs.2.2 b s

theorem move_target_good (u v : Rows) (q : Fin 13) :
    Good (moveInput u q replacementFirst (tail q)) (moveInput v q replacementSecond (tail q)) := by
  simpa only [moveInput,ite_true] using replacement_valid.2.2

theorem move_other_inputs (u : Rows) (replacement : VecIn) (q s : Fin 13) (hne : s≠q) :
    moveInput u q replacement (tail s)=u (tail s) := by
  have h : tail s≠tail q := by
    intro h
    apply hne
    exact Fin.ext (by have hh := congrArg Fin.val h;change s.val+3=q.val+3 at hh;omega)
  exact ite_eq_right h

/-- Normalize all thirteen tails, preserving exactness and the full shape. -/
theorem avoidance_exists (u v : Rows) (w : Outputs) (he : coefficientExact u v w) (hs : Shape u v w) :
    ∃ u' v' : Rows, ∃ w' : Outputs, coefficientExact u' v' w' ∧ Shape u' v' w' ∧
      ∀ s : Fin 13, Good (u' (tail s)) (v' (tail s)) := by
  have hstep : ∀ n : Nat, n ≤ 13 → ∃ un vn : Rows, ∃ wn : Outputs,
      coefficientExact un vn wn ∧ Shape un vn wn ∧
      ∀ s : Fin 13, s.val < n → Good (un (tail s)) (vn (tail s)) := by
    intro n
    induction n with
    | zero =>
      intro _
      exact ⟨u,v,w,he,hs,by intro s h;omega⟩
    | succ n ih =>
      intro hn
      obtain ⟨un,vn,wn,hen,hsn,hgn⟩ := ih (by omega)
      let q : Fin 13 := ⟨n,by omega⟩
      by_cases hg : Good (un (tail q)) (vn (tail q))
      · refine ⟨un,vn,wn,hen,hsn,?_⟩
        intro s hsnat
        by_cases h : s.val < n
        · exact hgn s h
        · have heq : s=q := Fin.ext (by dsimp [q];omega)
          rw [heq]
          exact hg
      · obtain ⟨a,ha⟩ : ∃ a : Fin 3, un (tail q)=selected a ∧ vn (tail q)=selected a := by
          simpa only [Good,not_forall,not_not] using hg
        refine ⟨moveInput un q replacementFirst,moveInput vn q replacementSecond,moveOutput wn a q,
          move_exact un vn wn hen hsn a q ha,move_shape un vn wn hsn a q,?_⟩
        intro s hsnat
        by_cases h : s=q
        · rw [h]
          exact move_target_good un vn q
        · rw [move_other_inputs un replacementFirst q s h,move_other_inputs vn replacementSecond q s h]
          apply hgn s
          have hneq : s.val≠n := by intro heq;apply h;exact Fin.ext heq
          omega
  obtain ⟨u',v',w',he',hs',hg⟩ := hstep 13 (by rfl)
  exact ⟨u',v',w',he',hs',fun s => hg s s.isLt⟩

#print axioms move_exact
#print axioms move_shape
#print axioms avoidance_exists
end
end TanukiP62.TailPrefixAvoidance
