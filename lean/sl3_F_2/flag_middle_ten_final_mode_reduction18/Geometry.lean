import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainData
namespace Sl3Rank.BinaryMinor.FinalModes
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000

theorem tight_geometry : ∀ c : Fin 2,∀ p∈tightInputs c,
 p.physical=physical p.input ∧ codeWeight (caseIds c) p.input=p.rank ∧
 rankRows 8 (List.ofFn (contrRows p.physical))=p.rank ∧
 ∀ z∈p.kernelInputs,z<256 ∧ kernel8 p.physical z=true := by decide +kernel

theorem near_geometry : ∀ c : Fin 2,∀ f : Fin 6,
 (nearInputs c f).physical=physical (nearInputs c f).input ∧
 codeWeight (caseIds c) (nearInputs c f).input=(nearInputs c f).rank+1 ∧
 rankRows 8 (List.ofFn (contrRows (nearInputs c f).physical))=(nearInputs c f).rank ∧
 ∀ z∈(nearInputs c f).kernelInputs,z<256 ∧ kernel8 (nearInputs c f).physical z=true := by
 decide +kernel

theorem complete_choices : ∀ ch : Fin 6 → Bool,∃ m : Fin 64,∀ f,choice m f=ch f := by
 decide +kernel

theorem flag_geometry : ∀ c : Fin 2,∀ f : Fin 3,
 flags f∈flagRecords ∧ (flags f).x=physical (flagInputs f) ∧
 (flags f).x∈([1,2,3,32,33] : List ℕ) ∧ codeWeight (caseIds c) (flagInputs f)=6 := by
 decide +kernel

theorem line_geometry : ∀ f : Fin 3,∀ k : Fin 7,∀ z∈lineKernels f k,z<256 ∧
 ∃ q : Fin 16,vec 8 z=vec 4 q.val ᵥ* rows (flags f) ∧
 vec 4 (sevenLineMasks k) ⬝ᵥ vec 4 q.val=0 := by decide +kernel

theorem raw_base_bounded (c : Fin 2) (m : Fin 64) (side : Bool) (t : Fin 13)
 (z : ℕ) (hz : z∈rawBase c m side t) : z<256 := by
 unfold rawBase at hz
 rcases List.mem_append.1 hz with hz | hz
 · obtain ⟨p,hp,hz⟩ := List.mem_flatMap.1 hz
   split_ifs at hz with ha
   · exact ((tight_geometry c p hp).2.2.2 z hz).1
   · simp at hz
 · obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
   split_ifs at hz with ha
   · exact ((near_geometry c f).2.2.2 z hz).1
   · simp at hz

theorem raw_mode_bounded (i : Fin 28) (a b c : Fin 7) (t : Fin 13)
 (z : ℕ) (hz : z∈rawMode i a b c t) : z<256 := by
 unfold rawMode at hz
 rcases List.mem_append.1 hz with hz | hz
 · exact raw_base_bounded _ _ _ _ z hz
 · obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
   split_ifs at hz with ha
   · exact (line_geometry f (choiceVector a b c f) z hz).1
   · simp at hz
end Sl3Rank.BinaryMinor.FinalModes
#print axioms Sl3Rank.BinaryMinor.FinalModes.complete_choices
#print axioms Sl3Rank.BinaryMinor.FinalModes.line_geometry
#print axioms Sl3Rank.BinaryMinor.FinalModes.raw_mode_bounded
