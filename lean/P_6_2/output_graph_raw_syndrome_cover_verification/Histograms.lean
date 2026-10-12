import P_6_2.output_graph_raw_syndrome_cover_verification.TriangleSoundness
import P_6_2.prefix_refined_output_code_obstruction.SlotModels

namespace TanukiP62.RawSyndromeCover
open BooleanField ThirteenSyndrome HeavyShapeCover OutputCodeObstruction
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

def weightedWords (n : Nat) (mass : Nat → Nat) : List Nat :=
  (List.range n).flatMap fun p => List.replicate (mass p) p

theorem weighted_words_count (n : Nat) (mass : Nat → Nat) (p : Nat) :
    (weightedWords n mass).count p=if p<n then mass p else 0 := by
  induction n with
  | zero => simp [weightedWords]
  | succ n ih =>
    rw [weightedWords,List.range_succ,List.flatMap_append,List.flatMap_singleton,List.count_append]
    change (weightedWords n mass).count p+(List.replicate (mass n) n).count p=_
    rw [ih,List.count_replicate]
    by_cases he : p=n
    · subst p
      simp
    · have hn : (n==p)=false := beq_eq_false_iff_ne.mpr (Ne.symm he)
      rw [hn]
      by_cases hp : p<n
      · simp [hp,show p<n+1 by omega]
      · have hnp : ¬p<n+1 := by omega
        simp [hp,hnp]

theorem literal_columns_count (f : RawChoiceFrame) (w : Nat) (p : Point) :
    (literalColumns f w).count p.val=f.heavyMass[p.val]!+(if Nat.testBit w p.val then 1 else 0) := by
  have h := weighted_words_count 32
    (fun p => f.heavyMass[p]!+(if Nat.testBit w p then 1 else 0)) p.val
  simpa only [weightedWords,literalColumns,if_pos p.isLt] using h

theorem literal_columns_bounded (f : RawChoiceFrame) (w : Nat) :
    ∀ p ∈ literalColumns f w,p<32 := by
  intro p hp
  obtain ⟨q,hq,hp⟩ := List.mem_flatMap.mp hp
  have he : p=q := List.eq_of_mem_replicate hp
  rw [he]
  exact List.mem_range.mp hq

theorem columns_list_histogram (cols : List Nat) (hlen : cols.length=13)
    (hbound : ∀ p ∈ cols,p<32) (m : Model)
    (hcols : ∀ i : Fin 13,column m i=decodeNat cols.toArray[i.val]!) (p : Point) :
    (positions m (decode p)).card=cols.count p.val := by
  classical
  let v : List.Vector Nat 13 := ⟨cols,hlen⟩
  have hget (i : Fin 13) : v.get i=cols.toArray[i.val]! := by
    change cols[i.val]'(by rw [hlen];exact i.isLt)=cols.toArray[i.val]!
    rw [List.getElem!_toArray,getElem!_pos]
  have hi (i : Fin 13) : v.get i<32 := by
    apply hbound
    exact List.get_mem cols _
  have he (i : Fin 13) : column m i=decode p ↔ v.get i=p.val := by
    rw [hcols i,← hget i]
    change decodeNat (v.get i)=decodeNat p.val ↔ v.get i=p.val
    let q : Point := ⟨v.get i,hi i⟩
    change pointEquiv q=pointEquiv p ↔ q.val=p.val
    rw [pointEquiv.injective.eq_iff,Fin.ext_iff]
  change (Finset.univ.filter (fun i => column m i=decode p)).card=cols.count p.val
  simp_rw [he]
  exact Fin.card_filter_univ_eq_vector_get_eq_count p.val v

/-- An exact histogram supplies a common permutation of all thirteen
positions carrying the literal sorted columns to the actual model. -/
theorem permutation_from_histogram (m : Model) (f : RawChoiceFrame) (w : Nat)
    (hlen : (literalColumns f w).length=13)
    (hcount : ∀ p : Point,(positions m (decode p)).card=
      f.heavyMass[p.val]!+(if Nat.testBit w p.val then 1 else 0)) :
    ∃ e : Equiv.Perm (Fin 13),∀ i,column m (e i)=decodeNat (literalColumns f w).toArray[i.val]! := by
  classical
  let cols := literalColumns f w
  let v : List.Vector Nat 13 := ⟨cols,hlen⟩
  have hget (i : Fin 13) : v.get i=cols.toArray[i.val]! := by
    change cols[i.val]'(by rw [hlen];exact i.isLt)=cols.toArray[i.val]!
    rw [List.getElem!_toArray,getElem!_pos]
  have hb (i : Fin 13) : v.get i<32 := literal_columns_bounded f w _ (List.get_mem cols _)
  apply permutation_of_multiplicities (fun i => decodeNat cols.toArray[i.val]!) (column m)
  intro p
  let a : Point := encode p
  have he (i : Fin 13) : decodeNat cols.toArray[i.val]! =p ↔ v.get i=a.val := by
    rw [← hget i,← decode_encode p]
    let q : Point := ⟨v.get i,hb i⟩
    change pointEquiv q=pointEquiv a ↔ q.val=a.val
    rw [pointEquiv.injective.eq_iff,Fin.ext_iff]
  simp_rw [he]
  rw [Fin.card_filter_univ_eq_vector_get_eq_count]
  change cols.count a.val=(positions m p).card
  rw [show p=decode a from (decode_encode p).symm,hcount,literal_columns_count]

#print axioms columns_list_histogram
#print axioms permutation_from_histogram
#print axioms weighted_words_count
#print axioms literal_columns_count
#print axioms literal_columns_bounded
end
end TanukiP62.RawSyndromeCover
