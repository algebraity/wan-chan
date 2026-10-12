import P_6_2.hankel_output_parity_check_factorization.Packet

namespace TanukiP62.HankelOutputParity
open Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

/-- Retain the actual formula and every pre-Hankel state. Reselect all
factor-dependent states jointly, retaining each old first quotient XOR bit. -/
theorem factor_reselection (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : ThreeEvaluation.MiddleStates)
    (hc : Circuit u v w p terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (oldB : HankelTail.FactorBits) (oldZ : HankelTail.CoordinateBits)
    (oldProducts : HankelTail.ProductBits) (oldHankelStates : HankelTail.ChainStates)
    (hh : HankelTail.Packet p oldB oldZ oldProducts oldHankelStates)
    (hd : TailPrefixAvoidance.DirectPacket u v) :
    ∃ B Z products states selectors kernelProducts kernelStates,
      HankelTail.Packet p B Z products states ∧ HankelColumnBasis.SelectorPacket B states selectors ∧
      SelectedColumnCoordinates.Packet Z selectors ∧ TailPrefixAvoidance.Packet u v Z ∧
      NonzeroHankelColumns.Packet B states ∧ Packet Z w kernelProducts kernelStates selectors ∧
      (∀ r s, HankelColumnBasis.quotientBit states r s=HankelColumnBasis.quotientBit oldHankelStates r s) := by
  obtain ⟨indices,Bf,Zf,hi,hfac,_,_,hzero,hB,hunit⟩ :=
    actual_systematic_factorization u v w p terms oldStates ev hc hp
  obtain ⟨products,states,hhnew⟩ :=
    HankelTail.packet_extension_from_factorization u v w p terms oldStates hc Bf Zf hfac
  let B : HankelTail.FactorBits := fun r d => encode (Bf r d)
  let Z : HankelTail.CoordinateBits := fun d s => encode (Zf d s)
  let selectors : HankelColumnBasis.Selectors := fun d s => decide (s=indices d)
  have hhh : HankelTail.Packet p B Z products states := hhnew
  have hselected : HankelColumnBasis.SelectorPacket B states selectors := by
    apply HankelColumnBasis.selector_extension B states indices
    · intro r d
      apply value_injective
      rw [HankelColumnBasis.quotient_value u v w p terms oldStates hc B Z products states hhh]
      exact (value_encode _).trans (hB r d)
    · intro i j hij
      exact (hi hij).le
  have hcoord : SelectedColumnCoordinates.Packet Z selectors := by
    apply (SelectedColumnCoordinates.packet_exact indices Z selectors (by intro d s;simp [selectors])).mpr
    have hu : ∀ j d, Z j (indices d)=decide (j=d) := by
      intro j d
      exact (congrArg encode (hunit j d)).trans (SelectedColumnCoordinates.encode_unit j d)
    refine ⟨fun j => hu j 0,fun d _ j => hu j d.succ,?_⟩
    intro d he
    exact False.elim ((ne_of_lt (hi (show d.castSucc<d.succ from Fin.castSucc_lt_succ))) he)
  have havoid : TailPrefixAvoidance.Packet u v Z := by
    refine ⟨hd,?_⟩
    apply TailPrefixAvoidance.coordinate_packet_of_factorization (actualD u v) B Z
      (HankelTail.packet_sound u v w p terms oldStates hc B Z products states hhh)
    exact NonzeroHankelColumns.actual_columns_nonzero u v w ev hp hd
  have hn := NonzeroHankelColumns.same_assignment_necessity u v w p terms oldStates ev hc hp
    B Z products states hhh selectors hselected hd
  have hfield : HankelTail.fieldCoordinates Z=Zf := by
    funext d s
    exact value_encode (Zf d s)
  have hkernel : HankelTail.fieldCoordinates Z*actualX w=0 := by
    rw [hfield]
    exact hzero
  obtain ⟨kernelProducts,kernelStates,hkp⟩ := kernel_packet_extension Z w hkernel
  have hstrict : StrictPacket selectors := strict_packet_extension indices hi
  have hq := HankelColumnBasis.quotient_preserved p oldB B oldZ Z oldProducts products
    oldHankelStates states hh hhh
  exact ⟨B,Z,products,states,selectors,kernelProducts,kernelStates,hhh,hselected,hcoord,havoid,hn,
    ⟨hkp,hstrict⟩,hq⟩

#print axioms factor_reselection
end
end TanukiP62.HankelOutputParity
