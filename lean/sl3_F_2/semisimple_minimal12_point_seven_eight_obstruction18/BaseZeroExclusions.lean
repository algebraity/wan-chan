import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualBaseDomains
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.DomainLiveBounds

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

def baseZeroCode : Fin 276 → ℕ := ![13,16,4,4,16,16,4,1,12,12,10,10,12,12,10,8,12,12,10,10,12,12,10,8,3,3,3,3,3,3,0,0,3,3,3,3,3,3,0,0,12,12,10,10,24,24,10,8,12,12,10,10,24,24,10,8,3,3,0,0,3,3,0,0,1,1,0,0,1,1,0,0,24,24,24,24,24,24,24,24,24,24,24,24,19,9,19,9,19,9,24,7,19,9,21,7,21,7,7,7,15,15,15,24,8,8,8,8,15,15,15,24,8,8,8,8,20,20,20,24,8,3,3,3,20,20,20,24,3,3,3,3,12,13,12,24,13,13,14,24,12,14,12,24,14,8,8,8,13,13,20,24,13,0,24,0,24,24,24,24,24,0,8,0,12,20,12,24,24,24,24,24,12,24,1,1,24,8,1,1,20,2,2,2,24,0,2,0,24,2,1,1,24,0,1,0,13,13,10,10,22,22,1,1,12,15,12,24,24,0,24,0,12,24,12,24,24,0,3,0,12,15,12,24,24,0,24,0,12,24,12,24,3,0,3,0,12,0,12,0,12,0,12,0,12,17,16,17,12,24,8,8,12,4,24,4,12,4,5,4,16,17,16,0,16,24,8,0,20,4,24,0,5,4,5,0]

def baseChoiceZeroCode (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) : ℕ :=
  baseZeroCode ⟨(contextOffset i+ch.val)%276,by omega⟩

def zeroCodeSide (code : ℕ) : Bool := decide (code<12)
def zeroCodeSlot (code : ℕ) : Fin 12:=⟨code%12,Nat.mod_lt _ (by decide)⟩

theorem all_base_zero_codes_bounded : ∀ n,baseZeroCode n≤24 := by decide +kernel

theorem base_zero_basis_profile00 : ∀ (ch : Fin (2^(nearPoints14 0).length)),
    baseChoiceZeroCode 0 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 0 ch (zeroCodeSide (baseChoiceZeroCode 0 ch))
        (zeroCodeSlot (baseChoiceZeroCode 0 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile01 : ∀ (ch : Fin (2^(nearPoints14 1).length)),
    baseChoiceZeroCode 1 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 1 ch (zeroCodeSide (baseChoiceZeroCode 1 ch))
        (zeroCodeSlot (baseChoiceZeroCode 1 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile02 : ∀ (ch : Fin (2^(nearPoints14 2).length)),
    baseChoiceZeroCode 2 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 2 ch (zeroCodeSide (baseChoiceZeroCode 2 ch))
        (zeroCodeSlot (baseChoiceZeroCode 2 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile03 : ∀ (ch : Fin (2^(nearPoints14 3).length)),
    baseChoiceZeroCode 3 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 3 ch (zeroCodeSide (baseChoiceZeroCode 3 ch))
        (zeroCodeSlot (baseChoiceZeroCode 3 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile04 : ∀ (ch : Fin (2^(nearPoints14 4).length)),
    baseChoiceZeroCode 4 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 4 ch (zeroCodeSide (baseChoiceZeroCode 4 ch))
        (zeroCodeSlot (baseChoiceZeroCode 4 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile05 : ∀ (ch : Fin (2^(nearPoints14 5).length)),
    baseChoiceZeroCode 5 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 5 ch (zeroCodeSide (baseChoiceZeroCode 5 ch))
        (zeroCodeSlot (baseChoiceZeroCode 5 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile06 : ∀ (ch : Fin (2^(nearPoints14 6).length)),
    baseChoiceZeroCode 6 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 6 ch (zeroCodeSide (baseChoiceZeroCode 6 ch))
        (zeroCodeSlot (baseChoiceZeroCode 6 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile07 : ∀ (ch : Fin (2^(nearPoints14 7).length)),
    baseChoiceZeroCode 7 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 7 ch (zeroCodeSide (baseChoiceZeroCode 7 ch))
        (zeroCodeSlot (baseChoiceZeroCode 7 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile08 : ∀ (ch : Fin (2^(nearPoints14 8).length)),
    baseChoiceZeroCode 8 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 8 ch (zeroCodeSide (baseChoiceZeroCode 8 ch))
        (zeroCodeSlot (baseChoiceZeroCode 8 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile09 : ∀ (ch : Fin (2^(nearPoints14 9).length)),
    baseChoiceZeroCode 9 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 9 ch (zeroCodeSide (baseChoiceZeroCode 9 ch))
        (zeroCodeSlot (baseChoiceZeroCode 9 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile10 : ∀ (ch : Fin (2^(nearPoints14 10).length)),
    baseChoiceZeroCode 10 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 10 ch (zeroCodeSide (baseChoiceZeroCode 10 ch))
        (zeroCodeSlot (baseChoiceZeroCode 10 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile11 : ∀ (ch : Fin (2^(nearPoints14 11).length)),
    baseChoiceZeroCode 11 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 11 ch (zeroCodeSide (baseChoiceZeroCode 11 ch))
        (zeroCodeSlot (baseChoiceZeroCode 11 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile12 : ∀ (ch : Fin (2^(nearPoints14 12).length)),
    baseChoiceZeroCode 12 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 12 ch (zeroCodeSide (baseChoiceZeroCode 12 ch))
        (zeroCodeSlot (baseChoiceZeroCode 12 ch))) j=0 := by decide +kernel

theorem base_zero_basis_profile13 : ∀ (ch : Fin (2^(nearPoints14 13).length)),
    baseChoiceZeroCode 13 ch<24 → ∀ j : Fin 7,
      basisRows (contextId 13 ch (zeroCodeSide (baseChoiceZeroCode 13 ch))
        (zeroCodeSlot (baseChoiceZeroCode 13 ch))) j=0 := by decide +kernel

theorem base_zero_basis (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (h : baseChoiceZeroCode i ch<24) : ∀ j : Fin 7,
    basisRows (contextId i ch (zeroCodeSide (baseChoiceZeroCode i ch))
      (zeroCodeSlot (baseChoiceZeroCode i ch))) j=0 := by
  fin_cases i
  · exact base_zero_basis_profile00 ch h
  · exact base_zero_basis_profile01 ch h
  · exact base_zero_basis_profile02 ch h
  · exact base_zero_basis_profile03 ch h
  · exact base_zero_basis_profile04 ch h
  · exact base_zero_basis_profile05 ch h
  · exact base_zero_basis_profile06 ch h
  · exact base_zero_basis_profile07 ch h
  · exact base_zero_basis_profile08 ch h
  · exact base_zero_basis_profile09 ch h
  · exact base_zero_basis_profile10 ch h
  · exact base_zero_basis_profile11 ch h
  · exact base_zero_basis_profile12 ch h
  · exact base_zero_basis_profile13 ch h

theorem original_zero_base_choice_impossible (i : Fin 14)
    (ch : Fin (2^(nearPoints14 i).length))
    (af cf : Fin 12 → Fin 8 → F2)
    (hn : ∀ t,af t≠0 ∧ cf t≠0)
    (hm : ∀ t,af t∈fullBaseSpan i ch true t ∧ cf t∈fullBaseSpan i ch false t)
    (hz : baseChoiceZeroCode i ch<24) : False := by
  let k:=baseChoiceZeroCode i ch
  let t:=zeroCodeSlot k
  let side:=zeroCodeSide k
  let v:=if side then af t else cf t
  have hB : ∀ j : Fin 7,vec 8 (basisRows (contextId i ch side t) j)=0 := by
    intro j
    rw [base_zero_basis i ch hz j,vec_zero]
  have hv : v∈fullBaseSpan i ch side t := by
    cases hs : side
    · simpa only [v,hs,Bool.false_eq_true,ite_false] using (hm t).2
    · simpa only [v,hs,ite_true] using (hm t).1
  have hzero : v=0:=Sl3Rank.Sem12DomainLiveBounds.zero_of_mem_zero_full_span
    (fun j : Fin 7=>vec 8 (basisRows (contextId i ch side t) j)) hB v hv
  cases hs : side
  · exact (hn t).2 (by simpa only [v,hs,Bool.false_eq_true,ite_false] using hzero)
  · exact (hn t).1 (by simpa only [v,hs,ite_true] using hzero)

theorem actual_original_profile14_nonzero_base_domains {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 14)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 i t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0) :
    ∃ ch : Fin (2^(nearPoints14 i).length),
      (∀ t,D.a (e t)∈fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t) ∧
      baseChoiceZeroCode i ch=24 := by
  obtain ⟨ch,hm⟩:=actual_original_profile14_full_base_domains D hD e i hq hout
  have hn:=(original_selected_base_conditions D hD e (representativeProfiles14 i) hq hout).full_nonzero
  have hbound : baseChoiceZeroCode i ch≤24:=all_base_zero_codes_bounded _
  have he : baseChoiceZeroCode i ch=24 := by
    by_contra hne
    have hz : baseChoiceZeroCode i ch<24:=by omega
    exact original_zero_base_choice_impossible i ch _ _ hn hm hz
  exact ⟨ch,hm,he⟩

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all_base_zero_codes_bounded
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile00
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile01
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile02
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile03
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile04
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile05
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile06
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile07
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile08
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile09
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile10
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile11
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile12
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis_profile13
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_zero_basis
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.original_zero_base_choice_impossible
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_original_profile14_nonzero_base_domains
