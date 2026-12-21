import sl3_F_2.code19_tight_domain_obstruction18.Relations
import Sl3Rank.Finite

namespace Sl3Rank.CodeTightDomains.Code20
open Bits Matrix Finset
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def columns : List ℕ := [39,83,121,159,235,1,110,182,218,2,28,4,8,16,224,32,64,128]

def lowInputs : List ℕ := [1,3,4,6,24,26,29,44,50,72,84,96,98,128,130,168,180,206,208,225]

def kernelRows : List ℕ := [1,2,4,24,40,72,128]

def domains : List (List ℕ) := [[0,120,138,242],[0,120,134,254],[0,12,20,24,96,108,116,120,160,172,180,184,192,204,212,216],[0,50,74,120],[0,62,70,120],[0,12,20,24,96,108,116,120,160,172,180,184,192,204,212,216],[0,120,187,195],[0,27,99,120],[0,15,119,120],[0,120,175,215],[0,120,177,201],[0,120,169,209],[0,120,165,221],[0,120,189,197],[0,53,77,120],[0,120,141,245],[0,120,149,237],[0,45,85,120]]

def parity : ℕ := 120
def q (t : Fin 18) : Fin 8 → F2 := vec 8 (columns.getD t 0)
def p : Fin 8 → F2 := vec 8 parity

def domainCheck (t : Fin 18) : Prop := ∀ u : Fin 256,
  (∀ y∈lowInputs,q t ⬝ᵥ vec 8 y=1 → vec 8 u ⬝ᵥ vec 8 y=0) →
  ∃ d∈domains.getD t [],vec 8 u=vec 8 d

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

end Sl3Rank.CodeTightDomains.Code20
#print axioms Sl3Rank.CodeTightDomains.Code20.domain_checked
