import P_6_2.thirteen_syndrome_normalization.Occupied

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0

private theorem twice_zero (a : F2) : a+a=0 := by revert a;decide +kernel
private theorem vector_twice_zero {n : Nat} (x : Fin n → F2) : x+x=0 := by
  funext i
  exact twice_zero (x i)

def triple (i j k : Fin 13) : Slots := slotUnit i+slotUnit j+slotUnit k

theorem triple_support (i j k : Fin 13) (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    (Finset.univ.filter (fun s => triple i j k s≠0))={i,j,k} := by
  classical
  ext s
  by_cases hi : s=i
  · subst s;simp [triple,slotUnit,Pi.single_apply,hij,hik]
  · by_cases hj : s=j
    · subst s;simp [triple,slotUnit,Pi.single_apply,hij.symm,hjk]
    · by_cases hk : s=k
      · subst s;simp [triple,slotUnit,Pi.single_apply,hik.symm,hjk.symm]
      · simp [triple,slotUnit,Pi.single_apply,hi,hj,hk]

theorem triple_weight (i j k : Fin 13) (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    naturalWeight (triple i j k)=3 := by
  rw [naturalWeight,triple_support i j k hij hik hjk]
  simp [hij,hik,hjk]

theorem triple_kernel (m : Model) (i j k : Fin 13)
    (h : column m k=column m i+column m j) : triple i j k ∈ m.syndrome.ker := by
  rw [LinearMap.mem_ker]
  change m.syndrome (slotUnit i+slotUnit j+slotUnit k)=0
  simp only [map_add]
  change column m i+column m j+column m k=0
  rw [h]
  exact vector_twice_zero _

def tripleCode (m : Model) (i j k : Fin 13) (h : column m k=column m i+column m j) : m.syndrome.ker :=
  ⟨triple i j k,triple_kernel m i j k h⟩

theorem triple_flip_first (i j k l : Fin 13) : triple i k l+pair i j=triple j k l := by
  calc
    _ = (slotUnit i+slotUnit i)+(slotUnit j+slotUnit k+slotUnit l) := by unfold triple pair;abel
    _ = _ := by rw [vector_twice_zero,zero_add];rfl

theorem triple_flip_second (i j k l : Fin 13) : triple i j l+pair j k=triple i k l := by
  calc
    _ = (slotUnit j+slotUnit j)+(slotUnit i+slotUnit k+slotUnit l) := by unfold triple pair;abel
    _ = _ := by rw [vector_twice_zero,zero_add];rfl

/-- Two disjoint repeated classes and an occupied sum class would supply
four forbidden actual weight-three words in one B2-direction coset. -/
theorem heavy_sum_unoccupied (m : Model) (s : Fin 5 → Fin 13) (hs : Function.Injective s)
    (hc01 : column m (s 0)=column m (s 1))
    (hc23 : column m (s 2)=column m (s 3))
    (hc4 : column m (s 4)=column m (s 0)+column m (s 2)) : False := by
  classical
  have hneq (a b : Fin 5) (h : a≠b) : s a≠s b := by intro he;exact h (hs he)
  let z := tripleCode m (s 0) (s 2) (s 4) hc4
  let a := pairCode m (s 0) (s 1) hc01
  let b := pairCode m (s 2) (s 3) hc23
  have ha : a≠0 := pair_code_nonzero m _ _ (hneq 0 1 (by decide)) hc01
  have hb : b≠0 := pair_code_nonzero m _ _ (hneq 2 3 (by decide)) hc23
  have hab : a≠b := by
    intro he
    have hh := congrFun (congrArg Subtype.val he) (s 0)
    simp [a,b,pairCode,pair,slotUnit,hneq 0 1 (by decide),hneq 0 2 (by decide),hneq 0 3 (by decide)] at hh
  apply no_affine_four_low_three m z a b ha hb hab
    (by exact (pair_weight _ _ (hneq 0 1 (by decide))).le)
    (by exact (pair_weight _ _ (hneq 2 3 (by decide))).le)
  intro c hc
  have hw : naturalWeight (c : Slots)=3 := by
    simp only [Finset.mem_insert,Finset.mem_singleton] at hc
    rcases hc with rfl|rfl|rfl|rfl
    · exact triple_weight _ _ _ (hneq 0 2 (by decide)) (hneq 0 4 (by decide)) (hneq 2 4 (by decide))
    · change naturalWeight (triple (s 0) (s 2) (s 4)+pair (s 0) (s 1))=3
      rw [triple_flip_first]
      exact triple_weight _ _ _ (hneq 1 2 (by decide)) (hneq 1 4 (by decide)) (hneq 2 4 (by decide))
    · change naturalWeight (triple (s 0) (s 2) (s 4)+pair (s 2) (s 3))=3
      rw [triple_flip_second]
      exact triple_weight _ _ _ (hneq 0 3 (by decide)) (hneq 0 4 (by decide)) (hneq 3 4 (by decide))
    · change naturalWeight (triple (s 0) (s 2) (s 4)+pair (s 0) (s 1)+pair (s 2) (s 3))=3
      rw [triple_flip_first,triple_flip_second]
      exact triple_weight _ _ _ (hneq 1 3 (by decide)) (hneq 1 4 (by decide)) (hneq 3 4 (by decide))
  constructor
  · intro hz
    have he := congrArg Subtype.val hz
    rw [he] at hw
    simp [naturalWeight] at hw
  · exact hw.le

#print axioms triple_support
#print axioms triple_weight
#print axioms triple_kernel
#print axioms heavy_sum_unoccupied
end
end TanukiP62.ThirteenSyndrome
