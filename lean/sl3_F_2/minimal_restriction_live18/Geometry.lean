import sl3_F_2.minimal_restriction_live18.Main
import sl3_F_2.centralizer_tight_clusters18.Kernel

namespace Sl3Rank.Sl3.MinimalLive
open Matrix Bits Sat PC
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

theorem kernel8_complete (x y : ℕ) (h : vec 8 y∈radical tau (vec 8 x)) : kernel8 x y=true := by
  apply decide_eq_true
  intro i
  have hz := congrFun (mem_radical.1 h) i
  rw [contract1_vec] at hz
  change (∑ j : Fin 8,bitF (contrRows x i) j*bitF y j)=0 at hz
  have hb := xorList_select 8 y (fun j => (contrRows x i).testBit j)
  have he : bF (xorList (((List.range 8).filter (fun j => y.testBit j)).map
      (fun j => (contrRows x i).testBit j)))=0 := by
    rw [hb]
    simpa only [bF_testBit,mul_comm] using hz
  have hf : ∀ b : Bool,bF b=0 → b=false := by decide +kernel
  exact hf _ he

structure FlagRec where
  x : ℕ
  rows : List ℕ
deriving DecidableEq

def FlagRec.ready (p : FlagRec) : Bool := decide
  (p.x∈flagsL ∧ p.rows.length=4 ∧ ∀ y∈p.rows,y<256) &&
  p.rows.all (kernel8 p.x) && (List.range 256).all (fun y =>
    !kernel8 p.x y || decide (reduce (echelon 8 p.rows) y=0))

theorem FlagRec.facts (p : FlagRec) (hp : p.ready=true) :
    p.x∈flagsL ∧ p.rows.length=4 ∧ (∀ y∈p.rows,y<256) ∧
      spanL 8 p.rows=radical tau (vec 8 p.x) := by
  have hparts : (p.x∈flagsL ∧ p.rows.length=4 ∧ ∀ y∈p.rows,y<256) ∧
      p.rows.all (kernel8 p.x)=true ∧ (List.range 256).all (fun y =>
        !kernel8 p.x y || decide (reduce (echelon 8 p.rows) y=0))=true := by
    simpa only [FlagRec.ready,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using hp
  refine ⟨hparts.1.1,hparts.1.2.1,hparts.1.2.2,le_antisymm ?_ ?_⟩
  · apply Submodule.span_le.2
    intro v hv
    obtain ⟨y,hy,rfl⟩ := hv
    exact kernel8_sound p.x y (List.all_eq_true.1 hparts.2.1 y hy)
  · intro v hv
    obtain ⟨y,hy,rfl⟩ := exists_vec 8 v
    have hk := kernel8_complete p.x y hv
    have hc := List.all_eq_true.1 hparts.2.2 y (List.mem_range.2 (by simpa using hy))
    have hr : reduce (echelon 8 p.rows) y=0 := by simpa [hk] using hc
    exact vec_mem_spanL_of_reduce_zero p.rows y hr

end Sl3Rank.Sl3.MinimalLive
#print axioms Sl3Rank.Sl3.MinimalLive.FlagRec.facts
