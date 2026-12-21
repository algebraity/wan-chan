import T_7_2.rank_16_lower_bound.Complete
import T_7_2.residual_hyperplane_multiplicities.CombinedSmallOutputs
namespace TanukiT72.ResidualTailCaps
open InternalRank16 InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
def highQuery (m : Fin 56) : Fin 64 := ⟨m.val + 8, by omega⟩
def queryVec (m : Fin 56) : Vec := Contraction.mask (m.val + 8)
def highChild (m : Fin 56) : Fin 200 := actualChild node199 (m.val + 7)
def highCovector (m : Fin 56) : NonzeroCoordinates 7 := positiveCovector 7 ⟨m.val + 7, by omega⟩
theorem high_root_cover (m : Fin 56) : Nonempty (ChildCover (actualNodes ⟨199, by decide⟩)
    (actualNodes (highChild m)) (highCovector m)) := by
  fin_cases m
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map000
      ⟨7, by decide⟩ edgeCoordinates199_007
      (actual_maps_preserved ⟨0, by decide⟩) edge199_007_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map038
      ⟨8, by decide⟩ edgeCoordinates199_008
      (actual_maps_preserved ⟨38, by decide⟩) edge199_008_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map021
      ⟨9, by decide⟩ edgeCoordinates199_009
      (actual_maps_preserved ⟨21, by decide⟩) edge199_009_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map217
      ⟨10, by decide⟩ edgeCoordinates199_010
      (actual_maps_preserved ⟨217, by decide⟩) edge199_010_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map375
      ⟨11, by decide⟩ edgeCoordinates199_011
      (actual_maps_preserved ⟨375, by decide⟩) edge199_011_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map082
      ⟨12, by decide⟩ edgeCoordinates199_012
      (actual_maps_preserved ⟨82, by decide⟩) edge199_012_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map170
      ⟨13, by decide⟩ edgeCoordinates199_013
      (actual_maps_preserved ⟨170, by decide⟩) edge199_013_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node191) map003
      ⟨14, by decide⟩ edgeCoordinates199_014
      (actual_maps_preserved ⟨3, by decide⟩) edge199_014_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map000
      ⟨15, by decide⟩ edgeCoordinates199_015
      (actual_maps_preserved ⟨0, by decide⟩) edge199_015_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map039
      ⟨16, by decide⟩ edgeCoordinates199_016
      (actual_maps_preserved ⟨39, by decide⟩) edge199_016_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map038
      ⟨17, by decide⟩ edgeCoordinates199_017
      (actual_maps_preserved ⟨38, by decide⟩) edge199_017_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map082
      ⟨18, by decide⟩ edgeCoordinates199_018
      (actual_maps_preserved ⟨82, by decide⟩) edge199_018_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map130
      ⟨19, by decide⟩ edgeCoordinates199_019
      (actual_maps_preserved ⟨130, by decide⟩) edge199_019_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map021
      ⟨20, by decide⟩ edgeCoordinates199_020
      (actual_maps_preserved ⟨21, by decide⟩) edge199_020_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map178
      ⟨21, by decide⟩ edgeCoordinates199_021
      (actual_maps_preserved ⟨178, by decide⟩) edge199_021_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map217
      ⟨22, by decide⟩ edgeCoordinates199_022
      (actual_maps_preserved ⟨217, by decide⟩) edge199_022_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map072
      ⟨23, by decide⟩ edgeCoordinates199_023
      (actual_maps_preserved ⟨72, by decide⟩) edge199_023_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map375
      ⟨24, by decide⟩ edgeCoordinates199_024
      (actual_maps_preserved ⟨375, by decide⟩) edge199_024_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map207
      ⟨25, by decide⟩ edgeCoordinates199_025
      (actual_maps_preserved ⟨207, by decide⟩) edge199_025_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map432
      ⟨26, by decide⟩ edgeCoordinates199_026
      (actual_maps_preserved ⟨432, by decide⟩) edge199_026_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map170
      ⟨27, by decide⟩ edgeCoordinates199_027
      (actual_maps_preserved ⟨170, by decide⟩) edge199_027_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map047
      ⟨28, by decide⟩ edgeCoordinates199_028
      (actual_maps_preserved ⟨47, by decide⟩) edge199_028_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map002
      ⟨29, by decide⟩ edgeCoordinates199_029
      (actual_maps_preserved ⟨2, by decide⟩) edge199_029_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node182) map003
      ⟨30, by decide⟩ edgeCoordinates199_030
      (actual_maps_preserved ⟨3, by decide⟩) edge199_030_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map000
      ⟨31, by decide⟩ edgeCoordinates199_031
      (actual_maps_preserved ⟨0, by decide⟩) edge199_031_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map116
      ⟨32, by decide⟩ edgeCoordinates199_032
      (actual_maps_preserved ⟨116, by decide⟩) edge199_032_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map039
      ⟨33, by decide⟩ edgeCoordinates199_033
      (actual_maps_preserved ⟨39, by decide⟩) edge199_033_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map332
      ⟨34, by decide⟩ edgeCoordinates199_034
      (actual_maps_preserved ⟨332, by decide⟩) edge199_034_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map038
      ⟨35, by decide⟩ edgeCoordinates199_035
      (actual_maps_preserved ⟨38, by decide⟩) edge199_035_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map071
      ⟨36, by decide⟩ edgeCoordinates199_036
      (actual_maps_preserved ⟨71, by decide⟩) edge199_036_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map211
      ⟨37, by decide⟩ edgeCoordinates199_037
      (actual_maps_preserved ⟨211, by decide⟩) edge199_037_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map312
      ⟨38, by decide⟩ edgeCoordinates199_038
      (actual_maps_preserved ⟨312, by decide⟩) edge199_038_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map002
      ⟨39, by decide⟩ edgeCoordinates199_039
      (actual_maps_preserved ⟨2, by decide⟩) edge199_039_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map402
      ⟨40, by decide⟩ edgeCoordinates199_040
      (actual_maps_preserved ⟨402, by decide⟩) edge199_040_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map021
      ⟨41, by decide⟩ edgeCoordinates199_041
      (actual_maps_preserved ⟨21, by decide⟩) edge199_041_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map351
      ⟨42, by decide⟩ edgeCoordinates199_042
      (actual_maps_preserved ⟨351, by decide⟩) edge199_042_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map095
      ⟨43, by decide⟩ edgeCoordinates199_043
      (actual_maps_preserved ⟨95, by decide⟩) edge199_043_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map025
      ⟨44, by decide⟩ edgeCoordinates199_044
      (actual_maps_preserved ⟨25, by decide⟩) edge199_044_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map209
      ⟨45, by decide⟩ edgeCoordinates199_045
      (actual_maps_preserved ⟨209, by decide⟩) edge199_045_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map217
      ⟨46, by decide⟩ edgeCoordinates199_046
      (actual_maps_preserved ⟨217, by decide⟩) edge199_046_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map004
      ⟨47, by decide⟩ edgeCoordinates199_047
      (actual_maps_preserved ⟨4, by decide⟩) edge199_047_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map434
      ⟨48, by decide⟩ edgeCoordinates199_048
      (actual_maps_preserved ⟨434, by decide⟩) edge199_048_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map302
      ⟨49, by decide⟩ edgeCoordinates199_049
      (actual_maps_preserved ⟨302, by decide⟩) edge199_049_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map375
      ⟨50, by decide⟩ edgeCoordinates199_050
      (actual_maps_preserved ⟨375, by decide⟩) edge199_050_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map177
      ⟨51, by decide⟩ edgeCoordinates199_051
      (actual_maps_preserved ⟨177, by decide⟩) edge199_051_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map207
      ⟨52, by decide⟩ edgeCoordinates199_052
      (actual_maps_preserved ⟨207, by decide⟩) edge199_052_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map270
      ⟨53, by decide⟩ edgeCoordinates199_053
      (actual_maps_preserved ⟨270, by decide⟩) edge199_053_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map047
      ⟨54, by decide⟩ edgeCoordinates199_054
      (actual_maps_preserved ⟨47, by decide⟩) edge199_054_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map170
      ⟨55, by decide⟩ edgeCoordinates199_055
      (actual_maps_preserved ⟨170, by decide⟩) edge199_055_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map432
      ⟨56, by decide⟩ edgeCoordinates199_056
      (actual_maps_preserved ⟨432, by decide⟩) edge199_056_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map208
      ⟨57, by decide⟩ edgeCoordinates199_057
      (actual_maps_preserved ⟨208, by decide⟩) edge199_057_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map082
      ⟨58, by decide⟩ edgeCoordinates199_058
      (actual_maps_preserved ⟨82, by decide⟩) edge199_058_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map206
      ⟨59, by decide⟩ edgeCoordinates199_059
      (actual_maps_preserved ⟨206, by decide⟩) edge199_059_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map032
      ⟨60, by decide⟩ edgeCoordinates199_060
      (actual_maps_preserved ⟨32, by decide⟩) edge199_060_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map172
      ⟨61, by decide⟩ edgeCoordinates199_061
      (actual_maps_preserved ⟨172, by decide⟩) edge199_061_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node163) map003
      ⟨62, by decide⟩ edgeCoordinates199_062
      (actual_maps_preserved ⟨3, by decide⟩) edge199_062_valid⟩
theorem high_child_bound : ∀ m : Fin 56, 15 ≤ (actualNodes (highChild m)).bound := by decide
theorem root_forms : ∀ u : Vec, formCoordinates (actualNodes ⟨199, by decide⟩).basis u = u := by
  have hb : ∀ i j : Fin 7,
      Contraction.mask (#[1,2,4,8,16,32,64].getD i.val 0) j =
        (if j = i then (1 : F2) else 0) := by decide
  intro u
  change (fun i : Fin 7 => linearEval u (Contraction.mask (#[1,2,4,8,16,32,64].getD i.val 0))) = u
  funext i
  have hv : Contraction.mask (#[1,2,4,8,16,32,64].getD i.val 0) =
      (fun j : Fin 7 => if j = i then (1 : F2) else 0) := funext (hb i)
  change linearEval u (Contraction.mask (#[1,2,4,8,16,32,64].getD i.val 0)) = u i
  rw [hv]
  simp [linearEval, mul_ite]
theorem high_first_support {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (m : Fin 56) : 15 ≤ Fintype.card {s : Fin r // u s ≠ 0 ∧ u s ≠ queryVec m} := by
  have hs := (high_child_bound m).trans (child_lower (Classical.choice (high_root_cover m))
    (actual_support_bound (highChild m)) u v w he)
  have hx (s : Fin r) : KernelActive
      (formCoordinates (actualNodes ⟨199, by decide⟩).basis (u s)) (highCovector m).val ↔
      u s ≠ 0 ∧ u s ≠ queryVec m := by
    rw [root_forms]
    exact kernel_active_exact _ _ (highCovector m).property
  simpa only [hyperplaneSupport, hx] using hs

theorem high_second_support {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (m : Fin 56) : 15 ≤ Fintype.card {s : Fin r // v s ≠ 0 ∧ v s ≠ queryVec m} :=
  high_first_support v u w (Contraction.swap_inputs u v w he) m

theorem different_word_exact : ∀ (q : Fin 64) (word : Fin 128),
    1 ≤ word.val → word.val < 64 →
    (ResidualHyperplanes.differentLow word q = true ↔
      Masks.mask word ≠ 0 ∧ Masks.mask word ≠ Contraction.mask q.val) := by decide

theorem canonical_good : ∀ m : Fin 56,
    (Masks.mask 64 ≠ 0 ∧ Masks.mask 64 ≠ queryVec m) ∧
    (Masks.mask 1 ≠ 0 ∧ Masks.mask 1 ≠ queryVec m) := by decide

theorem card_seventeen_split (p : Fin 17 → Prop) [DecidablePred p] :
    Fintype.card {s : Fin 17 // p s} =
      (if p 0 then 1 else 0) + (if p 1 then 1 else 0) +
        Fintype.card {s : Fin 15 // p s.succ.succ} := by
  rw [card_as_sum, Fin.sum_univ_succ, Fin.sum_univ_succ, card_as_sum]
  change (if p 0 then 1 else 0) + ((if p 1 then 1 else 0) +
    ∑ s : Fin 15, if p s.succ.succ then 1 else 0) = _
  omega

theorem clauses_of_support (a : Fin 17 → Fin 128) (m : Fin 56)
    (h0 : Masks.mask (a 0) ≠ 0 ∧ Masks.mask (a 0) ≠ queryVec m)
    (h1 : Masks.mask (a 1) ≠ 0 ∧ Masks.mask (a 1) ≠ queryVec m)
    (hr : ∀ s : Fin 15, 1 ≤ (a s.succ.succ).val ∧ (a s.succ.succ).val < 64)
    (hs : 15 ≤ Fintype.card {s : Fin 17 // Masks.mask (a s) ≠ 0 ∧ Masks.mask (a s) ≠ queryVec m}) :
    SubsetCardinality.allSubsetClauses
      (fun s : Fin 15 => ResidualHyperplanes.differentLow (a s.succ.succ) (highQuery m)) 3 := by
  classical
  have hc := card_seventeen_split (fun s => Masks.mask (a s) ≠ 0 ∧ Masks.mask (a s) ≠ queryVec m)
  rw [if_pos h0, if_pos h1] at hc
  have ht : 13 ≤ Fintype.card {s : Fin 15 // Masks.mask (a s.succ.succ) ≠ 0 ∧
      Masks.mask (a s.succ.succ) ≠ queryVec m} := by omega
  have hx (s : Fin 15) : ResidualHyperplanes.differentLow (a s.succ.succ) (highQuery m) = true ↔
      Masks.mask (a s.succ.succ) ≠ 0 ∧ Masks.mask (a s.succ.succ) ≠ queryVec m :=
    different_word_exact (highQuery m) _ (hr s).1 (hr s).2
  have hb : 13 ≤ Fintype.card {s : Fin 15 //
      ResidualHyperplanes.differentLow (a s.succ.succ) (highQuery m) = true} := by
    simpa only [hx] using ht
  apply (SubsetCardinality.clauses_iff_true_card _ (show 13 ≤ 15 by decide)).mpr
  simpa only [SubsetCardinality.true_card_subtype] using hb

#print axioms high_root_cover
#print axioms high_first_support
#print axioms high_second_support
#print axioms different_word_exact
#print axioms clauses_of_support
end
end TanukiT72.ResidualTailCaps
