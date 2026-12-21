import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualViableModes
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineViablePairCoverMain

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits PC MinimalLive Sem12ProfileCounts Sem12SevenEightProfiles
  Sem12SevenEightPointDomains Sem12SevenEightBaseDomains

/-- Actual original factors contradict one of the unchanged compiled ordinary
certificates; the universal positive-row consequence gate remains explicit. -/
theorem actual_original_remaining15_impossible_of_mode_row_consequences {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (k : Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 (remainingProfile k) t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0)
    (hm : ∀ t,D.a (e t)∈fullBaseSpan (remainingProfile k) (remainingNearChoice k) true t ∧
      D.c (e t)∈fullBaseSpan (remainingProfile k) (remainingNearChoice k) false t)
    (hcontrols : ∀ n,ModeRowConsequences n) : False := by
  obtain ⟨na,nc,hka,hkc,hsa,hsc,ha,hc,hpairs,hdomains⟩:=
    actual_original_remaining15_viable_line_modes hr D hD e k hq hout hm hcontrols
  obtain ⟨cert,hmatch⟩:=compatible_viable_pair_verified k na nc hka hkc hsa hsc ha hc hpairs
  exact original_matching_line_certificate_impossible cert k na nc hmatch D hD e hq hout
    (fun t=>(hdomains t).1) (fun t=>(hdomains t).2)

/-- No external count, profile, orientation, domain, capacity, line, support,
positivity or normalization premise remains; the one finite row gate is explicit. -/
theorem actual_all_SEM_point7_8_impossible_of_mode_row_consequences {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hw : 7≤D.wt2 (vec 8 x) ∧ D.wt2 (vec 8 x)≤8)
    (hcontrols : ∀ n,ModeRowConsequences n) : False := by
  obtain ⟨f,a,k,e,rho,_hf,hE,_hrho,hout,hq,hm⟩:=
    actual_all_SEM_point7_8_reaches_remaining15 hr D hD x hx hs hl hw
  exact actual_original_remaining15_impossible_of_mode_row_consequences hr
    ((stabilizerMap (semFrameMap D f) a).reindex rho) hE e k hq hout hm hcontrols

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.actual_original_remaining15_impossible_of_mode_row_consequences
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.actual_all_SEM_point7_8_impossible_of_mode_row_consequences
