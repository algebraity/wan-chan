import sl3_F_2.flag_middle_ten_final_mode_reduction18.Geometry
namespace Sl3Rank.BinaryMinor.FinalModes
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem actual_near_choices (c : Fin 2) (C : CompletionAt (caseIds c)) :
 ∃ m : Fin 64,∀ f : Fin 6,∀ t : Fin 13,
 incidenceFlags (nearInputs c f).input (firstCodes (caseIds c) t)=true →
 ∀ z∈(nearInputs c f).kernelInputs,
 (if choice m f then (L*ᵥ C.E.b t) ⬝ᵥ vec 8 z else (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z)=0 := by
 classical
 have hf (f : Fin 6) : ∃ b : Bool,∀ t : Fin 13,
     incidenceFlags (nearInputs c f).input (firstCodes (caseIds c) t)=true →
     ∀ z∈(nearInputs c f).kernelInputs,
     (if b then (L*ᵥ C.E.b t) ⬝ᵥ vec 8 z else (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z)=0 := by
   have hg := near_geometry c f
   have hw : codeWeight (caseIds c) (nearInputs c f).input≤
       (tau.contract1 (vec 8 (physical (nearInputs c f).input))).rank+1 := by
     rw [← hg.1,rank_contract1_vec,hg.2.2.1,hg.2.1]
   have hb := near_opposite_domains C.T C.actual C.E C.liveSet C.liveSet_eq C.terms
     C.originA C.originB C.originC C.annihilate (caseIds c) C.prescribed (nearInputs c f).input hw
   have hmem (z : ℕ) (hz : z∈(nearInputs c f).kernelInputs) :
       vec 8 z∈radical tau (vec 8 (physical (nearInputs c f).input)) := by
     rw [← hg.1]
     exact kernel8_sound _ z ((hg.2.2.2 z hz).2)
   rcases hb with hb | hc
   · refine ⟨true,?_⟩
     intro t ht z hz
     exact hb t ((incidenceFlags_checked _ _).1 ht) _ (hmem z hz)
   · refine ⟨false,?_⟩
     intro t ht z hz
     exact hc t ((incidenceFlags_checked _ _).1 ht) _ (hmem z hz)
 choose ch hch using hf
 obtain ⟨m,hm⟩ := complete_choices ch
 refine ⟨m,?_⟩
 intro f t ht z hz
 rw [hm f]
 exact hch f t ht z hz

theorem actual_tight_constraints (c : Fin 2) (C : CompletionAt (caseIds c)) :
 ∀ p∈tightInputs c,∀ t : Fin 13,incidenceFlags p.input (firstCodes (caseIds c) t)=true →
 ∀ z∈p.kernelInputs,(L*ᵥ C.E.b t) ⬝ᵥ vec 8 z=0 ∧ (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z=0 := by
 intro p hp t ht z hz
 have hg := tight_geometry c p hp
 have hw : codeWeight (caseIds c) p.input≤(tau.contract1 (vec 8 (physical p.input))).rank := by
   rw [← hg.1,rank_contract1_vec,hg.2.2.1,hg.2.1]
 have hmem : vec 8 z∈radical tau (vec 8 (physical p.input)) := by
   rw [← hg.1]
   exact kernel8_sound _ z ((hg.2.2.2 z hz).2)
 exact tight_opposite_domains C.T C.actual C.E C.liveSet C.liveSet_eq C.terms C.originA C.originB
   C.originC C.annihilate (caseIds c) C.prescribed p.input hw t
   ((incidenceFlags_checked _ _).1 ht) _ hmem

theorem actual_raw_base (c : Fin 2) (C : CompletionAt (caseIds c)) :
 ∃ m : Fin 64,∀ side : Bool,∀ t : Fin 13,∀ z∈rawBase c m side t,
 (L*ᵥ (if side then C.E.b t else C.E.c t)) ⬝ᵥ vec 8 z=0 := by
 obtain ⟨m,hm⟩ := actual_near_choices c C
 have ht := actual_tight_constraints c C
 refine ⟨m,?_⟩
 intro side t z hz
 unfold rawBase at hz
 rcases List.mem_append.1 hz with hz | hz
 · obtain ⟨p,hp,hz⟩ := List.mem_flatMap.1 hz
   split_ifs at hz with ha
   · have hh := ht p hp t ha z hz
     cases side
     · exact hh.2
     · exact hh.1
   · simp at hz
 · obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
   split_ifs at hz with ha
   · have hh := hm f t ha.2 z hz
     rw [ha.1] at hh
     cases side <;> exact hh
   · simp at hz

/-- The independent global line for each opposite family is retained at all
three active FLAG inputs, with every full Ann(x) lift still available. -/
theorem actual_line_choices (c : Fin 2) (C : CompletionAt (caseIds c)) :
 ∃ a b : Fin 3 → Fin 7,∀ f : Fin 3,∀ side : Bool,∀ t : Fin 13,
 incidenceFlags (flagInputs f) (firstCodes (caseIds c) t)=true →
 rows (flags f)*ᵥ(L*ᵥ (if side then C.E.b t else C.E.c t))=0 ∨
 rows (flags f)*ᵥ(L*ᵥ (if side then C.E.b t else C.E.c t))=
   vec 4 (sevenLineMasks (if side then a f else b f)) := by
 classical
 have hf (f : Fin 3) : ∃ a b : Fin 7,∀ side : Bool,∀ t : Fin 13,
     incidenceFlags (flagInputs f) (firstCodes (caseIds c) t)=true →
     rows (flags f)*ᵥ(L*ᵥ (if side then C.E.b t else C.E.c t))=0 ∨
     rows (flags f)*ᵥ(L*ᵥ (if side then C.E.b t else C.E.c t))=
       vec 4 (sevenLineMasks (if side then a else b)) := by
   have hg := flag_geometry c f
   obtain ⟨a,b,ha,hb,hac,hbc⟩ := six_opposite_seven_line_domains C.T C.actual C.E C.liveSet
     C.liveSet_eq C.terms C.originA C.originB C.originC C.annihilate (caseIds c) C.prescribed
     (flagInputs f) (flags f) hg.1 hg.2.1 hg.2.2.1 hg.2.2.2
   refine ⟨a,b,?_⟩
   intro side t ht
   have hact := (incidenceFlags_checked _ _).1 ht
   cases side
   · exact hb t hact
   · exact ha t hact
 choose a b h using hf
 exact ⟨a,b,h⟩
end Sl3Rank.BinaryMinor.FinalModes
#print axioms Sl3Rank.BinaryMinor.FinalModes.actual_raw_base
#print axioms Sl3Rank.BinaryMinor.FinalModes.actual_line_choices
