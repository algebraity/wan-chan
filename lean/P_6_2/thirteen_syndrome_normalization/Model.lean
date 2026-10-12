import P_6_2.thirteen_syndrome_normalization.FiniteFacts

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0

abbrev Slots := Fin 13 → F2
abbrev Syndrome := Fin 5 → F2

/-- The original thirteen-slot code. All labelled lower bounds remain part
of the model; no generator row is assumed nonzero or distinct. -/
structure Model where
  phi : Coeff →ₗ[F2] Slots
  syndrome : Slots →ₗ[F2] Syndrome
  phi_injective : Function.Injective phi
  kernel_range : syndrome.ker=phi.range
  full_lower : ∀ q : LabelWord,q≠0 → labelLower q≤naturalWeight (phi (decodeWord q))

/-- The unique label on the actual kernel, with its exact linear meaning. -/
def labels (m : Model) : m.syndrome.ker ≃ₗ[F2] Coeff :=
  (LinearEquiv.ofEq m.syndrome.ker m.phi.range m.kernel_range).trans
    (LinearEquiv.ofInjective m.phi m.phi_injective).symm

theorem phi_label (m : Model) (z : m.syndrome.ker) : m.phi (labels m z)=z := by
  unfold labels
  change m.phi ((LinearEquiv.ofInjective m.phi m.phi_injective).symm
    ((LinearEquiv.ofEq m.syndrome.ker m.phi.range m.kernel_range) z))=z
  rw [LinearEquiv.ofInjective_symm_apply]
  rfl

def labelWord (m : Model) (z : m.syndrome.ker) : LabelWord := encodeWord (labels m z)

theorem label_word_image (m : Model) (z : m.syndrome.ker) :
    m.phi (decodeWord (labelWord m z))=z := by
  rw [labelWord,DistinctOutputProfile.decode_encode,phi_label]

theorem label_word_injective (m : Model) : Function.Injective (labelWord m) :=
  DistinctOutputProfile.encode_injective.comp (labels m).injective

theorem label_word_nonzero (m : Model) (z : m.syndrome.ker) (hz : z≠0) : labelWord m z≠0 := by
  intro he
  have hh : labels m z=0 := by
    rw [← DistinctOutputProfile.decode_encode (labels m z)]
    change decodeWord (labelWord m z)=0
    rw [he,DistinctOutputProfile.decode_zero]
  apply hz
  exact (labels m).injective (hh.trans (map_zero (labels m)).symm)

theorem label_lower_of_weight (m : Model) (z : m.syndrome.ker) (hz : z≠0) :
    labelLower (labelWord m z)≤naturalWeight z := by
  have h := m.full_lower (labelWord m z) (label_word_nonzero m z hz)
  rw [label_word_image] at h
  exact h

theorem label_in_b2 (m : Model) (z : m.syndrome.ker) (hz : z≠0) (hw : naturalWeight z≤2) :
    labelWord m z ∈ b2 :=
  (b2_binding _).mpr ⟨label_word_nonzero m z hz,(label_lower_of_weight m z hz).trans hw⟩

theorem label_in_b3 (m : Model) (z : m.syndrome.ker) (hz : z≠0) (hw : naturalWeight z≤3) :
    labelWord m z ∈ b3 :=
  (b3_binding _).mpr ⟨label_word_nonzero m z hz,(label_lower_of_weight m z hz).trans hw⟩

theorem label_word_add (m : Model) (z t : m.syndrome.ker) :
    labelWord m (z+t)=xorWord (labelWord m z) (labelWord m t) := by
  apply DistinctOutputProfile.decode_injective
  rw [DistinctOutputProfile.decode_xor]
  simp only [labelWord,DistinctOutputProfile.decode_encode,map_add]

/-- The established actual profile packet supplies the stronger model. -/
theorem profile_model (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) : ∃ m : Model,m.phi=(OutputProfileCode.matrix x).mulVecLin := by
  obtain ⟨H,hH,hker,hzero,hcols⟩ := actual_syndrome x st hp
  refine ⟨⟨(OutputProfileCode.matrix x).mulVecLin,H.mulVecLin,
    OutputProfileCode.profile_injective x st hp,hker,?_⟩,rfl⟩
  intro q hq
  have hv : q.val≠0 := by intro h;apply hq;exact Fin.ext h
  let a : Fin 255 := ⟨q.val-1,by have := q.isLt;omega⟩
  have he : positiveWord a=q := Fin.ext (by dsimp [positiveWord,a];omega)
  have hl : labelLower q=savedLower a := by
    unfold labelLower
    apply congrArg savedLower
    apply Fin.ext
    dsimp only [a]
    exact Nat.mod_eq_of_lt (by have := q.isLt;omega)
  rw [hl,← he]
  exact natural_labelled_lower x st hp a

#print axioms phi_label
#print axioms label_word_image
#print axioms label_word_injective
#print axioms label_lower_of_weight
#print axioms label_in_b2
#print axioms label_in_b3
#print axioms label_word_add
#print axioms profile_model
end
end TanukiP62.ThirteenSyndrome
