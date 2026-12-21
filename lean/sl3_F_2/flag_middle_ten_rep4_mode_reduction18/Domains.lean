import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.DomainBasics
namespace Sl3Rank.BinaryMinor.Rep4Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem actual_near_choices4 (C : CompletionAt 4) :
 ∃ m : Fin 64,∀ f : Fin 6,∀ t : Fin 13,
 incidenceFlags (nearInputs4 f).input (firstCodes 4 t)=true →
 ∀ z∈(nearInputs4 f).kernelInputs,
   (if choice4 m f then (L*ᵥ C.E.b t) ⬝ᵥ vec 8 z else (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z)=0 := by
 classical
 have hf (f : Fin 6) : ∃ b : Bool,∀ t : Fin 13,
     incidenceFlags (nearInputs4 f).input (firstCodes 4 t)=true →
     ∀ z∈(nearInputs4 f).kernelInputs,
       (if b then (L*ᵥ C.E.b t) ⬝ᵥ vec 8 z else (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z)=0 := by
   have hg := near_geometry4 f
   have hw : codeWeight 4 (nearInputs4 f).input≤
       (tau.contract1 (vec 8 (physical (nearInputs4 f).input))).rank+1 := by
     rw [← hg.1,rank_contract1_vec,hg.2.2.1,hg.2.1]
   have hb := near_opposite_domains C.T C.actual C.E C.liveSet C.liveSet_eq C.terms
     C.originA C.originB C.originC C.annihilate 4 C.prescribed (nearInputs4 f).input hw
   have hmem (z : ℕ) (hz : z∈(nearInputs4 f).kernelInputs) :
       vec 8 z∈radical tau (vec 8 (physical (nearInputs4 f).input)) := by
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
 obtain ⟨m,hm⟩ := complete_choices4 ch
 refine ⟨m,?_⟩
 intro f t ht z hz
 rw [hm f]
 exact hch f t ht z hz


theorem actual_tight_constraints4 (C : CompletionAt 4) :
 ∀ p∈tightInputs4,∀ t : Fin 13,incidenceFlags p.input (firstCodes 4 t)=true →
 ∀ z∈p.kernelInputs,(L*ᵥ C.E.b t) ⬝ᵥ vec 8 z=0 ∧ (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z=0 := by
 intro p hp t ht z hz
 have hg := tight_geometry4 p hp
 have hw : codeWeight 4 p.input≤(tau.contract1 (vec 8 (physical p.input))).rank := by
   rw [← hg.1,rank_contract1_vec,hg.2.2.1,hg.2.1]
 have hmem : vec 8 z∈radical tau (vec 8 (physical p.input)) := by
   rw [← hg.1]
   exact kernel8_sound _ z ((hg.2.2.2 z hz).2)
 exact tight_opposite_domains C.T C.actual C.E C.liveSet C.liveSet_eq C.terms C.originA C.originB
   C.originC C.annihilate 4 C.prescribed p.input hw t
   ((incidenceFlags_checked _ _).1 ht) _ hmem

theorem actual_raw_base4 (C : CompletionAt 4) :
 ∃ m : Fin 64,∀ side : Bool,∀ t : Fin 13,∀ z∈rawBase4 m side t,
 (L*ᵥ (if side then C.E.b t else C.E.c t)) ⬝ᵥ vec 8 z=0 := by
 obtain ⟨m,hm⟩ := actual_near_choices4 C
 have ht := actual_tight_constraints4 C
 refine ⟨m,?_⟩
 intro side t z hz
 unfold rawBase4 at hz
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

/-- Each actual line choice remains a full preimage on every selected slot. -/
theorem actual_line_choices4 (C : CompletionAt 4) :
 ∃ a b : Fin 7,∀ side : Bool,∀ t : Fin 13,
 incidenceFlags flagInput4 (firstCodes 4 t)=true →
 rows flagRecord4*ᵥ(L*ᵥ (if side then C.E.b t else C.E.c t))=0 ∨
 rows flagRecord4*ᵥ(L*ᵥ (if side then C.E.b t else C.E.c t))=
   vec 4 (sevenLineMasks (if side then a else b)) := by
 obtain ⟨a,b,ha,hb,hac,hbc⟩ := six_opposite_seven_line_domains C.T C.actual C.E C.liveSet
   C.liveSet_eq C.terms C.originA C.originB C.originC C.annihilate 4 C.prescribed flagInput4
   flagRecord4 flag_geometry4.1 flag_geometry4.2.1 flag_geometry4.2.2.1 flag_geometry4.2.2.2
 refine ⟨a,b,?_⟩
 intro side t ht
 have hact := (incidenceFlags_checked _ _).1 ht
 cases side
 · exact hb t hact
 · exact ha t hact

/-- All base and refined domains follow on the same actual ordinary factors. -/
theorem actual_domain_memberships4 (C : CompletionAt 4) :
 ∃ m : Fin 64,∃ a b : Fin 7,
 (∀ t,C.E.b t∈spanL 7 (baseBasis4 m true t)) ∧
 (∀ t,C.E.c t∈spanL 7 (baseBasis4 m false t)) ∧
 (∀ i : Fin 6,retained4 i=m →
   (∀ t,C.E.b t∈spanL 7 (lineBasis4 i true a t)) ∧
   (∀ t,C.E.c t∈spanL 7 (lineBasis4 i false b t))) := by
 obtain ⟨m,hm⟩ := actual_raw_base4 C
 obtain ⟨a,b,hl⟩ := actual_line_choices4 C
 refine ⟨m,a,b,(fun t => base_member4 m true t _ (hm true t)),
   (fun t => base_member4 m false t _ (hm false t)),?_⟩
 intro i hi
 have hv (side : Bool) (t : Fin 13) (z : ℕ)
     (hz : z∈rawLine4 i side (if side then a else b) t) :
     (L*ᵥ (if side then C.E.b t else C.E.c t)) ⬝ᵥ vec 8 z=0 := by
   unfold rawLine4 at hz
   rcases List.mem_append.1 hz with hz | hz
   · rw [hi] at hz
     exact hm side t z hz
   · by_cases hact : incidenceFlags flagInput4 (firstCodes 4 t)=true
     · rw [if_pos hact] at hz
       obtain ⟨hlt,q,heq,hzero⟩ := line_geometry4 (if side then a else b) z hz
       rw [heq]
       exact common_line_kernel_vanish (rows flagRecord4) _
         (vec 4 (sevenLineMasks (if side then a else b))) (vec 4 q.val) hzero (hl side t hact)
     · simp only [if_neg hact,List.not_mem_nil] at hz
 exact ⟨fun t => line_member4 i true a t _ (hv true t),
   fun t => line_member4 i false b t _ (hv false t)⟩
end Sl3Rank.BinaryMinor.Rep4Domains
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.actual_raw_base4
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.actual_domain_memberships4
