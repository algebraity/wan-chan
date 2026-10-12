import P_6_2.thirteen_syndrome_normalization.Pairs

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0

theorem label_minimum : ∀ q : LabelWord,q≠0 → 2≤labelLower q := by decide +kernel

theorem columns_nonzero (m : Model) (i : Fin 13) : column m i≠0 := by
  intro hz
  let z : m.syndrome.ker := ⟨slotUnit i,by exact hz⟩
  have hn : z≠0 := by
    intro h
    have hh := congrFun (congrArg Subtype.val h) i
    simp [z,slotUnit] at hh
  have hl := (label_minimum (labelWord m z) (label_word_nonzero m z hn)).trans
    (label_lower_of_weight m z hn)
  have hw : naturalWeight (z : Slots)=1 := natural_singleton_weight i
  rw [hw] at hl
  omega

/-- Distinct syndrome points cannot both have three original positions. -/
theorem no_two_triple_classes (m : Model) (i j k a b c : Fin 13)
    (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (hab : a≠b) (hac : a≠c) (hbc : b≠c)
    (hcij : column m i=column m j) (hcik : column m i=column m k)
    (hcab : column m a=column m b) (hcac : column m a=column m c)
    (hca : column m i≠column m a) : False := by
  have hia : i≠a := by intro he;apply hca;rw [he]
  have hib : i≠b := by intro he;apply hca;rw [he];exact hcab.symm
  have hic : i≠c := by intro he;apply hca;rw [he];exact hcac.symm
  have hp : pair i j ∈ pairLine m := by
    rw [← triple_pair_line m i j k hij hik hjk hcij hcik]
    simp
  have hz := triple_line_zero m a b c i hab hac hbc hcab hcac hia hib hic _ hp
  simpa [pair,slotUnit,hij] using hz

private theorem saved_line_sum : decodeWord 73+decodeWord 146+decodeWord 219=0 := by
  unfold decodeWord BooleanField.value
  decide +kernel

/-- Six disjoint within-class pairs cannot occur. Their six distinct labels
would exhaust B2, forcing the fixed line onto three disjoint pair supports. -/
theorem no_six_disjoint_pairs (m : Model) (u v : Fin 6 → Fin 13)
    (hwithin : ∀ a,u a≠v a)
    (hcolumns : ∀ a,column m (u a)=column m (v a))
    (hdisjoint : ∀ a b : Fin 6,a≠b → u a≠u b ∧ u a≠v b) : False := by
  classical
  let z (a : Fin 6) := pairCode m (u a) (v a) (hcolumns a)
  let f (a : Fin 6) := labelWord m (z a)
  have hi : Function.Injective f := by
    intro a b he
    by_contra hn
    have hp := congrArg Subtype.val (label_word_injective m he)
    have hbit := congrFun hp (u a)
    have hd := hdisjoint a b hn
    simp [z,pairCode,pair,slotUnit,hwithin a,hd.1,hd.2] at hbit
  have hsub : Finset.univ.image f ⊆ b2 := by
    intro q hq
    obtain ⟨a,_,ha⟩ := Finset.mem_image.mp hq
    rw [← ha]
    exact pair_label_in_b2 m (u a) (v a) (hwithin a) (hcolumns a)
  have hcard : (Finset.univ.image f).card=6 := by
    rw [Finset.card_image_of_injective _ hi,Finset.card_univ,Fintype.card_fin]
  have heq : Finset.univ.image f=b2 := Finset.eq_of_subset_of_card_le hsub (by rw [b2_card,hcard])
  have h73 : (73 : LabelWord) ∈ Finset.univ.image f := by rw [heq];decide +kernel
  have h146 : (146 : LabelWord) ∈ Finset.univ.image f := by rw [heq];decide +kernel
  have h219 : (219 : LabelWord) ∈ Finset.univ.image f := by rw [heq];decide +kernel
  obtain ⟨a,_,ha⟩ := Finset.mem_image.mp h73
  obtain ⟨b,_,hb⟩ := Finset.mem_image.mp h146
  obtain ⟨c,_,hc⟩ := Finset.mem_image.mp h219
  have hab : a≠b := by intro h;subst b;have h' := ha.symm.trans hb;norm_num at h'
  have hac : a≠c := by intro h;subst c;have h' := ha.symm.trans hc;norm_num at h'
  have hima : m.phi (decodeWord 73)=pair (u a) (v a) := by
    rw [← ha]
    exact label_word_image m (z a)
  have himb : m.phi (decodeWord 146)=pair (u b) (v b) := by
    rw [← hb]
    exact label_word_image m (z b)
  have himc : m.phi (decodeWord 219)=pair (u c) (v c) := by
    rw [← hc]
    exact label_word_image m (z c)
  have hz : pair (u a) (v a)+pair (u b) (v b)+pair (u c) (v c)=0 := by
    have h := congrArg m.phi saved_line_sum
    simpa only [map_add,map_zero,hima,himb,himc] using h
  have hbit := congrFun hz (u a)
  have hdab := hdisjoint a b hab
  have hdac := hdisjoint a c hac
  simp [pair,slotUnit,hwithin a,hdab.1,hdab.2,hdac.1,hdac.2] at hbit

#print axioms columns_nonzero
#print axioms no_two_triple_classes
#print axioms no_six_disjoint_pairs
end
end TanukiP62.ThirteenSyndrome
