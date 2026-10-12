import P_6_2.compact_complete_prefix_conditional_output_support.Data
import P_6_2.complete_prefix_conditional_output_support.Scope

namespace TanukiP62.CompactPrefixConditional
open ThreeEvaluation OutputQuotientSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def label (r : RawScope) : Fin 255 := ⟨(r.coordinateWord-1)%255,Nat.mod_lt _ (by decide)⟩
def specified (r : RawScope) (a : Fin 3) : Bool := decide (bitNat r.prefixMask a.val=1)
def values (r : RawScope) : Fin 3 → F2 := AllPrefixConditionalOutput.prefixCoefficients r.prefixWord
def Matches (r : RawScope) (c : Fin 3 → F2) : Prop := ∀ a : Fin 3,specified r a=true → c a=values r a
instance (r : RawScope) (c : Fin 3 → F2) : Decidable (Matches r c) := by unfold Matches;infer_instance

def sourceIndex (r : RawScope) (t : Fin 8) : Fin 2040 :=
  ⟨(8*(r.coordinateWord-1)+t.val)%2040,Nat.mod_lt _ (by decide)⟩

def CoverValid (r : RawScope) : Prop := ∀ t : Fin 8,
  Matches r (AllPrefixConditionalOutput.prefixCoefficients t.val) →
    CompletePrefixConditional.label (sourceIndex r t)=label r ∧
    CompletePrefixConditional.coefficients (sourceIndex r t)=AllPrefixConditionalOutput.prefixCoefficients t.val ∧
    r.lower≤(CompletePrefixConditional.record (sourceIndex r t)).lower
instance (r : RawScope) : Decidable (CoverValid r) := by unfold CoverValid;infer_instance

def ScopeValid (r : RawScope) : Prop :=
  0<r.coordinateWord ∧ r.coordinateWord≤255 ∧ 2≤r.lower ∧ r.lower≤6 ∧
  0<r.prefixMask ∧ r.prefixMask≤7 ∧ r.prefixWord<8 ∧ r.prefixWord &&& r.prefixMask=r.prefixWord ∧
  0<r.compatibleWords.size ∧ r.compatibleWords.size≤4 ∧ r.minorIndices.size=r.compatibleWords.size ∧
  (∀ t : Fin 8,t.val ∈ r.compatibleWords.toList ↔ Matches r (AllPrefixConditionalOutput.prefixCoefficients t.val)) ∧
  (∀ j : Fin 4,j.val<r.compatibleWords.size → r.compatibleWords[j.val]!<8 ∧
    r.minorIndices[j.val]! =8*(r.coordinateWord-1)+r.compatibleWords[j.val]!)
instance (r : RawScope) : Decidable (ScopeValid r) := by unfold ScopeValid;infer_instance

def arity (r : RawScope) : Nat := (Finset.univ.filter fun a : Fin 3 => specified r a=true).card

theorem prefix_word_cover : ∀ c : Fin 3 → F2,∃ t : Fin 8,
    AllPrefixConditionalOutput.prefixCoefficients t.val=c := by
  decide +kernel

theorem conditional_tail_support (r : RawScope) (hc : CoverValid r)
    (u v : ThreeEvaluation.Rows) (w : Outputs) (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3,∀ s : Fin 16,evaluation a (w s)=if s=slot a then 1 else 0)
    (hmatch : Matches r (correction (label r) w)) :
    r.lower≤(activeTail (label r) w).card := by
  obtain ⟨t,ht⟩ := prefix_word_cover (correction (label r) w)
  have hm : Matches r (AllPrefixConditionalOutput.prefixCoefficients t.val) := ht.symm ▸ hmatch
  obtain ⟨hl,hv,hr⟩ := hc t hm
  have hf := CompletePrefixConditional.all_certificates (sourceIndex r t)
  have hh := CompletePrefixConditional.conditional_tail_support (sourceIndex r t) hf.1 hf.2.1 u v w he hs
    (by rw [hl,hv,ht])
  rw [hl] at hh
  exact hr.trans hh

#print axioms prefix_word_cover
#print axioms conditional_tail_support
end
end TanukiP62.CompactPrefixConditional
