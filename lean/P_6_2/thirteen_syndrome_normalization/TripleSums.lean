import P_6_2.thirteen_syndrome_normalization.HeavySums

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0

private theorem twice_zero (a : F2) : a+a=0 := by revert a;decide +kernel
private theorem vector_twice_zero {n : Nat} (x : Fin n → F2) : x+x=0 := by
  funext i
  exact twice_zero (x i)

theorem pair_label_on_line (m : Model) (i j k : Fin 13)
    (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (hcij : column m i=column m j) (hcik : column m i=column m k) :
    labelWord m (pairCode m i j hcij) ∈ uniqueLine := by
  have hp : pair i j ∈ pairLine m := by
    rw [← triple_pair_line m i j k hij hik hjk hcij hcik]
    simp
  obtain ⟨q,hq,he⟩ := Finset.mem_image.mp hp
  have hlabel := label_word_image m (pairCode m i j hcij)
  have hdec : decodeWord q=decodeWord (labelWord m (pairCode m i j hcij)) :=
    m.phi_injective (he.trans hlabel.symm)
  have hword := DistinctOutputProfile.decode_injective hdec
  rwa [hword] at hq

private theorem plane_insert_line : linePlane=insert 0 uniqueLine := by decide +kernel

theorem plane_image_zero (m : Model) (i j k s : Fin 13)
    (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (hcij : column m i=column m j) (hcik : column m i=column m k)
    (hsi : s≠i) (hsj : s≠j) (hsk : s≠k)
    (q : LabelWord) (hq : q ∈ linePlane) : m.phi (decodeWord q) s=0 := by
  rw [plane_insert_line,Finset.mem_insert] at hq
  rcases hq with rfl|hq
  · simp only [DistinctOutputProfile.decode_zero,map_zero,Pi.zero_apply]
  · have hp : m.phi (decodeWord q) ∈ pairLine m := Finset.mem_image_of_mem _ hq
    exact triple_line_zero m i j k s hij hik hjk hcij hcik hsi hsj hsk _ hp

theorem triple_pair_difference (i j k l : Fin 13) : triple i k l+triple j k l=pair i j := by
  calc
    _ = (slotUnit k+slotUnit k)+(slotUnit l+slotUnit l)+(slotUnit i+slotUnit j) := by unfold triple;abel
    _ = _ := by rw [vector_twice_zero,vector_twice_zero,zero_add,zero_add];rfl

/-- A triple syndrome forbids an occupied pair q,p+q. Two of its actual
weight-three labels already contradict the outside-S2 coset bound. -/
theorem triple_sum_unoccupied (m : Model) (s : Fin 5 → Fin 13) (hs : Function.Injective s)
    (hc01 : column m (s 0)=column m (s 1))
    (hc02 : column m (s 0)=column m (s 2))
    (hc4 : column m (s 4)=column m (s 0)+column m (s 3)) : False := by
  have hneq (a b : Fin 5) (h : a≠b) : s a≠s b := by intro he;exact h (hs he)
  let z := tripleCode m (s 0) (s 3) (s 4) hc4
  have hc4' : column m (s 4)=column m (s 1)+column m (s 3) := by rw [← hc01];exact hc4
  let t := tripleCode m (s 1) (s 3) (s 4) hc4'
  have hwz : naturalWeight (z : Slots)=3 :=
    triple_weight _ _ _ (hneq 0 3 (by decide)) (hneq 0 4 (by decide)) (hneq 3 4 (by decide))
  have hwt : naturalWeight (t : Slots)=3 :=
    triple_weight _ _ _ (hneq 1 3 (by decide)) (hneq 1 4 (by decide)) (hneq 3 4 (by decide))
  have hz : z≠0 := by intro he;rw [he] at hwz;simp [naturalWeight] at hwz
  have ht : t≠0 := by intro he;rw [he] at hwt;simp [naturalWeight] at hwt
  have hlz := label_in_b3 m z hz hwz.le
  have hlt := label_in_b3 m t ht hwt.le
  have ho : labelWord m z ∉ linePlane := by
    intro hq
    have hzero := plane_image_zero m (s 0) (s 1) (s 2) (s 3)
      (hneq 0 1 (by decide)) (hneq 0 2 (by decide)) (hneq 1 2 (by decide))
      hc01 hc02 (hneq 3 0 (by decide)) (hneq 3 1 (by decide)) (hneq 3 2 (by decide)) _ hq
    rw [label_word_image] at hzero
    simp [z,tripleCode,triple,slotUnit,hneq 3 0 (by decide),hneq 3 4 (by decide)] at hzero
  have hc : z+t=pairCode m (s 0) (s 1) hc01 := Subtype.ext (triple_pair_difference _ _ _ _)
  have hd : xorWord (labelWord m z) (labelWord m t) ∈ uniqueLine := by
    rw [← label_word_add,hc]
    exact pair_label_on_line m (s 0) (s 1) (s 2)
      (hneq 0 1 (by decide)) (hneq 0 2 (by decide)) (hneq 1 2 (by decide)) hc01 hc02
  exact separated_b3 _ _ hlz hlt ho hd

#print axioms pair_label_on_line
#print axioms plane_image_zero
#print axioms triple_sum_unoccupied
end
end TanukiP62.ThirteenSyndrome
