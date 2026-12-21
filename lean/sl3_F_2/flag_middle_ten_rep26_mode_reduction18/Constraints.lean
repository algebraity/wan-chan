import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Geometry
namespace Sl3Rank.BinaryMinor.Rep26
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
theorem actual_tight_constraints (C : CompletionAt 26) :
 ∀ p∈tightInputs,∀ t : Fin 13,incidenceFlags p.input (firstCodes 26 t)=true →
 ∀ z∈p.kernelInputs,(L*ᵥ C.E.b t) ⬝ᵥ vec 8 z=0 ∧ (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z=0 := by
 intro p hp t ht z hz
 have hg := tight_geometry p hp
 have hw : codeWeight 26 p.input≤(tau.contract1 (vec 8 (physical p.input))).rank := by
   rw [← hg.1,rank_contract1_vec,hg.2.2.1,hg.2.1]
 have hmem : vec 8 z∈radical tau (vec 8 (physical p.input)) := by
   rw [← hg.1]
   exact kernel8_sound _ z ((hg.2.2.2 z hz).2)
 exact tight_opposite_domains C.T C.actual C.E C.liveSet C.liveSet_eq C.terms C.originA C.originB
   C.originC C.annihilate 26 C.prescribed p.input hw t
   ((incidenceFlags_checked _ _).1 ht) _ hmem

theorem actual_raw_base (C : CompletionAt 26) : ∀ side : Bool,∀ t : Fin 13,
 ∀ z∈rawBase t,(L*ᵥ (if side then C.E.b t else C.E.c t)) ⬝ᵥ vec 8 z=0 := by
 intro side t z hz
 unfold rawBase at hz
 obtain ⟨p,hp,hz⟩ := List.mem_flatMap.1 hz
 split_ifs at hz with ha
 · have hh := actual_tight_constraints C p hp t ha z hz
   cases side
   · exact hh.2
   · exact hh.1
 · simp at hz
theorem actual_line_choices (C : CompletionAt 26) :
 ∃ a b : Fin 3 → Fin 7,∀ f : Fin 3,∀ side : Bool,∀ t : Fin 13,
 incidenceFlags (flagInputs f) (firstCodes 26 t)=true →
 rows (flags f)*ᵥ(L*ᵥ (if side then C.E.b t else C.E.c t))=0 ∨
 rows (flags f)*ᵥ(L*ᵥ (if side then C.E.b t else C.E.c t))=
   vec 4 (sevenLineMasks (if side then a f else b f)) := by
 classical
 have hf (f : Fin 3) : ∃ a b : Fin 7,∀ side : Bool,∀ t : Fin 13,
     incidenceFlags (flagInputs f) (firstCodes 26 t)=true →
     rows (flags f)*ᵥ(L*ᵥ (if side then C.E.b t else C.E.c t))=0 ∨
     rows (flags f)*ᵥ(L*ᵥ (if side then C.E.b t else C.E.c t))=
       vec 4 (sevenLineMasks (if side then a else b)) := by
   have hg := flag_geometry f
   obtain ⟨a,b,ha,hb,hac,hbc⟩ := six_opposite_seven_line_domains C.T C.actual C.E C.liveSet
     C.liveSet_eq C.terms C.originA C.originB C.originC C.annihilate 26 C.prescribed
     (flagInputs f) (flags f) hg.1 hg.2.1 hg.2.2.1 hg.2.2.2
   refine ⟨a,b,?_⟩
   intro side t ht
   have hact := (incidenceFlags_checked _ _).1 ht
   cases side
   · exact hb t hact
   · exact ha t hact
 choose a b h using hf
 exact ⟨a,b,h⟩
end Sl3Rank.BinaryMinor.Rep26
#print axioms Sl3Rank.BinaryMinor.Rep26.actual_raw_base
#print axioms Sl3Rank.BinaryMinor.Rep26.actual_line_choices
