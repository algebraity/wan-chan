import P_6_2.thirteen_syndrome_normalization.TripleSums

open scoped BigOperators
namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode BooleanField
noncomputable section
set_option maxHeartbeats 0

def parityVector (m : Model) : Coeff := fun i => ∑ s : Fin 13,m.phi (Pi.single i 1) s

private theorem coordinate_expansion (q : Coeff) : ∑ i : Fin 8,q i • Pi.single i (1 : F2)=q := by
  funext j
  simp [Finset.sum_apply,Pi.single_apply]

theorem parity_dot (m : Model) (q : Coeff) :
    (∑ i : Fin 8,parityVector m i*q i)=∑ s : Fin 13,m.phi q s := by
  unfold parityVector
  conv_rhs => rw [← coordinate_expansion q,map_sum]
  simp only [Finset.sum_apply,map_smul,Pi.smul_apply,smul_eq_mul,RingHom.id_apply]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro s _
  ring

theorem weight_parity (z : Slots) : (∑ s : Fin 13,z s)=(naturalWeight z : F2) := by
  have h : ∀ a : F2,a=if a≠0 then 1 else 0 := by decide +kernel
  calc
    _ = ∑ s : Fin 13,if z s≠0 then (1 : F2) else 0 :=
      Finset.sum_congr rfl (fun s _ => h (z s))
    _ = _ := Finset.sum_boole (fun s => z s≠0) Finset.univ

theorem label_odd (m : Model) (z : m.syndrome.ker) (hw : naturalWeight z=3) :
    odd (encodeWord (parityVector m)) (labelWord m z)=true := by
  apply value_injective
  rw [odd_field]
  simp only [labelWord,DistinctOutputProfile.decode_encode]
  rw [parity_dot,phi_label,weight_parity,hw]
  decide +kernel

/-- Every collection of actual weight-three kernel words injects into the
literal odd B3 slice and has cardinality at most sixteen. -/
theorem weight_three_collection_bound (m : Model) (s : Finset m.syndrome.ker)
    (h : ∀ z ∈ s,naturalWeight z=3) : s.card≤16 := by
  classical
  have hs : s.image (labelWord m) ⊆ b3.filter (fun q => odd (encodeWord (parityVector m)) q=true) := by
    intro q hq
    obtain ⟨z,hz,he⟩ := Finset.mem_image.mp hq
    rw [← he]
    have hw := h z hz
    have hn : z≠0 := by intro he;rw [he] at hw;simp [naturalWeight] at hw
    exact Finset.mem_filter.mpr ⟨label_in_b3 m z hn hw.le,label_odd m z hw⟩
  have hc := Finset.card_le_card hs
  rw [Finset.card_image_of_injective _ (label_word_injective m)] at hc
  exact hc.trans (odd_slice_bound _)

def indicator (t : Finset (Fin 13)) : Slots := fun s => if s ∈ t then 1 else 0

theorem indicator_weight (t : Finset (Fin 13)) : naturalWeight (indicator t)=t.card := by
  have he : (Finset.univ.filter (fun s => indicator t s≠0))=t := by
    ext s
    by_cases hs : s ∈ t <;> simp [indicator,hs]
  rw [naturalWeight,he]

theorem indicator_injective : Function.Injective indicator := by
  intro t u he
  ext s
  have hh := congrFun he s
  by_cases ht : s ∈ t <;> by_cases hu : s ∈ u <;> simp [indicator,ht,hu] at hh ⊢

theorem zero_syndrome_triple_collection_bound (m : Model) (s : Finset (Finset (Fin 13)))
    (hc : ∀ t ∈ s,t.card=3) (hk : ∀ t ∈ s,indicator t ∈ m.syndrome.ker) : s.card≤16 := by
  classical
  let f : s → m.syndrome.ker := fun t => ⟨indicator t.val,hk t.val t.property⟩
  have hi : Function.Injective f := by
    intro t u h
    apply Subtype.ext
    exact indicator_injective (congrArg Subtype.val h)
  have hweight : ∀ z ∈ s.attach.image f,naturalWeight z=3 := by
    intro z hz
    obtain ⟨t,_,he⟩ := Finset.mem_image.mp hz
    rw [← he]
    change naturalWeight (indicator t.val)=3
    rw [indicator_weight]
    exact hc t.val t.property
  have h := weight_three_collection_bound m (s.attach.image f) hweight
  rw [Finset.card_image_of_injective _ hi,Finset.card_attach] at h
  exact h

def zeroSyndromeTriples (m : Model) : Finset (Finset (Fin 13)) := by
  classical
  exact (Finset.univ.powersetCard 3).filter (fun t => indicator t ∈ m.syndrome.ker)

theorem at_most_sixteen_triangles (m : Model) : (zeroSyndromeTriples m).card≤16 := by
  classical
  unfold zeroSyndromeTriples
  apply zero_syndrome_triple_collection_bound m
  · intro t ht
    exact (Finset.mem_powersetCard.mp (Finset.mem_filter.mp ht).1).2
  · intro t ht
    exact (Finset.mem_filter.mp ht).2

#print axioms parity_dot
#print axioms weight_parity
#print axioms label_odd
#print axioms weight_three_collection_bound
#print axioms indicator_injective
#print axioms at_most_sixteen_triangles
end
end TanukiP62.ThirteenSyndrome
