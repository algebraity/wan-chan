import P_6_2.hankel_selected_column_coordinates.Field
import P_6_2.hankel_column_basis_selection.Packet
import Mathlib.Order.Fin.Basic

namespace TanukiP62.SelectedColumnCoordinates
open Binary ThreeEvaluation BooleanField HankelColumnBasis
noncomputable section
set_option maxHeartbeats 400000

def unitLiteral (j d : Fin 5) (z : Bool) : Bool := if decide (j=d) then z else !z

structure Packet (Z : HankelTail.CoordinateBits) (sel : Selectors) : Prop where
  first : ∀ s : Fin 13, ∀ j : Fin 5, Clause2 (!(sel 0 s)) (unitLiteral j 0 (Z j s))=true
  later : ∀ d : Fin 4, ∀ s : Fin 13, ∀ j : Fin 5,
    Clause3 (!(sel d.succ s)) (sel d.castSucc s) (unitLiteral j d.succ (Z j s))=true
  duplicate : ∀ d : Fin 4, ∀ s t : Fin 13,
    Clause3 (!(sel d.castSucc s)) (!(sel d.succ s)) (!(Z d.succ t))=true

def Conditions (indices : Indices) (Z : HankelTail.CoordinateBits) : Prop :=
  (∀ j : Fin 5, Z j (indices 0)=decide (j=0)) ∧
  (∀ d : Fin 4, indices d.castSucc≠indices d.succ → ∀ j : Fin 5,
    Z j (indices d.succ)=decide (j=d.succ)) ∧
  (∀ d : Fin 4, indices d.castSucc=indices d.succ → ∀ t : Fin 13, Z d.succ t=false)

theorem first_exact : ∀ a z target : Bool,
    Clause2 (!a) (if target then z else !z)=true ↔ (a=true → z=target) := by decide

theorem later_exact : ∀ a b z target : Bool,
    Clause3 (!a) b (if target then z else !z)=true ↔ (a=true → b=false → z=target) := by decide

theorem duplicate_exact : ∀ a b z : Bool,
    Clause3 (!a) (!b) (!z)=true ↔ (a=true → b=true → z=false) := by decide

/-- These exact signed clauses enforce units at first selections and zero
coordinate rows at adjacent repeated selections. -/
theorem packet_exact (indices : Indices) (Z : HankelTail.CoordinateBits) (sel : Selectors)
    (hi : ∀ d s, sel d s=true ↔ s=indices d) : Packet Z sel ↔ Conditions indices Z := by
  constructor
  · intro h
    refine ⟨?_,?_,?_⟩
    · intro j
      exact (first_exact _ _ _).mp (h.first (indices 0) j) ((hi 0 _).mpr rfl)
    · intro d hn j
      apply (later_exact _ _ _ _).mp (h.later d (indices d.succ) j) ((hi d.succ _).mpr rfl)
      cases hp : sel d.castSucc (indices d.succ) with
      | false => rfl
      | true => exact False.elim (hn ((hi d.castSucc _).mp hp).symm)
    · intro d he t
      exact (duplicate_exact _ _ _).mp (h.duplicate d (indices d.succ) t)
        ((hi d.castSucc _).mpr he.symm) ((hi d.succ _).mpr rfl)
  · rintro ⟨h0,ha,hz⟩
    refine ⟨?_,?_,?_⟩
    · intro s j
      apply (first_exact _ _ _).mpr
      intro hs
      rw [(hi 0 s).mp hs]
      exact h0 j
    · intro d s j
      apply (later_exact _ _ _ _).mpr
      intro hs hp
      have he := (hi d.succ s).mp hs
      have hn : indices d.castSucc≠indices d.succ := by
        intro h
        have ht := (hi d.castSucc s).mpr (he.trans h.symm)
        rw [hp] at ht
        contradiction
      rw [he]
      exact ha d hn j
    · intro d s t
      apply (duplicate_exact _ _ _).mpr
      intro hs ht
      have he := ((hi d.castSucc s).mp hs).symm.trans ((hi d.succ s).mp ht)
      exact hz d he t

theorem encode_unit (j d : Fin 5) :
    encode (if j=d then (1 : F2) else 0)=decide (j=d) := by
  by_cases h : j=d <;> simp [h,encode]

theorem refined_conditions (indices : Indices) (Z : Matrix (Fin 5) (Fin 13) F2)
    (ho : ∀ i j : Fin 5, i.val < j.val → indices i ≤ indices j) :
    Conditions indices (fun j s => encode (refined indices Z j s)) := by
  refine ⟨?_,?_,?_⟩
  · intro j
    exact (congrArg encode (refined_unit indices Z 0 (leader_zero indices) j)).trans (encode_unit j 0)
  · intro d hn j
    exact (congrArg encode (refined_unit indices Z d.succ ((leader_succ indices ho d).mpr hn) j)).trans (encode_unit j d.succ)
  · intro d he t
    have hn : leader indices d.succ≠d.succ := fun h => ((leader_succ indices ho d).mp h) he
    exact congrArg encode (refined_inactive indices Z d.succ hn t)

theorem fixed_factor_extension (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (hc : Circuit u v w p terms oldStates)
    (B : HankelTail.FactorBits) (Z : Matrix (Fin 5) (Fin 13) F2)
    (hfac : HankelTail.D (fun s i => value (u s i)) (fun s j => value (v s j))=HankelTail.fieldFactor B*Z) :
    ∃ products states, HankelTail.Packet p B (fun j s => encode (Z j s)) products states := by
  obtain ⟨products,states,h⟩ := HankelTail.packet_extension_from_factorization u v w p terms oldStates hc
    (HankelTail.fieldFactor B) Z hfac
  refine ⟨products,states,?_⟩
  simpa only [HankelTail.fieldFactor,encode_value] using h

/-- Retain the existing factor B and every selector, as well as every
pre-Hankel value and every first XOR state. Only Z and its dependent gates change. -/
theorem coordinate_reselection (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (hc : Circuit u v w p terms oldStates)
    (B : HankelTail.FactorBits) (oldZ : HankelTail.CoordinateBits)
    (oldProducts : HankelTail.ProductBits) (oldHankelStates : HankelTail.ChainStates) (sel : Selectors)
    (hh : HankelTail.Packet p B oldZ oldProducts oldHankelStates)
    (hsel : SelectorPacket B oldHankelStates sel) :
    ∃ Z products states, HankelTail.Packet p B Z products states ∧ SelectorPacket B states sel ∧
      Packet Z sel ∧ (∀ r s, quotientBit states r s=quotientBit oldHankelStates r s) := by
  obtain ⟨indices,hi,hb,hoadj⟩ := (selector_packet_exact B oldHankelStates sel).mp hsel
  have hmono : Monotone indices := Fin.monotone_iff_le_succ.mpr hoadj
  have ho : ∀ i j : Fin 5, i.val < j.val → indices i ≤ indices j := fun i j hij => hmono (le_of_lt hij)
  let M := HankelTail.D (fun s i => value (u s i)) (fun s j => value (v s j))
  have hmat : M=HankelTail.fieldFactor B*HankelTail.fieldCoordinates oldZ :=
    HankelTail.packet_sound u v w p terms oldStates hc B oldZ oldProducts oldHankelStates hh
  have hcols : ∀ r d, HankelTail.fieldFactor B r d=M r (indices d) := by
    intro r d
    change value (B r d)=M r (indices d)
    rw [hb,quotient_value u v w p terms oldStates hc B oldZ oldProducts oldHankelStates hh]
  let Zf := refined indices (HankelTail.fieldCoordinates oldZ)
  have hfac : M=HankelTail.fieldFactor B*Zf := refined_product indices M _ _ hmat hcols
  obtain ⟨products,states,hnew⟩ := fixed_factor_extension u v w p terms oldStates hc B Zf hfac
  have hq : ∀ r s, quotientBit states r s=quotientBit oldHankelStates r s :=
    quotient_preserved p B B oldZ _ oldProducts products oldHankelStates states hh hnew
  refine ⟨_,products,states,hnew,?_,?_,hq⟩
  · refine ⟨hsel.positive,hsel.pair_negative,?_,hsel.ordered⟩
    intro r d s
    rw [hq r s]
    exact hsel.guards r d s
  · apply (packet_exact indices _ sel hi).mpr
    exact refined_conditions indices _ ho

#print axioms packet_exact
#print axioms refined_conditions
#print axioms fixed_factor_extension
#print axioms coordinate_reselection
end
end TanukiP62.SelectedColumnCoordinates
