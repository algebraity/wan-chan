import P_6_2.output_graph_branch_cover_verification.CommonBaseDefinitions
import P_6_2.output_graph_branch_cover_verification.ColorTranslationLift
import P_6_2.output_graph_branch_cover_verification.NatDescriptors
namespace TanukiP62.OutputGraphBranchCover.CommonMasks
open OutputGraphSymmetry BitMasks MaskSets FiberMasks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def BaseChecked : Prop := ∀ v : Fin 2048,baseRowCheck v.val=true

theorem checked_lower_bound (h : BaseChecked) (v : Fin 2048) : lowerWord v≤6 := by
  have hv:=h v
  simp only [baseRowCheck,Bool.and_eq_true,decide_eq_true_eq] at hv
  exact hv.1.1

theorem checked_color_mem (h : BaseChecked) (b : Fin 7) (v : Fin 2048) :
    mem (colorMasks[b.val]!) v.val ↔ lowerWord v≤b.val := by
  have hv:=h v
  simp only [baseRowCheck,Bool.and_eq_true,decide_eq_true_eq] at hv
  have hc := (List.all_eq_true.mp hv.1.2) b.val (List.mem_range.mpr b.isLt)
  have he := beq_iff_eq.mp hc
  simp only [mem,he,decide_eq_true_eq,lowerWord]

theorem groupIndex_val (g : Fin 6) : groupIndex g.val=g := by
  apply Fin.ext
  exact Nat.mod_eq_of_lt g.isLt

theorem checked_single_normalization_mem (h : BaseChecked) (g : Fin 6) (v : Fin 2048) :
    mem (singleNormalizationMasks[g.val]!) v.val ↔ v.val≤(wordAction g v).val := by
  have hv:=h v
  simp only [baseRowCheck,Bool.and_eq_true,decide_eq_true_eq] at hv
  have hc := (List.all_eq_true.mp hv.2) g.val (List.mem_range.mpr g.isLt)
  simp only [Bool.and_eq_true] at hc
  have he := beq_iff_eq.mp hc.1
  simp only [groupIndex_val] at he
  simp only [mem,he,decide_eq_true_eq,wordAction]

theorem checked_fixed_mem (h : BaseChecked) (g : Fin 6) (v : Fin 2048) :
    mem (fixedMasks[v.val]!) g.val ↔ wordAction g v=v := by
  have hv:=h v
  simp only [baseRowCheck,Bool.and_eq_true,decide_eq_true_eq] at hv
  have hc := (List.all_eq_true.mp hv.2) g.val (List.mem_range.mpr g.isLt)
  simp only [Bool.and_eq_true] at hc
  have he := beq_iff_eq.mp hc.2
  simp only [groupIndex_val] at he
  simp only [mem,he,beq_iff_eq,Fin.ext_iff,wordAction]

theorem checked_normalization_mem (h : BaseChecked) (hn : normalizationCheck=true)
    (s : Fin 64) (v : Fin 2048) :
    mem (normalizationMasks[s.val]!) v.val ↔
      ∀ g : Fin 6,mem s.val g.val → v.val≤(wordAction g v).val := by
  have hc := (List.all_eq_true.mp hn) s.val (List.mem_range.mpr s.isLt)
  have he := beq_iff_eq.mp hc
  rw [he]
  unfold normalizationFromBase
  have hr : (((List.finRange 6).filter (fun g => s.val.testBit g.val)).map
      (fun g => singleNormalizationMasks[g.val]!)).foldl Nat.land fullMask =
      ((List.finRange 6).filter (fun g => s.val.testBit g.val)).foldl
      (fun m g => m &&& singleNormalizationMasks[g.val]!) fullMask := by
    rw [List.foldl_map]
    rfl
  rw [← hr,fold_and_mem]
  constructor
  · rintro ⟨_,hm⟩ g hg
    apply (checked_single_normalization_mem h g v).mp
    apply hm
    exact List.mem_map.mpr ⟨g,List.mem_filter.mpr ⟨List.mem_finRange g,hg⟩,rfl⟩
  · intro hg
    refine ⟨full_mem v,?_⟩
    intro m hm
    obtain ⟨g,hgmem,rfl⟩ := List.mem_map.mp hm
    have hbit := (List.mem_filter.mp hgmem).2
    exact (checked_single_normalization_mem h g v).mpr (hg g hbit)

def saturatedColors (b : Nat) : Nat := if b<6 then colorMasks[b]! else fullMask

def saturatedTranslates (b : Nat) (u : Fin 2048) : Nat :=
  if b<6 then translatedBlock b u.val else fullMask

theorem saturated_colors_meaning (h : BaseChecked) (b : Nat) (v : Fin 2048) :
    mem (saturatedColors b) v.val ↔ lowerWord v≤b := by
  unfold saturatedColors
  split_ifs with hb
  · exact checked_color_mem h ⟨b,by omega⟩ v
  · have hlo:=checked_lower_bound h v
    exact iff_of_true (full_mem v) (by omega)

theorem saturated_translates_meaning (h : BaseChecked) (b : Nat) (u v : Fin 2048) :
    mem (saturatedTranslates b u) v.val ↔ lowerWord (maskXor v u)≤b := by
  unfold saturatedTranslates
  split_ifs with hb
  · have ht:=certified_translation_mem ⟨b,hb⟩ u v
    have hc:=checked_color_mem h ⟨b,by omega⟩ (maskXor v u)
    exact ht.trans hc
  · have hlo:=checked_lower_bound h (maskXor v u)
    exact iff_of_true (full_mem v) (by omega)

def certifiedMaskSystem (h : BaseChecked) (hn : normalizationCheck=true)
    (spans dependencies : Nat → Nat)
    (hd : ∀ i,dependencies i=fiberMask (spans i)) : MaskSystem where
  lower:=lowerWord
  action:=wordAction
  colors:=saturatedColors
  translates:=saturatedTranslates
  normalizations:=fun s => normalizationMasks[s.val]!
  spans:=spans
  dependencies:=dependencies
  colors_meaning:=saturated_colors_meaning h
  translates_meaning:=saturated_translates_meaning h
  normalizations_meaning:=checked_normalization_mem h hn
  dependencies_meaning:=by
    intro i v
    rw [hd i]
    exact fiber_mem (spans i) v

#print axioms checked_lower_bound
#print axioms checked_color_mem
#print axioms checked_single_normalization_mem
#print axioms checked_fixed_mem
#print axioms checked_normalization_mem
#print axioms saturated_colors_meaning
#print axioms saturated_translates_meaning
#print axioms certifiedMaskSystem
end
end TanukiP62.OutputGraphBranchCover.CommonMasks
