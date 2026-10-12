import P_6_2.output_graph_raw_syndrome_cover_verification.Domains
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSoundness

namespace TanukiP62.RawSyndromeCover
open BooleanField ThirteenSyndrome OutputCodeObstruction
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

def support (w : Nat) : Finset (Fin 13) := Finset.univ.filter (fun i => Nat.testBit w i.val=true)

private theorem filter_fold (xs : List Nat) (p : Nat → Bool) (f : Nat → Nat) (v : Nat) :
    ((xs.filter p).map f).foldl Nat.xor v=
      (xs.map (fun x => if p x then f x else 0)).foldl Nat.xor v := by
  induction xs generalizing v with
  | nil => rfl
  | cons x xs ih =>
    cases hx : p x <;> simp only [List.filter_cons,hx,Bool.false_eq_true,ite_false,ite_true,List.map_cons,List.foldl_cons]
    · have hz : Nat.xor v 0=v := by change v ^^^ 0=v;simp
      rw [hz]
      exact ih v
    · exact ih (Nat.xor v (f x))

private theorem ofFn_range (n : Nat) (f : Nat → Nat) :
    (List.ofFn fun i : Fin n => f i.val)=(List.range n).map f := by
  apply List.ext_getElem
  · simp
  · intro i hi hj
    simp only [List.getElem_ofFn,List.getElem_map,List.getElem_range]

theorem support_sum_eq_raw_action (cols : Array Nat) (w : Nat) :
    ((supportList w).map (fun i => cols[i]!)).foldl Nat.xor 0=BinaryMaps.rawAction 13 cols w := by
  unfold supportList BinaryMaps.rawAction
  rw [filter_fold]
  have hf := ofFn_range 13 (fun i => if Nat.testBit w i then cols[i]! else 0)
  rw [hf]

theorem support_indicator (w : Nat) : indicator (support w)=BinaryMaps.decode 13 w := by
  funext i
  cases h : Nat.testBit w i.val <;> simp [support,indicator,BinaryMaps.decode,h,value]

theorem syndrome_eq_columns (m : Model) (cols : Array Nat)
    (hcols : ∀ i : Fin 13,column m i=BinaryMaps.decode 5 cols[i.val]!) :
    m.syndrome=BinaryMaps.action 13 5 cols := by
  apply BinaryMaps.maps_equal_on_basis
  intro i
  change column m i=BinaryMaps.action 13 5 cols (BinaryMaps.unit 13 i)
  rw [BinaryMaps.action_basis]
  exact hcols i

theorem triangle_check_sound (m : Model) (cols : Array Nat)
    (hcols : ∀ i : Fin 13,column m i=BinaryMaps.decode 5 cols[i.val]!)
    (w : Nat) (h : triangleCheck cols w=true) :
    w<2^13 ∧ (support w).card=3 ∧ indicator (support w) ∈ m.syndrome.ker := by
  have hb : w<2^13 ∧ (supportList w).length=3 ∧
      ((supportList w).map (fun i => cols[i]!)).foldl Nat.xor 0=0 := by
    simpa only [triangleCheck,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,and_assoc] using h
  refine ⟨hb.1,?_,?_⟩
  · change (Finset.univ.filter (fun i : Fin 13 => Nat.testBit w i.val=true)).card=3
    rw [← word_weight_card]
    exact hb.2.1
  · rw [LinearMap.mem_ker,syndrome_eq_columns m cols hcols,support_indicator,← BinaryMaps.action_decode]
    rw [support_sum_eq_raw_action] at hb
    rw [hb.2.2]
    funext i
    simp [BinaryMaps.decode,value]

theorem support_injective_of_bounded {w u : Nat} (hw : w<2^13) (hu : u<2^13)
    (he : support w=support u) : w=u := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i<13
  · have h := congrArg (fun s : Finset (Fin 13) => (⟨i,hi⟩ : Fin 13) ∈ s) he
    simp only [support,Finset.mem_filter,Finset.mem_univ,true_and] at h
    exact Bool.eq_iff_iff.mpr (Eq.to_iff h)
  · have hp : 2^13≤2^i := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow (hw.trans_le hp),Nat.testBit_lt_two_pow (hu.trans_le hp)]

/-- Seventeen distinct saved indicator words are interpreted on the actual
thirteen positions. Their true zero-syndrome equations contradict the
already checked bound sixteen for the original labelled code. -/
theorem triangles_check_false (m : Model) (f : RawChoiceFrame) (r : RawChoiceRecord)
    (hcols : ∀ i : Fin 13,column m i=
      BinaryMaps.decode 5 (literalColumns f r.singletonWord).toArray[i.val]!)
    (h : trianglesCheck f r=true) : False := by
  classical
  have hb : (literalColumns f r.singletonWord).toArray.size=13 ∧ r.triangles.size=17 ∧
      r.triangles.toList.Nodup ∧ ∀ w ∈ r.triangles.toList,
        triangleCheck (literalColumns f r.singletonWord).toArray w=true := by
    simpa only [trianglesCheck,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,List.all_eq_true,and_assoc] using h
  let words := r.triangles.toList.toFinset
  let triples := words.image support
  have facts (w : Nat) (hw : w ∈ words) : w<2^13 ∧ (support w).card=3 ∧ indicator (support w) ∈ m.syndrome.ker :=
    triangle_check_sound m _ hcols w (hb.2.2.2 w (List.mem_toFinset.mp hw))
  have hcard : triples.card=17 := by
    rw [Finset.card_image_of_injOn]
    · rw [List.toFinset_card_of_nodup hb.2.2.1,Array.length_toList,hb.2.1]
    · intro w hw u hu he
      exact support_injective_of_bounded (facts w hw).1 (facts u hu).1 he
  have bound : triples.card≤16 := by
    apply zero_syndrome_triple_collection_bound m
    · intro t ht
      obtain ⟨w,hw,rfl⟩ := Finset.mem_image.mp ht
      exact (facts w hw).2.1
    · intro t ht
      obtain ⟨w,hw,rfl⟩ := Finset.mem_image.mp ht
      exact (facts w hw).2.2
  omega

#print axioms support_sum_eq_raw_action
#print axioms triangle_check_sound
#print axioms triangles_check_false
end
end TanukiP62.RawSyndromeCover
