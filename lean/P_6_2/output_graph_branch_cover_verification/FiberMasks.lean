import P_6_2.output_graph_branch_cover_verification.FiberMaskData
import P_6_2.output_graph_branch_cover_verification.BitMasks
namespace TanukiP62.OutputGraphBranchCover.FiberMasks
open BitMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def dilateStages : Nat → Nat → Nat
  | 0,m => m &&& blockMask 0
  | r+1,m => let x:=dilateStages r m
             (x ||| (x <<< (7*stride (r+1)))) &&& blockMask (r+1)

theorem dilate_bit : ∀ (r : Nat),r≤8 → ∀ (m : Nat) (v : Fin 2048),
    (dilateStages r m).testBit v.val=
      if (blockMask r).testBit v.val then m.testBit (source r v.val) else false := by
  intro r
  induction r with
  | zero =>
    intro _ m v
    have he : source 0 v.val=v.val := by
      simp [source,stride,Nat.div_eq_of_lt v.isLt,Nat.mod_eq_of_lt v.isLt]
    simp only [dilateStages,Nat.testBit_and,he]
    cases (blockMask 0).testBit v.val <;> simp
  | succ r ih =>
    intro hr m v
    have hb : r<8 := by omega
    let k : Fin 8 := ⟨r,hb⟩
    by_cases hc : (blockMask (r+1)).testBit v.val=true
    · have hf := stage_facts k v hc
      simp only [dilateStages,Nat.testBit_and,Nat.testBit_or,Nat.testBit_shiftLeft]
      rw [ih (by omega) m v]
      let u : Fin 2048 := ⟨v.val-7*stride (r+1),by have := v.isLt;omega⟩
      have hu := ih (by omega) m u
      change (dilateStages r m).testBit (v.val-7*stride (r+1))=_ at hu
      rw [hu]
      by_cases ho : (blockMask r).testBit v.val=true
      · simp only [k,ho,ite_true] at hf
        obtain ⟨he,hoff⟩ := hf
        by_cases hd : 7*stride (r+1)≤v.val
        · simp [hc,ho,hd,u,hoff hd,he]
        · simp [hc,ho,hd,u,he]
      · have ho' : (blockMask r).testBit v.val=false := Bool.eq_false_iff.mpr ho
        simp only [k,ho'] at hf
        obtain ⟨hd,hs,he⟩ := hf
        simp [hc,ho',hd,hs,u,he]
    · have hc' : (blockMask (r+1)).testBit v.val=false := Bool.eq_false_iff.mpr hc
      simp [dilateStages,Nat.testBit_and,hc']

theorem dilated_mem (m : Nat) (v : Fin 2048) :
    mem (dilateStages 8 m) v.val ↔ v.val%8=0 ∧ mem m (v.val/8) := by
  have hh := dilate_bit 8 (by decide) m v
  rw [(final_facts v).1] at hh
  by_cases hz : v.val%8=0
  · simp [mem,hh,hz,(final_facts v).2 hz]
  · simp [mem,hh,hz]

theorem fold_or_mem (xs : List Nat) (a v : Nat) :
    mem (xs.foldl Nat.lor a) v ↔ mem a v ∨ ∃ x ∈ xs,mem x v := by
  induction xs generalizing a with
  | nil => simp
  | cons x xs ih =>
    rw [List.foldl_cons,ih]
    change (mem (a ||| x) v ∨ ∃ y ∈ xs,mem y v) ↔ _
    rw [mem_or]
    constructor
    · rintro ((ha|hx)|⟨y,hy,hmy⟩)
      · exact Or.inl ha
      · exact Or.inr ⟨x,by simp,hx⟩
      · exact Or.inr ⟨y,by simp [hy],hmy⟩
    · rintro (ha|⟨y,hy,hmy⟩)
      · exact Or.inl (Or.inl ha)
      · rcases List.mem_cons.mp hy with he|hy
        · subst y;exact Or.inl (Or.inr hmy)
        · exact Or.inr ⟨y,hy,hmy⟩

def fiberMask (m : Nat) : Nat :=
  ((List.range 8).map (fun j => dilateStages 8 m <<< j)).foldl Nat.lor 0

theorem fiber_mem (m : Nat) (v : Fin 2048) :
    mem (fiberMask m) v.val ↔ mem m (v.val/8) := by
  unfold fiberMask
  rw [fold_or_mem]
  simp only [mem,Nat.zero_testBit,Bool.false_eq_true,false_or]
  constructor
  · rintro ⟨x,hx,hm⟩
    obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hx
    simp only [Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq] at hm
    obtain ⟨hd,hx⟩ := hm
    let u : Fin 2048 := ⟨v.val-j,by have := v.isLt;omega⟩
    have hh : mem (dilateStages 8 m) u.val := hx
    obtain ⟨hz,hm⟩ := (dilated_mem m u).mp hh
    have hq : (v.val-j)/8=v.val/8 := by
      have hb := List.mem_range.mp hj
      change (v.val-j)%8=0 at hz
      omega
    simpa only [u,hq,mem] using hm
  · intro hm
    let j := v.val%8
    have hj : j<8 := Nat.mod_lt _ (by decide)
    refine ⟨dilateStages 8 m <<< j,List.mem_map.mpr ⟨j,List.mem_range.mpr hj,rfl⟩,?_⟩
    rw [Nat.testBit_shiftLeft]
    have hd : j≤v.val := Nat.mod_le _ _
    have hz : (v.val-j)%8=0 := by dsimp [j];omega
    have hq : (v.val-j)/8=v.val/8 := by dsimp [j];omega
    let u : Fin 2048 := ⟨v.val-j,by have := v.isLt;omega⟩
    have hu : mem (dilateStages 8 m) u.val := (dilated_mem m u).mpr ⟨hz,by simpa only [u,hq,mem] using hm⟩
    simp only [hd,decide_true,Bool.true_and]
    exact hu

#print axioms dilate_bit
#print axioms fiber_mem
end TanukiP62.OutputGraphBranchCover.FiberMasks
