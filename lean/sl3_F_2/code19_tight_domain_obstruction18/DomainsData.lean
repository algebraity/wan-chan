import sl3_F_2.code19_tight_domain_obstruction18.Data
import Sl3Rank.Finite

namespace Sl3Rank.CodeTightDomains.Code19
open Bits Matrix Finset
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def q (t : Fin 18) : Fin 8 → F2 := vec 8 (columns.getD t 0)
def v (t : Fin 18) : Fin 8 → F2 := vec 8 (domainSeconds.getD t 0)
def p : Fin 8 → F2 := vec 8 parity

def domainCheck (t : Fin 18) : Prop := ∀ u : Fin 256,
  (∀ y∈lowInputs,q t ⬝ᵥ vec 8 y=1 → vec 8 u ⬝ᵥ vec 8 y=0) →
  vec 8 u=0 ∨ vec 8 u=p ∨ vec 8 u=v t ∨ vec 8 u=p+v t

theorem domain_checked_00 : domainCheck 0 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_01 : domainCheck 1 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_02 : domainCheck 2 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_03 : domainCheck 3 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_04 : domainCheck 4 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_05 : domainCheck 5 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_06 : domainCheck 6 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_07 : domainCheck 7 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_08 : domainCheck 8 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_09 : domainCheck 9 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_10 : domainCheck 10 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_11 : domainCheck 11 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_12 : domainCheck 12 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_13 : domainCheck 13 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_14 : domainCheck 14 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_15 : domainCheck 15 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_16 : domainCheck 16 := by
  unfold domainCheck
  decide +kernel
theorem domain_checked_17 : domainCheck 17 := by
  unfold domainCheck
  decide +kernel

theorem domain_checked (t : Fin 18) : domainCheck t := by
  fin_cases t
  · exact domain_checked_00
  · exact domain_checked_01
  · exact domain_checked_02
  · exact domain_checked_03
  · exact domain_checked_04
  · exact domain_checked_05
  · exact domain_checked_06
  · exact domain_checked_07
  · exact domain_checked_08
  · exact domain_checked_09
  · exact domain_checked_10
  · exact domain_checked_11
  · exact domain_checked_12
  · exact domain_checked_13
  · exact domain_checked_14
  · exact domain_checked_15
  · exact domain_checked_16
  · exact domain_checked_17

theorem low_weights_checked : ∀ y∈lowInputs,
    (univ.filter fun t : Fin 18 => q t ⬝ᵥ vec 8 y=1).card=6 := by decide +kernel

theorem active_witness_checked : ∀ t : Fin 18,
    ∃ y∈lowInputs,q t ⬝ᵥ vec 8 y=1 := by decide +kernel

theorem domain_forms_distinct : ∀ t : Fin 18,
    p≠0 ∧ v t≠0 ∧ p≠v t := by decide +kernel

end Sl3Rank.CodeTightDomains.Code19
#print axioms Sl3Rank.CodeTightDomains.Code19.domain_checked
