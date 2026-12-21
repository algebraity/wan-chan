import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.DomainBasics
namespace Sl3Rank.BinaryMinor.Rep27Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem actual_near_choices27 (C : CompletionAt 27) :
 ∃ m : Fin 64,∀ f : Fin 6,∀ t : Fin 13,
 incidenceFlags (nearInputs27 f).input (firstCodes 27 t)=true →
 ∀ z∈(nearInputs27 f).kernelInputs,
   (if choice27 m f then (L*ᵥ C.E.b t) ⬝ᵥ vec 8 z else (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z)=0 := by
 classical
 have hf (f : Fin 6) : ∃ b : Bool,∀ t : Fin 13,
     incidenceFlags (nearInputs27 f).input (firstCodes 27 t)=true →
     ∀ z∈(nearInputs27 f).kernelInputs,
       (if b then (L*ᵥ C.E.b t) ⬝ᵥ vec 8 z else (L*ᵥ C.E.c t) ⬝ᵥ vec 8 z)=0 := by
   have hg := near_geometry27 f
   have hw : codeWeight 27 (nearInputs27 f).input≤
       (tau.contract1 (vec 8 (physical (nearInputs27 f).input))).rank+1 := by
     rw [← hg.1,rank_contract1_vec,hg.2.2.1,hg.2.1]
   have hb := near_opposite_domains C.T C.actual C.E C.liveSet C.liveSet_eq C.terms
     C.originA C.originB C.originC C.annihilate 27 C.prescribed (nearInputs27 f).input hw
   have hmem (z : ℕ) (hz : z∈(nearInputs27 f).kernelInputs) :
       vec 8 z∈radical tau (vec 8 (physical (nearInputs27 f).input)) := by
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
 obtain ⟨m,hm⟩ := complete_choices27 ch
 refine ⟨m,?_⟩
 intro f t ht z hz
 rw [hm f]
 exact hch f t ht z hz

/-- Every full ordinary factor is retained in one of all64 near domains. -/
theorem actual_domains27 (C : CompletionAt 27) :
 ∃ m : Fin 64,(∀ t,C.E.b t∈spanL 7 (basisAt27 m true t)) ∧
   (∀ t,C.E.c t∈spanL 7 (basisAt27 m false t)) := by
 classical
 obtain ⟨m,hm⟩ := actual_near_choices27 C
 have hv (side : Bool) (t : Fin 13) (z : ℕ) (hz : z∈rawConstraints27 m side t) :
     (L*ᵥ (if side then C.E.b t else C.E.c t)) ⬝ᵥ vec 8 z=0 := by
   obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
   split_ifs at hz with ha
   · have hh := hm f t ha.2 z hz
     rw [ha.1] at hh
     cases side <;> exact hh
   · simp at hz
 exact ⟨m,(fun t => domain_member27 m true t (C.E.b t) (hv true t)),
   (fun t => domain_member27 m false t (C.E.c t) (hv false t))⟩
end Sl3Rank.BinaryMinor.Rep27Domains
#print axioms Sl3Rank.BinaryMinor.Rep27Domains.actual_domains27
