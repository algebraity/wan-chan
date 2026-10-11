import C_6_2.local_hyperplane_rank_8_direct.Finite
import C_6_2.local_hyperplane_rank_8_direct.Normalization

open scoped BigOperators
namespace TanukiC62.HyperplaneCertificate
open LocalGeneric LocalB HyperplaneEquation
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def flatten (M : Matrix (Fin 4) (Fin 4) F2) : Fin 16 → F2 :=
  fun z => M ⟨z.val/4, by omega⟩ ⟨z.val%4, Nat.mod_lt _ (by decide)⟩

theorem sum_flat12 (f : Fin 12 → F2) :
    (∑ z : Fin 12, f z) = ∑ i : Fin 3, ∑ r : Fin 4,
      f ⟨4*i.val+r.val, by omega⟩ := by
  simp [Fin.sum_univ_succ, add_assoc]

theorem sum_flat16 (f : Fin 16 → F2) :
    (∑ z : Fin 16, f z) = ∑ r : Fin 4, ∑ s : Fin 4,
      f ⟨4*r.val+s.val, by omega⟩ := by
  simp [Fin.sum_univ_succ, add_assoc]

theorem block_div (i : Nat) (r : Fin 4) : (4*i+r.val)/4=i := by omega
theorem block_mod (i : Nat) (r : Fin 4) : (4*i+r.val)%4=r.val := by omega

/-- A normalized ordinary decomposition has exactly these necessary slice equations. -/
def normalizedEquations (p : Fin 7) (f : Fin 4096)
    (M : Matrix (Fin 4) (Fin 4) F2) (G : Matrix (Fin 7) (Fin 4) F2) : Prop :=
  ∀ (i : Fin 3) (r j : Fin 4), (M * slice i) r j =
    ∑ s : Fin 7, mask (firstMask p s).val i * output p f r s * G s j

 theorem necessary_equation (c : Fin 904)
    (M : Matrix (Fin 4) (Fin 4) F2) (G : Matrix (Fin 7) (Fin 4) F2)
    (h : normalizedEquations (casePattern c) (caseFree c) M G) (e : Fin 20) :
    maskEquation (equationMask c e) (flatten M) = 0 := by
  let T : Matrix (Fin 12) (Fin 4) F2 := fun z j =>
    (M * slice ⟨z.val/4, by omega⟩) ⟨z.val%4, Nat.mod_lt _ (by decide)⟩ j
  have hT : T = stacked (casePattern c) (caseFree c) * G := by
    ext z j
    exact h _ _ _
  have hz := left_relation_equation _ G T
    (relation c ⟨e.val/4, by omega⟩) hT (left_relations c _) ⟨e.val%4, Nat.mod_lt _ (by decide)⟩
  rw [sum_flat12] at hz
  have he : (∑ r : Fin 4, ∑ s : Fin 4, coeff c e r s * M r s) = 0 := by
    have hex := expand_slice_relation slice M
      (fun z : Fin 3 × Fin 4 => relation c ⟨e.val/4, by omega⟩ ⟨4*z.1.val+z.2.val, by omega⟩)
      ⟨e.val%4, Nat.mod_lt _ (by decide)⟩
    have hz' : (∑ i : Fin 3, ∑ r : Fin 4,
        relation c ⟨e.val/4, by omega⟩ ⟨4*i.val+r.val, by omega⟩ *
        (M * slice i) r ⟨e.val%4, Nat.mod_lt _ (by decide)⟩) = 0 := by
      simpa only [T, block_div, block_mod] using hz
    rw [hex] at hz'
    exact hz'
  unfold maskEquation
  rw [sum_flat16]
  simpa only [coefficients_checked, equationBit, flatten, maskCoefficient, boolValue, mask,
    block_div, block_mod] using he

 theorem radical_columns (c : Fin 904)
    (M : Matrix (Fin 4) (Fin 4) F2) (G : Matrix (Fin 7) (Fin 4) F2)
    (h : normalizedEquations (casePattern c) (caseFree c) M G) :
    ∀ r : Fin 4, M r 2 = 0 ∧ M r 3 = 0 := by
  have hzero (t : Fin 8) : flatten M (targetEntry t) = 0 := by
    have hz : ∀ m ∈ selectedEquations c t, maskEquation m (flatten M) = 0 := by
      intro m hm
      obtain ⟨e, he, rfl⟩ := List.mem_map.mp hm
      exact necessary_equation c M G h e
    have hb := selected_mask_equations_vanish (selectedEquations c t) (flatten M) hz
    rw [combinations_checked] at hb
    simpa [maskEquation, unit_bit_equation] using hb
  intro r
  fin_cases r
  · exact ⟨hzero 0, hzero 1⟩
  · exact ⟨hzero 2, hzero 3⟩
  · exact ⟨hzero 4, hzero 5⟩
  · exact ⟨hzero 6, hzero 7⟩

theorem normalized_impossible (p : Fin 7) (f : Fin 4096)
    (M : Matrix (Fin 4) (Fin 4) F2) (G : Matrix (Fin 7) (Fin 4) F2)
    (hv : basisValid p f) (hm : HyperplaneNormalization.NoKernel M)
    (h : normalizedEquations p f M G) : False := by
  let c := caseIndex p f
  obtain ⟨hp, hf⟩ := coverage p f hv
  have he : normalizedEquations (casePattern c) (caseFree c) M G := by
    simpa only [c, hp, hf] using h
  have hc := radical_columns c M G he
  have hs : (mask 4 : V4) = Pi.single 2 1 := by decide
  have hz : M.mulVec (mask 4) = 0 := by
    rw [hs, Matrix.mulVec_single_one]
    ext r
    exact (hc r).1
  exact mask_nonzero 4 (by decide) (hm (mask 4) hz)

#print axioms normalized_impossible
#print axioms radical_columns
end
end TanukiC62.HyperplaneCertificate
