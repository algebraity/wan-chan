import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionContext
import sl3_F_2.flag_near5_exclusion18.CachedDomainCapacities
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits BinaryMinor MinimalLive FlagSlack
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def activityInputs : Fin 3 → Fin 16 := ![2,3,5]
def activityRecords : Fin 3 → FlagRec :=
 ![⟨2,[1,2,8,192]⟩,⟨3,[1,2,72,168]⟩,⟨33,[1,32,80,130]⟩]
def activityProjection (f : Fin 3) : Matrix (Fin 4) (Fin 7) F2 := rows (activityRecords f)*L

theorem activity_geometry : ∀ f : Fin 3,(activityRecords f)∈flagRecords ∧
 (activityRecords f).x=physical (activityInputs f) ∧
 (activityRecords f).x∈([1,2,3,32,33] : List ℕ) := by decide +kernel

theorem activity_count_eq (j : Fin 64) (f : Fin 3) (g : Fin 13 → Fin 7 → F2) :
 activeMatrixLive g (activityProjection f)
   (fun t => incidenceFlags (activityInputs f) (firstCodes j t))=
 (univ.filter fun t : Fin 13 => vec 4 (firstCodes j t).val ⬝ᵥ vec 4 (activityInputs f).val=1 ∧
   rows (activityRecords f)*ᵥ(L*ᵥ g t)≠0).card := by
 unfold activeMatrixLive
 congr 1
 ext t
 simp only [mem_filter,mem_univ,true_and,activityProjection,← mulVec_mulVec]
 exact and_congr (incidenceFlags_checked _ _) Iff.rfl

/-- A selected actual FLAG-six slice has at least two nonzero active opposite
radical restrictions. No marker assignment or support count is assumed. -/
theorem CompletionAt.inside_active_live_ge_two {j : Fin 64} (C : CompletionAt j) (f : Fin 3)
 (hw : codeWeight j (activityInputs f)=6) :
 2≤activeMatrixLive C.E.b (activityProjection f)
     (fun t => incidenceFlags (activityInputs f) (firstCodes j t)) ∧
 2≤activeMatrixLive C.E.c (activityProjection f)
     (fun t => incidenceFlags (activityInputs f) (firstCodes j t)) := by
 obtain ⟨a,b,ha,hb,hac,hbc⟩ := six_opposite_seven_line_domains C.T C.actual C.E C.liveSet
   C.liveSet_eq C.terms C.originA C.originB C.originC C.annihilate j C.prescribed (activityInputs f)
   (activityRecords f) (activity_geometry f).1 (activity_geometry f).2.1 (activity_geometry f).2.2 hw
 rw [activity_count_eq,activity_count_eq]
 exact ⟨hac,hbc⟩
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.activity_count_eq
#print axioms Sl3Rank.Sl3.FlagTenCodes.CompletionAt.inside_active_live_ge_two
