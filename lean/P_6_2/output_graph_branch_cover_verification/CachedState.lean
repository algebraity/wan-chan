import P_6_2.output_graph_branch_cover_verification.Local
import P_6_2.output_graph_branch_cover_verification.PackedPrefix

open scoped BigOperators
namespace TanukiP62.OutputGraphBranchCover
open BooleanField DistinctOutputProfile OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0

def prefixMap (n : Node) : Coeff →ₗ[F2] Packed where
  toFun q := ∑ i : Fin 8,if i.val<n.depth.val then q i • n.images i else 0
  map_add' a b := by
    simp only [Pi.add_apply]
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    split_ifs <;> simp [add_smul]
  map_smul' a b := by
    simp only [Pi.smul_apply]
    rw [Finset.smul_sum]
    apply Finset.sum_congr rfl
    intro i _
    split_ifs <;> simp [smul_smul]

theorem prefixMap_word (n : Node) (q : Fin 256) :
    prefixMap n (decodeWord q)=prefixSum n.images n.depth q := rfl

def projectedSpan (n : Node) : Submodule F2 Coeff := (quotient.comp (prefixMap n)).range

def prefixStabilizer (n : Node) (g : Fin 6) : Prop :=
  ∀ i : Fin 8,i.val<n.depth.val → action g (n.images i)=n.images i

def lowWord (d : Fin 8) (a : Coeff) : Fin 256 :=
  ⟨(encodeWord a).val%2^d.val,by
    have hb : (encodeWord a).val%2^d.val<2^d.val := Nat.mod_lt _ (Nat.two_pow_pos _)
    have hp : 2^d.val≤256 := by
      change 2^d.val≤2^8
      exact Nat.pow_le_pow_right (by decide) d.isLt.le
    exact hb.trans_le hp⟩

theorem lowWord_low (d : Fin 8) (a : Coeff) : Low d (lowWord d a) :=
  Nat.mod_lt _ (Nat.two_pow_pos _)

theorem lowWord_coordinate (d : Fin 8) (a : Coeff) (i : Fin 8) (hi : i.val<d.val) :
    decodeWord (lowWord d a) i=a i := by
  have he := congrFun (DistinctOutputProfile.decode_encode a) i
  change value (Nat.testBit ((encodeWord a).val%2^d.val) i.val)=a i
  rw [Nat.testBit_mod_two_pow]
  simpa [hi,decodeWord] using he

theorem prefixMap_lowWord (n : Node) (a : Coeff) :
    prefixMap n (decodeWord (lowWord n.depth a))=prefixMap n a := by
  change (∑ i : Fin 8,if i.val<n.depth.val then decodeWord (lowWord n.depth a) i • n.images i else 0)=
    ∑ i : Fin 8,if i.val<n.depth.val then a i • n.images i else 0
  apply Finset.sum_congr rfl
  intro i _
  by_cases hi : i.val<n.depth.val
  · simp [hi,lowWord_coordinate n.depth a i hi]
  · simp [hi]

theorem projectedSpan_low_witness (n : Node) (r : Coeff) (hr : r ∈ projectedSpan n) :
    ∃ q : Fin 256,Low n.depth q ∧ r=quotient (prefixSum n.images n.depth q) := by
  obtain ⟨a,ha⟩ := hr
  refine ⟨lowWord n.depth a,lowWord_low _ _,?_⟩
  rw [← prefixMap_word,prefixMap_lowWord]
  exact ha.symm

theorem projectedSpan_word (n : Node) (q : Fin 256) :
    quotient (prefixSum n.images n.depth q) ∈ projectedSpan n :=
  ⟨decodeWord q,rfl⟩

/-- The actual cached stabilizer grows by imposing one exact eleven-bit
fixed-vector equation. It is not the stabilizer of only the quotient. -/
theorem stabilizer_extension (n m : Node) (v : Packed) (h : ChildBinding n m v)
    (g : Fin 6) : prefixStabilizer m g ↔ prefixStabilizer n g ∧ action g v=v := by
  constructor
  · intro hm
    constructor
    · intro i hi
      rw [← h.old_prefix i hi]
      exact hm i (by have := h.next_depth;omega)
    · rw [← h.next_image]
      exact hm n.depth (by have := h.next_depth;omega)
  · rintro ⟨hn,hv⟩ i hi
    by_cases ho : i.val<n.depth.val
    · rw [h.old_prefix i ho]
      exact hn i ho
    · have he : i=n.depth := Fin.ext (by have := h.next_depth;omega)
      subst i
      rw [h.next_image]
      exact hv

theorem prefixMap_extension (n m : Node) (v : Packed) (h : ChildBinding n m v)
    (a : Coeff) : prefixMap m a=prefixMap n a+a n.depth • v := by
  change (∑ i : Fin 8,if i.val<m.depth.val then a i • m.images i else 0)=_
  calc
    _ = ∑ i : Fin 8,((if i.val<n.depth.val then a i • n.images i else 0)+
        (if i=n.depth then a n.depth • v else 0)) := by
      apply Finset.sum_congr rfl
      intro i _
      by_cases ho : i.val<n.depth.val
      · have hm : i.val<m.depth.val := by have := h.next_depth;omega
        have he : i≠n.depth := by intro he;subst i;omega
        simp [ho,hm,he,h.old_prefix i ho]
      · by_cases he : i=n.depth
        · subst i
          have hm : n.depth.val<m.depth.val := by have := h.next_depth;omega
          simp [hm,h.next_image]
        · have hm : ¬i.val<m.depth.val := by
            have := h.next_depth
            have hne : i.val≠n.depth.val := by intro hv;exact he (Fin.ext hv)
            omega
          simp [ho,he,hm]
    _ = _ := by rw [Finset.sum_add_distrib];simp [prefixMap]

def maskedCoefficients (n : Node) (a : Coeff) : Coeff :=
  fun i => if i.val<n.depth.val then a i else 0

theorem prefixMap_masked (n : Node) (a : Coeff) :
    prefixMap n (maskedCoefficients n a)=prefixMap n a := by
  change (∑ i : Fin 8,if i.val<n.depth.val then maskedCoefficients n a i • n.images i else 0)=
    ∑ i : Fin 8,if i.val<n.depth.val then a i • n.images i else 0
  apply Finset.sum_congr rfl
  intro i _
  by_cases hi : i.val<n.depth.val <;> simp [maskedCoefficients,hi]

theorem prefixMap_child_unit (n m : Node) (v : Packed) (h : ChildBinding n m v) :
    prefixMap m (unit n.depth)=v := by
  rw [prefixMap_extension n m v h]
  have hz : prefixMap n (unit n.depth)=0 := by
    change (∑ i : Fin 8,if i.val<n.depth.val then unit n.depth i • n.images i else 0)=0
    apply Finset.sum_eq_zero
    intro i _
    by_cases hi : i.val<n.depth.val
    · have he : n.depth≠i := by intro h;subst i;omega
      simp [hi,unit,Pi.single_apply,he]
    · simp [hi]
  rw [hz]
  simp [unit]

/-- Exact projected-span recurrence. This lemma can be propagated along a
root path without imposing any invariant on unreachable certificate rows. -/
theorem projectedSpan_extension (n m : Node) (v : Packed) (h : ChildBinding n m v)
    (r : Coeff) : r ∈ projectedSpan m ↔
      r ∈ projectedSpan n ∨ ∃ u ∈ projectedSpan n,r=quotient v+u := by
  constructor
  · rintro ⟨a,ha⟩
    have hb : a n.depth=0 ∨ a n.depth=1 := by
      have h01 : ∀ x : F2,x=0 ∨ x=1 := by decide +kernel
      exact h01 _
    have hp := prefixMap_extension n m v h a
    rcases hb with hz|ho
    · left
      refine ⟨a,?_⟩
      simpa only [LinearMap.comp_apply,hp,hz,zero_smul,add_zero] using ha
    · right
      refine ⟨quotient (prefixMap n a),⟨a,rfl⟩,?_⟩
      rw [← ha,LinearMap.comp_apply,hp,ho,one_smul,map_add,add_comm]
  · intro hr
    have hmask : ∀ a : Coeff,prefixMap m (maskedCoefficients n a)=prefixMap n a := by
      intro a
      rw [prefixMap_extension n m v h,prefixMap_masked]
      simp [maskedCoefficients]
    rcases hr with ⟨a,ha⟩|⟨u,⟨a,ha⟩,hr⟩
    · exact ⟨maskedCoefficients n a,by simpa only [LinearMap.comp_apply,hmask] using ha⟩
    · refine ⟨maskedCoefficients n a+unit n.depth,?_⟩
      rw [LinearMap.comp_apply,map_add,hmask,prefixMap_child_unit n m v h,map_add]
      change quotient (prefixMap n a)+quotient v=r
      change quotient (prefixMap n a)=u at ha
      rw [ha,hr]
      exact add_comm _ _

#print axioms projectedSpan_low_witness
#print axioms stabilizer_extension
#print axioms prefixMap_extension
#print axioms projectedSpan_extension
end
end TanukiP62.OutputGraphBranchCover
