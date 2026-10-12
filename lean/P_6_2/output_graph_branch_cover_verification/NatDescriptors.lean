import P_6_2.output_graph_branch_cover_verification.MaskSets
import P_6_2.output_graph_branch_cover_verification.DescriptorDataTypes
namespace TanukiP62.OutputGraphBranchCover
open BitMasks MaskSets
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def maskWord (n : Nat) : Fin 2048 := ⟨n%2048,Nat.mod_lt _ (by decide)⟩
def maskXor (v u : Fin 2048) : Fin 2048 :=
  ⟨v.val ^^^ u.val,by change v.val ^^^ u.val<2^11;exact Nat.xor_lt_two_pow v.isLt u.isLt⟩
def stabilizerWord (s : Nat) : Fin 64 := ⟨s%64,Nat.mod_lt _ (by decide)⟩

structure MaskSystem where
  lower : Fin 2048 → Nat
  action : Fin 6 → Fin 2048 → Fin 2048
  colors : Nat → Nat
  translates : Nat → Fin 2048 → Nat
  normalizations : Fin 64 → Nat
  spans : Nat → Nat
  dependencies : Nat → Nat
  colors_meaning : ∀ (b : Nat) (v : Fin 2048),mem (colors b) v.val ↔ lower v≤b
  translates_meaning : ∀ (b : Nat) (u v : Fin 2048),mem (translates b u) v.val ↔ lower (maskXor v u)≤b
  normalizations_meaning : ∀ (s : Fin 64) (v : Fin 2048),
    mem (normalizations s) v.val ↔ ∀ g : Fin 6,mem s.val g.val → v.val≤(action g v).val
  dependencies_meaning : ∀ (i : Nat) (v : Fin 2048),mem (dependencies i) v.val ↔ mem (spans i) (v.val/8)

def nonEvaluationMask : Nat := fullMask ^^^ 255

theorem nonEvaluation_mem (v : Fin 2048) : mem nonEvaluationMask v.val ↔ 8≤v.val := by
  rw [nonEvaluationMask,complement_mem]
  change (¬ (2^8-1).testBit v.val=true) ↔ 8≤v.val
  rw [Nat.testBit_two_pow_sub_one]
  simp only [decide_eq_true_eq]
  omega

theorem stabilizer_word_mem (s : Nat) (g : Fin 6) :
    mem (stabilizerWord s).val g.val ↔ mem s g.val := by
  change Nat.testBit (s%2^6) g.val=true ↔ Nat.testBit s g.val=true
  rw [Nat.testBit_mod_two_pow]
  simp only [g.isLt,decide_true,Bool.true_and]

def descriptorInitial (e : MaskSystem) (d : RawBranchDescriptor) : Nat :=
  ((e.colors d.basisBound &&& nonEvaluationMask) &&& (fullMask ^^^ e.dependencies d.spanIndex)) &&&
    e.normalizations (stabilizerWord d.stabilizerMask)

def descriptorSurvivors (e : MaskSystem) (d : RawBranchDescriptor) : Nat :=
  (d.queries.toList.map (fun q => e.translates q.2 (maskWord q.1))).foldl Nat.land (descriptorInitial e d)

def DescriptorSurvives (e : MaskSystem) (d : RawBranchDescriptor) (v : Fin 2048) : Prop :=
  ((e.lower v≤d.basisBound ∧ 8≤v.val) ∧ ¬mem (e.spans d.spanIndex) (v.val/8)) ∧
    (∀ g : Fin 6,mem d.stabilizerMask g.val → v.val≤(e.action g v).val) ∧
    ∀ q ∈ d.queries.toList,e.lower (maskXor v (maskWord q.1))≤q.2

theorem descriptor_survivor_mem (e : MaskSystem) (d : RawBranchDescriptor) (v : Fin 2048) :
    mem (descriptorSurvivors e d) v.val ↔ DescriptorSurvives e d v := by
  unfold descriptorSurvivors
  rw [fold_and_mem]
  unfold descriptorInitial
  simp only [mem_and,e.colors_meaning,nonEvaluation_mem,complement_mem,
    e.dependencies_meaning,e.normalizations_meaning,stabilizer_word_mem,
    List.forall_mem_map,e.translates_meaning,DescriptorSurvives,and_assoc]

def descriptorCover (e : MaskSystem) (d : RawBranchDescriptor) : Bool :=
  (descriptorSurvivors e d &&& childMask d.childCandidates.toList)==descriptorSurvivors e d

theorem descriptor_cover_sound (e : MaskSystem) (d : RawBranchDescriptor)
    (hc : descriptorCover e d=true) (v : Fin 2048) (hv : DescriptorSurvives e d v) :
    v.val ∈ d.childCandidates.toList := by
  have he : descriptorSurvivors e d &&& childMask d.childCandidates.toList=descriptorSurvivors e d := by
    simpa only [descriptorCover,beq_iff_eq] using hc
  exact (child_mem _ _).mp (inclusion _ _ he _ ((descriptor_survivor_mem e d v).mpr hv))

#print axioms descriptor_survivor_mem
#print axioms descriptor_cover_sound
end TanukiP62.OutputGraphBranchCover
