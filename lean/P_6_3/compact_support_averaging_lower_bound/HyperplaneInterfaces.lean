import P_6_3.compact_support_averaging_lower_bound.CompactHyperplaneCoverData
import P_6_3.compact_support_averaging_lower_bound.CompactSupport
import P_6_3.plane_support_transport_cover.NatListInclusion

open scoped BigOperators
namespace TanukiP63.Support.CompactAssembly
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def hyperplaneInput (i : Fin 364) : Matrix (Fin 6) (Fin 6) F3 :=
  Matrix.of (CompactSupportData.transports (CompactSupportData.cover i).transport).input

def HyperplaneNatValid (i : Fin 364) : Prop :=
  NatProductsEqual
    (natMatrix 4 6 (CompactSupportData.seeds (CompactSupportData.cover i).seed).basis)
    (natMatrix 6 6 (hyperplaneInput i).transpose)
    (natMatrix 4 5 (CompactHyperplaneCoverData.embedding i))
    (natMatrix 5 6 (CompactSupportData.kernels6 i)) ∧
  (CompactSupportData.cover i).lower ≤
    (CompactSupportData.seeds (CompactSupportData.cover i).seed).lower ∧
  CompactHyperplaneCoverData.requiredLower i ≤ (CompactSupportData.cover i).lower ∧
  ∀ a : Fin 5, (∑ j : Fin 6,
    (CompactSupportData.projective6 i j).val * (CompactSupportData.kernels6 i a j).val) % 3 = 0

instance (i : Fin 364) : Decidable (HyperplaneNatValid i) := by
  unfold HyperplaneNatValid
  infer_instance

theorem hyperplane_support_of_nat_check (i : Fin 364) (hi : HyperplaneNatValid i)
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    (CompactSupportData.cover i).lower ≤ count u (CompactSupportData.kernels6 i) := by
  let z := CompactSupportData.cover i
  let t := CompactSupportData.transports z.transport
  have ht := all_compact_transport_actual_valid z.transport
  exact nat_included_transport_lower (Matrix.of t.input) (Matrix.of t.output)
    (Matrix.of t.outputInverse) ht.1 ht.2 (CompactSupportData.seeds z.seed).basis
    (CompactSupportData.kernels6 i) (CompactHyperplaneCoverData.embedding i)
    hi.1 (CompactSupportData.seeds z.seed).lower z.lower hi.2.1
    (fun u v w he => all_original_compact_seed_support u v w he z.seed) u v w he

theorem hyperplane_annihilation_of_nat_check (i : Fin 364) (hi : HyperplaneNatValid i) :
    ∀ a : Fin 5, linearEval (CompactSupportData.projective6 i) (CompactSupportData.kernels6 i a) = 0 := by
  intro a
  have hz := nat_dot_mod_sound (fun j : Fin 6 => (CompactSupportData.projective6 i j).val)
    (fun j : Fin 6 => (CompactSupportData.kernels6 i a j).val) 0 (hi.2.2.2 a)
  simpa only [ZMod.natCast_zmod_val,linearEval,Nat.cast_zero] using hz

def hyperplaneIndex (b : Fin 23) (k : Fin 16) : Fin 364 :=
  ⟨(b.val * 16 + k.val) % 364,Nat.mod_lt _ (by decide)⟩

theorem hyperplane_block_complete (i : Fin 364) :
    ∃ b : Fin 23, ∃ k : Fin 16, hyperplaneIndex b k = i := by
  have hb : i.val / 16 < 23 := by have := i.isLt; omega
  refine ⟨⟨i.val/16,hb⟩,⟨i.val%16,Nat.mod_lt _ (by decide)⟩,?_⟩
  apply Fin.ext
  change (i.val/16*16+i.val%16)%364=i.val
  rw [Nat.div_add_mod',Nat.mod_eq_of_lt i.isLt]

#print axioms hyperplane_support_of_nat_check
#print axioms hyperplane_annihilation_of_nat_check
#print axioms hyperplane_block_complete
end
end TanukiP63.Support.CompactAssembly
