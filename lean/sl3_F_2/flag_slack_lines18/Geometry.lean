import sl3_F_2.minimal_restriction_live18.Basis
import sl3_F_2.flag_slack_lines18.Counts

namespace Sl3Rank.Sl3.FlagSlack
open Matrix Finset Bits MinimalLive
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

def rows (p : FlagRec) : Matrix (Fin 4) (Fin 8) F2 := ofRows 8 fun i => p.rows.getD i.val 0

theorem rows_mem (p : FlagRec) (hp : p∈flagRecords) (i : Fin 4) :
    rows p i∈radical tau (vec 8 p.x) := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  have hi : i.val<p.rows.length := by omega
  have hm : p.rows.getD i.val 0∈p.rows := by
    rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi,Option.getD_some]
    exact List.getElem_mem hi
  rw [← hf.2.2.2]
  exact vec_mem_spanL hm

theorem rows_vanish_iff (p : FlagRec) (hp : p∈flagRecords) (v : Fin 8 → F2) :
    rows p*ᵥ v=0 ↔ ∀ w∈radical tau (vec 8 p.x),v ⬝ᵥ w=0 := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  rw [p.vanish_iff hp]
  constructor
  · intro hz y hy
    obtain ⟨i,hi,he⟩ := List.getElem_of_mem hy
    have hi4 : i<4 := by omega
    have h := congrFun hz (⟨i,hi4⟩ : Fin 4)
    change vec 8 (p.rows.getD i 0) ⬝ᵥ v=0 at h
    rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi,Option.getD_some,he,dotProduct_comm] at h
    exact h
  · intro h
    funext i
    have hi : i.val<p.rows.length := by omega
    have hm : p.rows.getD i.val 0∈p.rows := by
      rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi,Option.getD_some]
      exact List.getElem_mem hi
    change vec 8 (p.rows.getD i.val 0) ⬝ᵥ v=0
    rw [dotProduct_comm]
    exact h _ hm

theorem rows_live_eq {r : ℕ} (p : FlagRec) (hp : p∈flagRecords) (f : Fin r → Fin 8 → F2) :
    rowLive (rows p) f=subspaceLive f (radical tau (vec 8 p.x)) :=
  rowLive_eq (rows p) f _ (rows_vanish_iff p hp)

theorem rows_radical (p : FlagRec) (hp : p∈flagRecords) :
    rows p*tau.contract1 (vec 8 p.x)=0 ∧ tau.contract1 (vec 8 p.x)*(rows p)ᵀ=0 := by
  have hr : tau.contract1 (vec 8 p.x)*(rows p)ᵀ=0 := by
    ext i j
    change (tau.contract1 (vec 8 p.x)*ᵥ rows p j) i=0
    exact congrFun (mem_radical.1 (rows_mem p hp j)) i
  have hl := congrArg Matrix.transpose hr
  rw [Matrix.transpose_mul,Matrix.transpose_transpose,tau_isSymm.contract1_symm,
    Matrix.transpose_zero] at hl
  exact ⟨hl,hr⟩

end Sl3Rank.Sl3.FlagSlack
#print axioms Sl3Rank.Sl3.FlagSlack.rows_radical
