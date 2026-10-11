import C_6_2.local_hyperplane_rank_8_direct.Relations
import C_6_2.local_hyperplane_rank_8_direct.OutputEncoding
import C_6_2.local_hyperplane_rank_8_direct.Support
import C_6_2.local_hyperplane_profiles.Reordering

open scoped BigOperators
namespace TanukiC62.HyperplaneCertificate
open LocalGeneric LocalB HyperplaneNormalization HyperplaneFiniteSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def canonicalU (p : Fin 7) : Fin 7 → V3 := fun s => mask (firstMask p s).val

theorem basis_slice : ∀ i : Fin 3, matrix hTensor (Pi.single i 1) = slice i := by decide

 theorem no_canonical_formula (p : Fin 7) (v w : Fin 7 → V4)
    (h : Exact hTensor (canonicalU p) v w) : False := by
  let W := outputMatrix w
  let S := W.submatrix id (normalizedIndex p)
  let M := S⁻¹
  have hpar := normalization_unit_parameters p
  have hinv : M * S = 1 ∧ S * M = 1 :=
    active_output_inverse hTensor (canonicalU p) v w h (mask (normalizeUnit p).val)
      (normalizedIndex p) (normalization_injective p) (normalization_exact_active p)
      (hInverse (normalizeUnit p)) (h_unit_inverse _ hpar.1 hpar.2)
  have hid : (M * W).submatrix id (normalizedIndex p) = 1 :=
    normalized_identity W (normalizedIndex p) hinv.1
  obtain ⟨f, hf⟩ := output_encoding p (M * W) hid
  have hv : basisValid p f := by
    intro a ha x hx hz
    have hpa := basis_unit_parameters p a ha
    have hk := normalized_support_noKernel hTensor (canonicalU p) v w h M S hinv.2
      (mask a.val) (supportColumn p a) (support_injective p a ha)
      (support_exact_active p a ha) (hInverse a) (h_unit_inverse a hpa.1 hpa.2)
    have hs : ((M * outputMatrix w).submatrix id (supportColumn p a)).mulVec
        (mask x.val) = 0 := by
      simpa only [supportMatrix, hf, W] using hz
    exact (mask4_zero_iff x).mp (hk (mask x.val) hs) |> hx
  apply normalized_impossible p f M (fun s j => v s j) hv
    (noKernel_of_left_inverse M S hinv.2)
  intro i r j
  have he := normalized_entries hTensor (canonicalU p) v w h (Pi.single i 1) M r j
  rw [basis_slice] at he
  rw [hf] at he
  simpa [canonicalU, evaluate, Pi.single_apply, mul_comm, mul_left_comm, mul_assoc] using he

/-- No seven-term ordinary formula exists for H×B→B. -/
 theorem no_h_seven (u : Fin 7 → V3) (v w : Fin 7 → V4)
    (h : Exact hTensor u v w) : False := by
  obtain ⟨p, e, hu, he⟩ := HyperplaneProfiles.exact_h_reordered u v w h
  have hh : u ∘ e = canonicalU p := by
    funext s
    exact hu s
  rw [hh] at he
  exact no_canonical_formula p (v ∘ e) (w ∘ e) he

#print axioms no_h_seven
end
end TanukiC62.HyperplaneCertificate
