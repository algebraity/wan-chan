import P_6_2.output_graph_branch_cover_verification.FiberCheck0000
import P_6_2.output_graph_branch_cover_verification.FiberCheck0001
import P_6_2.output_graph_branch_cover_verification.FiberCheck0002
import P_6_2.output_graph_branch_cover_verification.FiberCheck0003
import P_6_2.output_graph_branch_cover_verification.FiberCheck0004
import P_6_2.output_graph_branch_cover_verification.FiberCheck0005
import P_6_2.output_graph_branch_cover_verification.FiberCheck0006
import P_6_2.output_graph_branch_cover_verification.FiberCheck0007
import P_6_2.output_graph_branch_cover_verification.FiberCheck0008
import P_6_2.output_graph_branch_cover_verification.FiberCheck0009
import P_6_2.output_graph_branch_cover_verification.FiberCheck0010
import P_6_2.output_graph_branch_cover_verification.FiberCheck0011
import P_6_2.output_graph_branch_cover_verification.FiberCheck0012
import P_6_2.output_graph_branch_cover_verification.FiberCheck0013
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem zero_fiber_checked : FiberMasks.fiberMask 0=0 := by decide +kernel

theorem getD_fallback_checked {α : Type} (xs : Array α) (i : Nat) (fallback : α)
    (h : xs.size≤i) : xs.getD i fallback=fallback := by
  rw [Array.getD_eq_getD_getElem?,Array.getElem?_eq_none h]
  rfl

theorem fiber_block_getters (ps ds : Array Nat) (hc : fiberBlockCheck ps ds=true) (r : Nat) :
    ds.getD r 0=FiberMasks.fiberMask (ps.getD r 0) := by
  have h := fiber_block_checks ps ds hc
  by_cases hr : r<ps.size
  · have hd : r<ds.size := by rw [←h.1];exact hr
    have hz : r<(ps.toList.zip ds.toList).length := by
      simp only [List.length_zip,Array.length_toList]
      exact Nat.lt_min.mpr ⟨hr,hd⟩
    have hm := List.getElem_mem hz
    have hf := h.2 ((ps.toList.zip ds.toList)[r]) hm
    simp only [List.getElem_zip,Array.getElem_toList] at hf
    simp only [fiberPairCheck,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at hf
    rw [←Array.getElem_eq_getD (xs:=ds) (i:=r) (h:=hd) 0,←Array.getElem_eq_getD (xs:=ps) (i:=r) (h:=hr) 0]
    exact hf.2
  · have hp : ps.size≤r := by omega
    have hd : ds.size≤r := by rw [←h.1];exact hp
    rw [getD_fallback_checked ds r 0 hd,getD_fallback_checked ps r 0 hp,zero_fiber_checked]

theorem fiber_block_dispatch_getters (b r : Nat) :
    (dependencyMaskBlock b).getD r 0=FiberMasks.fiberMask ((projectedSpanBlock b).getD r 0) := by
  by_cases hb : b<14
  · have hcases : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 ∨ b=5 ∨ b=6 ∨ b=7 ∨ b=8 ∨ b=9 ∨ b=10 ∨ b=11 ∨ b=12 ∨ b=13 := by omega
    rcases hcases with h0|h1|h2|h3|h4|h5|h6|h7|h8|h9|h10|h11|h12|h13
    · subst b
      change dependencyMaskBlock0000.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0000.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0000 r
    · subst b
      change dependencyMaskBlock0001.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0001.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0001 r
    · subst b
      change dependencyMaskBlock0002.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0002.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0002 r
    · subst b
      change dependencyMaskBlock0003.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0003.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0003 r
    · subst b
      change dependencyMaskBlock0004.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0004.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0004 r
    · subst b
      change dependencyMaskBlock0005.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0005.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0005 r
    · subst b
      change dependencyMaskBlock0006.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0006.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0006 r
    · subst b
      change dependencyMaskBlock0007.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0007.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0007 r
    · subst b
      change dependencyMaskBlock0008.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0008.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0008 r
    · subst b
      change dependencyMaskBlock0009.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0009.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0009 r
    · subst b
      change dependencyMaskBlock0010.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0010.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0010 r
    · subst b
      change dependencyMaskBlock0011.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0011.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0011 r
    · subst b
      change dependencyMaskBlock0012.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0012.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0012 r
    · subst b
      change dependencyMaskBlock0013.getD r 0=FiberMasks.fiberMask (projectedSpanBlock0013.getD r 0)
      exact fiber_block_getters _ _ fiber_check_0013 r
  · simp only [dependencyMaskBlock,projectedSpanBlock,if_neg hb]
    rw [getD_fallback_checked #[] r 0 (by simp)]
    exact zero_fiber_checked.symm

theorem fiber_getter_all (i : Nat) :
    getDependencyMask i=FiberMasks.fiberMask (getProjectedSpan i) := by
  exact fiber_block_dispatch_getters (i/256) (i%256)

#print axioms fiber_block_getters
#print axioms fiber_getter_all
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
