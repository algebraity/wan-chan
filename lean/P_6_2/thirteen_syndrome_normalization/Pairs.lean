import P_6_2.thirteen_syndrome_normalization.Model

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0

def slotUnit (i : Fin 13) : Slots := Pi.single i 1
def pair (i j : Fin 13) : Slots := slotUnit i+slotUnit j
def column (m : Model) (i : Fin 13) : Syndrome := m.syndrome (slotUnit i)

private theorem twice_zero (a : F2) : a+a=0 := by revert a;decide +kernel

private theorem vector_twice_zero {n : Nat} (x : Fin n → F2) : x+x=0 := by
  funext i
  exact twice_zero (x i)

theorem pair_support (i j : Fin 13) (hij : i≠j) :
    (Finset.univ.filter (fun s => pair i j s≠0))={i,j} := by
  classical
  ext s
  by_cases hi : s=i
  · subst s
    simp [pair,slotUnit,Pi.single_apply,hij]
  · by_cases hj : s=j
    · subst s
      simp [pair,slotUnit,Pi.single_apply,hij.symm]
    · simp [pair,slotUnit,Pi.single_apply,hi,hj]

theorem pair_weight (i j : Fin 13) (hij : i≠j) : naturalWeight (pair i j)=2 := by
  rw [naturalWeight,pair_support i j hij,Finset.card_pair hij]

theorem pair_nonzero (i j : Fin 13) (hij : i≠j) : pair i j≠0 := by
  intro h
  have hh := congrFun h i
  simp [pair,slotUnit,Pi.single_apply,hij] at hh

theorem pair_common_distinct (i j k : Fin 13) (hij : i≠j) (hjk : j≠k) : pair i j≠pair i k := by
  intro h
  have hh := congrFun h j
  simp [pair,slotUnit,Pi.single_apply,hij.symm,hjk] at hh

theorem pair_relation (i j k : Fin 13) : pair i j+pair i k=pair j k := by
  calc
    _ = (slotUnit i+slotUnit i)+(slotUnit j+slotUnit k) := by unfold pair;abel
    _ = _ := by rw [vector_twice_zero,zero_add];rfl

theorem pair_kernel (m : Model) (i j : Fin 13) (h : column m i=column m j) : pair i j ∈ m.syndrome.ker := by
  rw [LinearMap.mem_ker]
  change m.syndrome (slotUnit i+slotUnit j)=0
  rw [map_add]
  change column m i+column m j=0
  rw [h]
  exact vector_twice_zero _

def pairCode (m : Model) (i j : Fin 13) (h : column m i=column m j) : m.syndrome.ker :=
  ⟨pair i j,pair_kernel m i j h⟩

theorem pair_code_nonzero (m : Model) (i j : Fin 13) (hij : i≠j)
    (h : column m i=column m j) : pairCode m i j h≠0 := by
  intro hz
  apply pair_nonzero i j hij
  exact congrArg Subtype.val hz

theorem pair_label_in_b2 (m : Model) (i j : Fin 13) (hij : i≠j)
    (h : column m i=column m j) : labelWord m (pairCode m i j h) ∈ b2 :=
  label_in_b2 m _ (pair_code_nonzero m i j hij h) (by rw [show ((pairCode m i j h : m.syndrome.ker) : Slots)=pair i j from rfl,pair_weight i j hij])

theorem pair_code_relation (m : Model) (i j k : Fin 13)
    (hij : column m i=column m j) (hik : column m i=column m k) :
    pairCode m i j hij+pairCode m i k hik=pairCode m j k (hij.symm.trans hik) :=
  Subtype.ext (pair_relation i j k)

def pairLine (m : Model) : Finset Slots := uniqueLine.image (fun q => m.phi (decodeWord q))

/-- Every three-position syndrome class has the same authenticated line
of labels, with its original actual pair words. -/
theorem triple_pair_line (m : Model) (i j k : Fin 13)
    (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (hcij : column m i=column m j) (hcik : column m i=column m k) :
    ({pair i j,pair i k,pair j k} : Finset Slots)=pairLine m := by
  classical
  let z := pairCode m i j hcij
  let t := pairCode m i k hcik
  let u := pairCode m j k (hcij.symm.trans hcik)
  have haz : labelWord m z ∈ b2 := pair_label_in_b2 m i j hij hcij
  have hat : labelWord m t ∈ b2 := pair_label_in_b2 m i k hik hcik
  have hau : labelWord m u ∈ b2 := pair_label_in_b2 m j k hjk _
  have hzt : z≠t := by
    intro h
    exact pair_common_distinct i j k hij hjk (congrArg Subtype.val h)
  have hab : labelWord m z≠labelWord m t := by
    intro h
    exact hzt (label_word_injective m h)
  have hsum : xorWord (labelWord m z) (labelWord m t)=labelWord m u := by
    rw [← label_word_add,pair_code_relation]
  have hl := unique_line _ _ haz hat hab (hsum.symm ▸ hau)
  have hm := congrArg (Finset.image (fun q => m.phi (decodeWord q))) hl
  rw [hsum] at hm
  simpa only [Finset.image_insert,Finset.image_singleton,label_word_image,z,t,u,pairCode,pairLine] using hm

/-- Outside its three positions, every actual pair on the common line is zero. -/
theorem triple_line_zero (m : Model) (i j k s : Fin 13)
    (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (hcij : column m i=column m j) (hcik : column m i=column m k)
    (hsi : s≠i) (hsj : s≠j) (hsk : s≠k) (z : Slots) (hz : z ∈ pairLine m) : z s=0 := by
  rw [← triple_pair_line m i j k hij hik hjk hcij hcik] at hz
  simp only [Finset.mem_insert,Finset.mem_singleton] at hz
  rcases hz with rfl|rfl|rfl <;> simp [pair,slotUnit,Pi.single_apply,hsi,hsj,hsk]

/-- Four equal nonzero-syndrome columns are impossible; the proof uses only
actual pair supports and the unique checked B2 line. -/
theorem no_four_equal_columns (m : Model) (i j k l : Fin 13)
    (hij : i≠j) (hik : i≠k) (hil : i≠l) (hjk : j≠k) (hjl : j≠l) (hkl : k≠l)
    (hcij : column m i=column m j) (hcik : column m i=column m k)
    (hcil : column m i=column m l) : False := by
  have hline := triple_pair_line m i j l hij hil hjl hcij hcil
  have hp : pair i l ∈ pairLine m := by rw [← hline];simp
  have hz := triple_line_zero m i j k l hij hik hjk hcij hcik hil.symm hjl.symm hkl.symm _ hp
  simpa [pair,slotUnit,Pi.single_apply,hil.symm] using hz

#print axioms pair_support
#print axioms pair_weight
#print axioms pair_kernel
#print axioms pair_label_in_b2
#print axioms triple_pair_line
#print axioms triple_line_zero
#print axioms no_four_equal_columns
end
end TanukiP62.ThirteenSyndrome
