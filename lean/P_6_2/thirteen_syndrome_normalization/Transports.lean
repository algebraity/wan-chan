import P_6_2.thirteen_syndrome_normalization.PrescribedBasis

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0

theorem rebase_kernel (m : Model) (T : Syndrome ≃ₗ[F2] Syndrome) :
    (T.toLinearMap.comp m.syndrome).ker=m.syndrome.ker := by
  ext z
  simp only [LinearMap.mem_ker,LinearMap.comp_apply]
  constructor
  · intro hz
    exact T.injective (hz.trans (map_zero T).symm)
  · intro hz
    rw [hz,map_zero]

/-- An actual invertible syndrome coordinate change leaves the original
thirteen-slot code and every labelled lower inequality unchanged. -/
def rebase (m : Model) (T : Syndrome ≃ₗ[F2] Syndrome) : Model where
  phi := m.phi
  syndrome := T.toLinearMap.comp m.syndrome
  phi_injective := m.phi_injective
  kernel_range := (rebase_kernel m T).trans m.kernel_range
  full_lower := m.full_lower

theorem column_rebase (m : Model) (T : Syndrome ≃ₗ[F2] Syndrome) (i : Fin 13) :
    column (rebase m T) i=T (column m i) := rfl

theorem positions_rebase (m : Model) (T : Syndrome ≃ₗ[F2] Syndrome) (p : Syndrome) :
    positions (rebase m T) (T p)=positions m p := by
  classical
  ext i
  simp only [mem_positions,column_rebase,T.injective.eq_iff]

theorem occupied_rebase (m : Model) (T : Syndrome ≃ₗ[F2] Syndrome) :
    occupied (rebase m T)=(occupied m).image T := by
  classical
  ext p
  simp only [mem_occupied,Finset.mem_image]
  constructor
  · rintro ⟨i,hi⟩
    exact ⟨column m i,⟨i,rfl⟩,hi⟩
  · rintro ⟨q,⟨i,hi⟩,he⟩
    exact ⟨i,(congrArg T hi).trans he⟩

theorem heavy_rebase (m : Model) (T : Syndrome ≃ₗ[F2] Syndrome) :
    heavy (rebase m T)=(heavy m).image T := by
  classical
  ext p
  constructor
  · intro hp
    let q := T.symm p
    have he : T q=p := T.apply_symm_apply p
    have hpos : positions (rebase m T) p=positions m q := by rw [← he,positions_rebase]
    have hc := ((mem_heavy _ _).mp hp).2
    rw [hpos] at hc
    have ho : q ∈ occupied m := by
      obtain ⟨i,hi⟩ := (mem_occupied _ _).mp ((mem_heavy _ _).mp hp).1
      apply (mem_occupied m q).mpr
      refine ⟨i,?_⟩
      apply T.injective
      exact hi.trans he.symm
    exact Finset.mem_image.mpr ⟨q,(mem_heavy m q).mpr ⟨ho,hc⟩,he⟩
  · intro hp
    obtain ⟨q,hq,rfl⟩ := Finset.mem_image.mp hp
    apply (mem_heavy _ _).mpr
    constructor
    · rw [occupied_rebase]
      exact Finset.mem_image.mpr ⟨q,((mem_heavy m q).mp hq).1,rfl⟩
    · rw [positions_rebase]
      exact ((mem_heavy m q).mp hq).2

def coordinateUnit (i : Fin 5) : Syndrome := Pi.single i 1

/-- Once a finite shape lies in the first r coordinate directions, a further
actual GL5 change fixes its entire heavy span and makes every complement
unit an occupied singleton. -/
theorem normalize_complement_units (m : Model) (r : Nat) (hr : r≤5)
    (ho : ∀ i : Fin r,coordinateUnit (initialIndex hr i) ∈ occupied m)
    (hh : (heavy m : Set Syndrome)⊆Submodule.span F2
      (Set.range (fun i : Fin r => coordinateUnit (initialIndex hr i)))) :
    ∃ T : Syndrome ≃ₗ[F2] Syndrome,
      (∀ p ∈ heavy m,T p=p) ∧
      (∀ j : Fin 5,r≤j.val → (positions (rebase m T) (coordinateUnit j)).card=1) := by
  classical
  let v : Fin r → Syndrome := fun i => coordinateUnit (initialIndex hr i)
  have hv : LinearIndependent F2 v := by
    have he : v=(fun i => Pi.basisFun F2 (Fin 5) (initialIndex hr i)) := by
      funext i
      exact (Pi.basisFun_apply F2 (Fin 5) (initialIndex hr i)).symm
    rw [he]
    exact (Pi.basisFun F2 (Fin 5)).linearIndependent.comp (initialIndex hr)
      (by intro i j h;apply Fin.ext;exact congrArg (fun x : Fin 5 => x.val) h)
  have hvocc : Set.range v⊆(occupied m : Set Syndrome) := by
    rintro p ⟨i,rfl⟩
    exact ho i
  obtain ⟨b,hb,hocc,hsing⟩ := prescribed_occupied_basis m r hr v hv hvocc hh
  let T : Syndrome ≃ₗ[F2] Syndrome := b.equivFun
  have hunit (j : Fin 5) : T (b j)=coordinateUnit j := by
    funext k
    change b.equivFun (b j) k=coordinateUnit j k
    rw [b.equivFun_self]
    simp [coordinateUnit,Pi.single_apply,eq_comm]
  have hfix (i : Fin r) : T (v i)=v i := by
    calc
      T (v i)=T (b (initialIndex hr i)) := congrArg T (hb i).symm
      _ = v i := hunit _
  refine ⟨T,?_,?_⟩
  · intro p hp
    apply LinearMap.eqOn_span (f := T.toLinearMap) (g := LinearMap.id)
      (s := Set.range v) _ (hh hp)
    rintro p ⟨i,rfl⟩
    exact hfix i
  · intro j hj
    rw [← hunit j,positions_rebase]
    exact hsing j hj

/-- Exact multiplicity equality supplies one common permutation of all
thirteen positions. It preserves repeated columns as well as singletons. -/
theorem permutation_of_multiplicities (h k : Fin 13 → Syndrome)
    (hc : ∀ p,(Finset.univ.filter (fun i => h i=p)).card=
      (Finset.univ.filter (fun i => k i=p)).card) :
    ∃ e : Equiv.Perm (Fin 13),∀ i,k (e i)=h i := by
  classical
  let fiber (p : Syndrome) : {i // h i=p} ≃ {i // k i=p} :=
    Fintype.equivOfCardEq (by rw [Fintype.card_subtype,Fintype.card_subtype];exact hc p)
  exact ⟨Equiv.ofFiberEquiv fiber,Equiv.ofFiberEquiv_map fiber⟩

#print axioms rebase_kernel
#print axioms positions_rebase
#print axioms heavy_rebase
#print axioms normalize_complement_units
#print axioms permutation_of_multiplicities
end
end TanukiP62.ThirteenSyndrome
