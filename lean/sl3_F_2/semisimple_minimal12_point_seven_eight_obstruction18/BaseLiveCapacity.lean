import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseZeroExclusions
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualCapacityFloors

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains Sem12SevenEightCapacityFloors
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

def baseLiveCode : Fin 276 → ℕ := ![11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,4,4,11,11,11,11,11,11,4,4,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,5,11,11,11,11,11,11,5,11,11,11,11,11,11,11,11,11,11,6,11,11,11,11,11,11,11,11,11,11,11,11,0,11,11,11,11,11,11,11,0,11,11,11,11,11,11,11,0,11,11,11,11,11,11,11,0,11,11,11,11,11,11,11,3,11,11,11,3,11,11,11,3,11,11,11,11,11,11,11,3,11,11,11,11,3,11,11,3,9,11,11,11,11,11,11,3,3,11,11,3,11,11,11,11,10,11,11,11,11,11,11,11,7,11,11,11,8,11,11,11,1,11,11,11,11,11,11,11,11,11,11,11,11,11,11,3,2,11,11,11,11,11,11,3,2,11,11,11,11,11,11,2,3,11,11,11,11,11,11,2,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11]

def baseLiveSide : Fin 276 → Bool := ![false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,false,false,false,false,false,false,true,true,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,true,false,false,false,true,false,false,false,true,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,true,true,false,false,false,false,false,false,true,false,false,false,true,false,false,false,false,true,false,false,false,false,false,false,false,true,false,false,false,true,false,false,false,true,false,false,false,false,false,false,false,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]

def baseDeadMask : Fin 276 → ℕ := ![0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4063,4063,0,0,0,0,0,0,4063,4063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3868,0,0,0,0,0,0,3868,0,0,0,0,0,0,0,0,0,0,707,0,0,0,0,0,0,0,0,0,0,0,0,4079,0,0,0,0,0,0,0,4079,0,0,0,0,0,0,0,4079,0,0,0,0,0,0,0,4079,0,0,0,0,0,0,0,2015,0,0,0,2015,0,0,0,2015,0,0,0,0,0,0,0,2015,0,0,0,0,2015,0,0,2015,2869,0,0,0,0,0,0,2015,2015,0,0,2015,0,0,0,0,3374,0,0,0,0,0,0,0,3373,0,0,0,2870,0,0,0,3903,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2015,4063,0,0,0,0,0,0,2015,4063,0,0,0,0,0,0,4063,2015,0,0,0,0,0,0,4063,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]

def baseLiveAddress (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) : Fin 276 :=
  ⟨(contextOffset i+ch.val)%276,by omega⟩

def baseLiveCut (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) : Fin 11 :=
  ⟨baseLiveCode (baseLiveAddress i ch)%11,Nat.mod_lt _ (by decide)⟩

def baseDeadSlots (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) : Finset (Fin 12) :=
  univ.filter fun t=>bitF (baseDeadMask (baseLiveAddress i ch)) t.val=1

abbrev BaseLiveChecks (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) : Prop :=
  baseLiveCode (baseLiveAddress i ch)<11 →
    18<capacityLower (baseLiveCut i ch)+(baseDeadSlots i ch).card ∧
    ∀ t∈baseDeadSlots i ch,∀ j : Fin 7,∀ w∈capacityRows (baseLiveCut i ch),
      vec 8 (basisRows (contextId i ch (baseLiveSide (baseLiveAddress i ch)) t) j) ⬝ᵥvec 8 w=0

theorem base_live_checks_profile00 :
    ∀ ch : Fin (2^(nearPoints14 0).length),BaseLiveChecks 0 ch := by
  decide +kernel

theorem base_live_checks_profile01 :
    ∀ ch : Fin (2^(nearPoints14 1).length),BaseLiveChecks 1 ch := by
  decide +kernel

theorem base_live_checks_profile02 :
    ∀ ch : Fin (2^(nearPoints14 2).length),BaseLiveChecks 2 ch := by
  decide +kernel

theorem base_live_checks_profile03 :
    ∀ ch : Fin (2^(nearPoints14 3).length),BaseLiveChecks 3 ch := by
  decide +kernel

theorem base_live_checks_profile04 :
    ∀ ch : Fin (2^(nearPoints14 4).length),BaseLiveChecks 4 ch := by
  decide +kernel

theorem base_live_checks_profile05 :
    ∀ ch : Fin (2^(nearPoints14 5).length),BaseLiveChecks 5 ch := by
  decide +kernel

theorem base_live_checks_profile06 :
    ∀ ch : Fin (2^(nearPoints14 6).length),BaseLiveChecks 6 ch := by
  decide +kernel

theorem base_live_checks_profile07 :
    ∀ ch : Fin (2^(nearPoints14 7).length),BaseLiveChecks 7 ch := by
  decide +kernel

theorem base_live_checks_profile08 :
    ∀ ch : Fin (2^(nearPoints14 8).length),BaseLiveChecks 8 ch := by
  decide +kernel

theorem base_live_checks_profile09 :
    ∀ ch : Fin (2^(nearPoints14 9).length),BaseLiveChecks 9 ch := by
  decide +kernel

theorem base_live_checks_profile10 :
    ∀ ch : Fin (2^(nearPoints14 10).length),BaseLiveChecks 10 ch := by
  decide +kernel

theorem base_live_checks_profile11 :
    ∀ ch : Fin (2^(nearPoints14 11).length),BaseLiveChecks 11 ch := by
  decide +kernel

theorem base_live_checks_profile12 :
    ∀ ch : Fin (2^(nearPoints14 12).length),BaseLiveChecks 12 ch := by
  decide +kernel

theorem base_live_checks_profile13 :
    ∀ ch : Fin (2^(nearPoints14 13).length),BaseLiveChecks 13 ch := by
  decide +kernel

theorem all_base_live_codes_bounded : ∀ n,baseLiveCode n≤11 := by decide +kernel

theorem all_base_live_checks (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) :
    BaseLiveChecks i ch := by
  fin_cases i
  · exact base_live_checks_profile00 ch
  · exact base_live_checks_profile01 ch
  · exact base_live_checks_profile02 ch
  · exact base_live_checks_profile03 ch
  · exact base_live_checks_profile04 ch
  · exact base_live_checks_profile05 ch
  · exact base_live_checks_profile06 ch
  · exact base_live_checks_profile07 ch
  · exact base_live_checks_profile08 ch
  · exact base_live_checks_profile09 ch
  · exact base_live_checks_profile10 ch
  · exact base_live_checks_profile11 ch
  · exact base_live_checks_profile12 ch
  · exact base_live_checks_profile13 ch

/-- Each cut acts on unchanged full original factors and the entire original
live count. No outside factor is discarded or assumed nonzero. -/
theorem actual_original_base_live_choice_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12)
    (e : Fin 12 ↪ Fin r) (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (hm : ∀ t,D.a (e t)∈fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t)
    (hc : baseLiveCode (baseLiveAddress i ch)<11) : False := by
  let side:=baseLiveSide (baseLiveAddress i ch)
  let f:=if side then D.a else D.c
  let Z:=baseDeadSlots i ch
  let W:=capacitySpace (baseLiveCut i ch)
  have hcheck:=all_base_live_checks i ch hc
  have hZ : ∀ t∈Z,∀ w∈W,f (e t) ⬝ᵥ w=0 := by
    intro t ht w hw
    have hv : f (e t)∈fullBaseSpan i ch side t := by
      cases hs : side
      · simpa only [f,hs,Bool.false_eq_true,ite_false] using (hm t).2
      · simpa only [f,hs,ite_true] using (hm t).1
    have hB : ∀ j : Fin 7,
        vec 8 (basisRows (contextId i ch side t) j) ⬝ᵥ w=0 := by
      intro j
      exact (MinimalLive.vanish_spanL_iff _ _).2 (hcheck.2 t ht j) w hw
    apply Sl3Rank.Sem12DomainLiveBounds.pairing_zero_of_mem_full_span
      (fun j : Fin 7=>vec 8 (basisRows (contextId i ch side t) j)) w (f (e t)) hB hv
  have hlo : capacityLower (baseLiveCut i ch)≤subspaceLive f W := by
    have hh:=all11_capacity_cut_outer_lives hr D hD hl (baseLiveCut i ch)
    cases hs : side
    · simpa only [f,hs,Bool.false_eq_true,ite_false] using hh.2
    · simpa only [f,hs,ite_true] using hh.1
  have hroom : r<capacityLower (baseLiveCut i ch)+Z.card := by
    change r<capacityLower (baseLiveCut i ch)+(baseDeadSlots i ch).card
    omega
  exact Sl3Rank.Sem12DomainLiveBounds.impossible_of_many_dead_selected f e Z W hZ hlo hroom

/-- All220 zero choices and32 additional live-capacity choices are excluded
using the same actual original embedding, full factors and global near choice. -/
theorem actual_original_profile14_base_capacity_survivor {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 14)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 i t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0) :
    ∃ ch : Fin (2^(nearPoints14 i).length),
      (∀ t,D.a (e t)∈fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t) ∧
      baseChoiceZeroCode i ch=24 ∧ baseLiveCode (baseLiveAddress i ch)=11 := by
  obtain ⟨ch,hm,hz⟩:=actual_original_profile14_nonzero_base_domains D hD e i hq hout
  have hl:=Sem12ProfileCounts.canonical_profiles_live12 D e (representativeProfiles14 i) hq hout
  have hb:=all_base_live_codes_bounded (baseLiveAddress i ch)
  have he : baseLiveCode (baseLiveAddress i ch)=11 := by
    by_contra hn
    exact actual_original_base_live_choice_impossible hr D hD hl e i ch hm (by omega)
  exact ⟨ch,hm,hz,he⟩

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all_base_live_codes_bounded
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile00
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile01
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile02
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile03
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile04
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile05
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile06
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile07
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile08
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile09
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile10
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile11
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile12
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_live_checks_profile13
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all_base_live_checks
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_original_base_live_choice_impossible
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_original_profile14_base_capacity_survivor
