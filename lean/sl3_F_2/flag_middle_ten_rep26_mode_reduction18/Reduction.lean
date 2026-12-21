import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.CacheChecks
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Domains
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Capacities
import sl3_F_2.flag_near5_exclusion18.OrdinarySymmetry
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModePartition0
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModePartition1
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModePartition2
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModePartition3
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModePartition4
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModePartition5
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.ModePartition6
namespace Sl3Rank.BinaryMinor.Rep26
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

theorem ordinary_mode_linear_impossible (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
 (he : E.eval=tau.map R Q Q) (hq : ∀ t,E.a t=vec 4 (firstCodes 26 t).val)
 (a b c : Fin 7) (hu : ∀ t,E.b t∈spanL 7 (modeBasis a b c t))
 (hv : ∀ t,E.c t∈spanL 7 (baseBasis t)) (hl : modeLinear a b c=true) : False := by
 apply two_mode_separator_impossible (separatorPool (modeMask a b c)) E _ he
   (modeBasis a b c) baseBasis hu hv
 · intro t
   rw [hq t]
   exact all_mode_pairs a b c hl t
 · exact all_targets _

theorem actual_mode_linear_impossible (C : CompletionAt 26) (side : Bool) (a b c : Fin 7)
 (hu : ∀ t,(if side then C.E.b t else C.E.c t)∈spanL 7 (modeBasis a b c t))
 (hv : ∀ t,(if side then C.E.c t else C.E.b t)∈spanL 7 (baseBasis t))
 (hl : modeLinear a b c=true) : False := by
 cases side
 · have he : C.E.swap23.eval=tau.map R Q Q := by
     rw [Decomp.eval_swap23,C.restriction,← smallTarget_eq,small_target_swap23]
   exact ordinary_mode_linear_impossible C.E.swap23 he C.prescribed a b c hu hv hl
 · exact ordinary_mode_linear_impossible C.E C.restriction C.prescribed a b c hu hv hl

theorem retained_choices_eq (i : Fin 104) (a b c : Fin 7)
 (h : retained i=choiceIndex a b c) : retainedA i=a ∧ retainedB i=b ∧ retainedC i=c := by
 have hh := congrArg Fin.val h
 dsimp only [choiceIndex] at hh
 refine ⟨Fin.ext ?_,Fin.ext ?_,Fin.ext ?_⟩ <;>
   dsimp only [retainedA,retainedB,retainedC] <;> omega

theorem actual_retained_memberships (C : CompletionAt 26) :
 ∃ i j : Fin 104,(∀ t,C.E.b t∈spanL 7 (bases (retainedBasis i t))) ∧
   (∀ t,C.E.c t∈spanL 7 (bases (retainedBasis j t))) := by
 obtain ⟨a,b,hbase,hmode⟩ := actual_domain_memberships C
 have find (side : Bool) : ∃ i : Fin 104,∀ t,
     (if side then C.E.b t else C.E.c t)∈spanL 7 (bases (retainedBasis i t)) := by
   let ch := if side then a else b
   have hm := hmode side
   rcases all_mode_partitions (ch 0) (ch 1) (ch 2) with hs | hl | hr
   · exact False.elim (actual_simple_impossible C side _ _ _ hm _ hs)
   · exact False.elim (actual_mode_linear_impossible C side _ _ _ hm (by
       cases side
       · exact hbase true
       · exact hbase false) hl)
   · refine ⟨retainRef (ch 0) (ch 1) (ch 2),?_⟩
     have he := retained_choices_eq _ _ _ _ hr
     intro t
     simpa only [retained_basis_checked,he.1,he.2.1,he.2.2,modeBasis] using hm t
 obtain ⟨i,hi⟩ := find true
 obtain ⟨j,hj⟩ := find false
 exact ⟨i,j,hi,hj⟩

theorem ordinary_negative_pair_impossible
 (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (he : E.eval=tau.map R Q Q)
 (hq : ∀ t,E.a t=vec 4 (firstCodes 26 t).val) (i j : Fin 104)
 (hu : ∀ t,E.b t∈spanL 7 (bases (retainedBasis i t)))
 (hv : ∀ t,E.c t∈spanL 7 (bases (retainedBasis j t)))
 (h : (pairMask i j).val<260) : False := by
 apply two_mode_separator_impossible (separatorPool ⟨(pairMask i j).val,h⟩) E _ he
   (fun t => bases (retainedBasis i t)) (fun t => bases (retainedBasis j t)) hu hv
 · intro t
   rw [hq t]
   exact all_negative_pairs i j h t
 · exact all_targets _
end Sl3Rank.BinaryMinor.Rep26
#print axioms Sl3Rank.BinaryMinor.Rep26.ordinary_negative_pair_impossible
#print axioms Sl3Rank.BinaryMinor.Rep26.actual_retained_memberships
