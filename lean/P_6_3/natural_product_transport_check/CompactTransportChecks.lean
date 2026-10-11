import P_6_3.natural_product_transport_check.NatTransportCheck

namespace TanukiP63.Support.CompactAssembly
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def compactTransportNatValid (t : Fin 48) : Prop :=
  let z := CompactSupportData.transports t
  NatProductTransport (Matrix.of z.input) (Matrix.of z.output) ∧
  NatProductIdentity (natMatrix 11 11 (Matrix.of z.outputInverse))
    (natMatrix 11 11 (Matrix.of z.output))

instance (t : Fin 48) : Decidable (compactTransportNatValid t) := by
  unfold compactTransportNatValid
  infer_instance

theorem all_compact_transport_nat_valid : ∀ t : Fin 48,compactTransportNatValid t := by
  decide +kernel

theorem all_compact_transport_actual_valid (t : Fin 48) :
    ProductTransport (Matrix.of (CompactSupportData.transports t).input)
      (Matrix.of (CompactSupportData.transports t).output) ∧
    Matrix.of (CompactSupportData.transports t).outputInverse *
      Matrix.of (CompactSupportData.transports t).output = 1 := by
  have h := all_compact_transport_nat_valid t
  exact ⟨nat_product_transport_sound _ _ h.1,matrix_identity_of_nat_check _ _ h.2⟩

#print axioms all_compact_transport_nat_valid
#print axioms all_compact_transport_actual_valid
end
end TanukiP63.Support.CompactAssembly
