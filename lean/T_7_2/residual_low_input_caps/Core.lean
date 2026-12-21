import T_7_2.residual_hyperplane_tail_caps.Core

namespace TanukiT72.ResidualLowInputCaps
open InternalRank16 InternalRank16Data
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def lowQuery (m : Fin 3) : Fin 64 := ⟨m.val + 1, by omega⟩
def queryVec (m : Fin 3) : Vec := Contraction.mask (m.val + 1)
def lowChild (m : Fin 3) : Fin 200 := actualChild node199 m.val
def lowCovector (m : Fin 3) : NonzeroCoordinates 7 := positiveCovector 7 ⟨m.val, by omega⟩
def fullBound : Fin 3 → Nat := ![13,14,14]
def prefixCount : Fin 3 → Nat := ![1,2,2]
def active (m : Fin 3) (word : Fin 128) : Prop :=
  Masks.mask word ≠ 0 ∧ Masks.mask word ≠ queryVec m
instance (m : Fin 3) (word : Fin 128) : Decidable (active m word) := by
  unfold active
  infer_instance

theorem low_root_cover (m : Fin 3) : Nonempty (ChildCover (actualNodes ⟨199, by decide⟩)
    (actualNodes (lowChild m)) (lowCovector m)) := by
  fin_cases m
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node198) map000
      ⟨0, by decide⟩ edgeCoordinates199_000
      (actual_maps_preserved ⟨0, by decide⟩) edge199_000_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node197) map000
      ⟨1, by decide⟩ edgeCoordinates199_001
      (actual_maps_preserved ⟨0, by decide⟩) edge199_001_valid⟩
  · exact ⟨coverOfEquations (decodedNode node199) (decodedNode node197) map003
      ⟨2, by decide⟩ edgeCoordinates199_002
      (actual_maps_preserved ⟨3, by decide⟩) edge199_002_valid⟩

theorem low_child_bound : ∀ m : Fin 3, fullBound m ≤ (actualNodes (lowChild m)).bound := by decide

theorem low_first_support {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (m : Fin 3) : fullBound m ≤ Fintype.card {s : Fin r // u s ≠ 0 ∧ u s ≠ queryVec m} := by
  have hs := (low_child_bound m).trans (child_lower (Classical.choice (low_root_cover m))
    (actual_support_bound (lowChild m)) u v w he)
  have hx (s : Fin r) : KernelActive
      (formCoordinates (actualNodes ⟨199, by decide⟩).basis (u s)) (lowCovector m).val ↔
      u s ≠ 0 ∧ u s ≠ queryVec m := by
    rw [ResidualTailCaps.root_forms]
    exact kernel_active_exact _ _ (lowCovector m).property
  simpa only [hyperplaneSupport, hx] using hs

theorem low_second_support {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (m : Fin 3) : fullBound m ≤ Fintype.card {s : Fin r // v s ≠ 0 ∧ v s ≠ queryVec m} :=
  low_first_support v u w (Contraction.swap_inputs u v w he) m

theorem first_prefix_count : ∀ m : Fin 3,
    (if active m 64 then 1 else 0) + (if active m 1 then 1 else 0) = prefixCount m := by decide

theorem second_prefix_count : ∀ m : Fin 3,
    (if active m 1 then 1 else 0) + (if active m 64 then 1 else 0) = prefixCount m := by decide

theorem full_bound_split : ∀ m : Fin 3, fullBound m = prefixCount m + 12 := by decide

theorem clauses_of_support (a : Fin 17 → Fin 128) (m : Fin 3)
    (hp : (if active m (a 0) then 1 else 0) + (if active m (a 1) then 1 else 0) = prefixCount m)
    (hr : ∀ s : Fin 15, 1 ≤ (a s.succ.succ).val ∧ (a s.succ.succ).val < 64)
    (hs : fullBound m ≤ Fintype.card {s : Fin 17 // active m (a s)}) :
    SubsetCardinality.allSubsetClauses
      (fun s : Fin 15 => ResidualHyperplanes.differentLow (a s.succ.succ) (lowQuery m)) 4 := by
  have hc := ResidualTailCaps.card_seventeen_split (fun s => active m (a s))
  rw [hp] at hc
  have hm := full_bound_split m
  have ht : 12 ≤ Fintype.card {s : Fin 15 // active m (a s.succ.succ)} := by omega
  have hx (s : Fin 15) : ResidualHyperplanes.differentLow (a s.succ.succ) (lowQuery m) = true ↔
      active m (a s.succ.succ) :=
    ResidualTailCaps.different_word_exact (lowQuery m) _ (hr s).1 (hr s).2
  have hb : 12 ≤ Fintype.card {s : Fin 15 //
      ResidualHyperplanes.differentLow (a s.succ.succ) (lowQuery m) = true} := by
    simpa only [hx] using ht
  apply (SubsetCardinality.clauses_iff_true_card _ (show 12 ≤ 15 by decide)).mpr
  simpa only [SubsetCardinality.true_card_subtype] using hb

#print axioms low_root_cover
#print axioms low_first_support
#print axioms low_second_support
#print axioms first_prefix_count
#print axioms second_prefix_count
#print axioms full_bound_split
#print axioms clauses_of_support
end
end TanukiT72.ResidualLowInputCaps
