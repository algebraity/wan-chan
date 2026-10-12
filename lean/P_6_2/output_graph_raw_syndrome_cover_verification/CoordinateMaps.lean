import P_6_2.output_graph_raw_syndrome_cover_verification.Domains

namespace TanukiP62.RawSyndromeCover
open BooleanField ThirteenSyndrome HeavyShapeCover
noncomputable section
set_option maxHeartbeats 0

/-- For the saved coordinate permutations the transpose gives the actual
inverse columns. Both compositions are nevertheless checked explicitly. -/
def coordinateInverse (columns : Array Nat) : Array Nat := Array.ofFn fun i : Fin 5 =>
  (List.ofFn fun j : Fin 5 => if Nat.testBit columns[j.val]! i.val then 2^j.val else 0).foldl Nat.xor 0

def coordinateMapCheck (f : RawChoiceFrame) (columns : Array Nat) : Bool :=
  columnsCheck columns && columnsCheck (coordinateInverse columns) &&
    inverseCheck columns (coordinateInverse columns) && inverseCheck (coordinateInverse columns) columns &&
    (List.ofFn fun p : Point => f.heavyMass[rawAction columns p.val]! == f.heavyMass[p.val]!).all id &&
    (rawAction columns f.tripleMask==f.tripleMask)

def actualMass (f : RawChoiceFrame) (p : Syndrome) : Nat := f.heavyMass[(encode p).val]!

theorem coordinate_map_sound (f : RawChoiceFrame) (columns : Array Nat)
    (h : coordinateMapCheck f columns=true) :
    ∃ T : Syndrome ≃ₗ[F2] Syndrome,
      (∀ p,actualMass f (T p)=actualMass f p) ∧
      T (decodeNat f.tripleMask)=decodeNat f.tripleMask ∧
      (∀ w : Nat,(syndromeSet w).image T=syndromeSet (imageWord columns w)) := by
  have hh : columnsCheck columns=true ∧ columnsCheck (coordinateInverse columns)=true ∧
      inverseCheck columns (coordinateInverse columns)=true ∧ inverseCheck (coordinateInverse columns) columns=true ∧
      (List.ofFn fun p : Point => f.heavyMass[rawAction columns p.val]! == f.heavyMass[p.val]!).all id=true ∧
      rawAction columns f.tripleMask=f.tripleMask := by
    simpa only [coordinateMapCheck,Bool.and_eq_true,beq_iff_eq,and_assoc] using h
  let T := linearEquiv columns (coordinateInverse columns) hh.2.2.1 hh.2.2.2.1
  have hc := (columns_check_sound _ hh.1).2
  refine ⟨T,?_,?_,?_⟩
  · intro p
    have he : encode (T p)=wordAction columns hc (encode p) := by
      apply (show Function.Injective decode from pointEquiv.injective)
      rw [decode_encode,action_word,decode_encode]
      rfl
    change f.heavyMass[(encode (T p)).val]! = f.heavyMass[(encode p).val]!
    rw [he]
    have hi := List.all_eq_true.mp hh.2.2.2.2.1 _ (List.mem_ofFn.mpr ⟨encode p,rfl⟩)
    exact beq_iff_eq.mp hi
  · change action columns (decodeNat f.tripleMask)=decodeNat f.tripleMask
    rw [← action_decodeNat,hh.2.2.2.2.2]
  · intro w
    exact actual_image columns (coordinateInverse columns) hh.2.2.1 hh.2.2.2.1 hc w _ rfl

#print axioms coordinate_map_sound
end
end TanukiP62.RawSyndromeCover
