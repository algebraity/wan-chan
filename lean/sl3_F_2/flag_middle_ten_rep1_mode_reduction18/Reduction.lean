import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.CacheChecks
import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.Domains
import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.Capacities
import sl3_F_2.flag_near5_exclusion18.OrdinarySymmetry
import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.ModePartition0
import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.ModePartition1
import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.ModePartition2
import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.ModePartition3
import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.ModePartition4
import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.ModePartition5
import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.ModePartition6
namespace Sl3Rank.BinaryMinor.Rep1
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem all_mode_partitions (a b c : Fin 7) :
 simple a b c (modeWitness a b c) ∨ modeLinear a b c=true ∨
 retained (retainRef a b c)=choiceIndex a b c := by
 fin_cases a
 · exact mode_partition_0 b c
 · exact mode_partition_1 b c
 · exact mode_partition_2 b c
 · exact mode_partition_3 b c
 · exact mode_partition_4 b c
 · exact mode_partition_5 b c
 · exact mode_partition_6 b c

theorem retained_choices_eq (i : Fin 130) (a b c : Fin 7)
 (h : retained i=choiceIndex a b c) : retainedA i=a ∧ retainedB i=b ∧ retainedC i=c := by
 have hh := congrArg Fin.val h
 dsimp only [choiceIndex] at hh
 refine ⟨Fin.ext ?_,Fin.ext ?_,Fin.ext ?_⟩ <;>
   dsimp only [retainedA,retainedB,retainedC] <;> omega

theorem actual_retained_memberships (C : CompletionAt 1) :
 ∃ i j : Fin 130,(∀ t,C.E.b t∈spanL 7 (bases (retainedBasis i t))) ∧
   (∀ t,C.E.c t∈spanL 7 (bases (retainedBasis j t))) := by
 obtain ⟨a,b,hbase,hmode⟩ := actual_domain_memberships C
 have find (side : Bool) : ∃ i : Fin 130,∀ t,
     (if side then C.E.b t else C.E.c t)∈spanL 7 (bases (retainedBasis i t)) := by
   let ch := if side then a else b
   have hm := hmode side
   rcases all_mode_partitions (ch 0) (ch 1) (ch 2) with hs | hl | hr
   · exact False.elim (actual_simple_impossible C side _ _ _ hm _ hs)
   · have hall : ∀ a b c : Fin 7,modeLinear a b c=false := by decide +kernel
     have hn := hall (ch 0) (ch 1) (ch 2)
     rw [hn] at hl
     contradiction
   · refine ⟨retainRef (ch 0) (ch 1) (ch 2),?_⟩
     have he := retained_choices_eq _ _ _ _ hr
     intro t
     simpa only [retained_basis_checked,he.1,he.2.1,he.2.2,modeBasis] using hm t
 obtain ⟨i,hi⟩ := find true
 obtain ⟨j,hj⟩ := find false
 exact ⟨i,j,hi,hj⟩

theorem ordinary_negative_pair_impossible
 (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (he : E.eval=tau.map R Q Q)
 (hq : ∀ t,E.a t=vec 4 (firstCodes 1 t).val) (i j : Fin 130)
 (hu : ∀ t,E.b t∈spanL 7 (bases (retainedBasis i t)))
 (hv : ∀ t,E.c t∈spanL 7 (bases (retainedBasis j t)))
 (h : (pairMask i j).val<256) : False := by
 apply two_mode_separator_impossible (separatorPool ⟨(pairMask i j).val,h⟩) E _ he
   (fun t => bases (retainedBasis i t)) (fun t => bases (retainedBasis j t)) hu hv
 · intro t
   rw [hq t]
   exact all_negative_pairs i j h t
 · exact all_targets _
end Sl3Rank.BinaryMinor.Rep1
#print axioms Sl3Rank.BinaryMinor.Rep1.ordinary_negative_pair_impossible
#print axioms Sl3Rank.BinaryMinor.Rep1.actual_retained_memberships
