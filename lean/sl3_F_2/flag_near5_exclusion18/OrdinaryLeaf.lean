import sl3_F_2.flag_near5_exclusion18.OrdinarySource
import sl3_F_2.flag_near5_exclusion18.CoefficientLeaf
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits CodeTightDomains
set_option maxHeartbeats 4000000

structure OrdinaryLeafWitness (d : CoefficientLeaf) where
  generators : Fin d.dimension → SourceGenerator
  minorSlot : Fin 13
  minorRows : Fin 2 → Fin 7
  minorCols : Fin 2 → Fin 7

def OrdinaryLeafWitness.cover {d : CoefficientLeaf} (s : OrdinaryLeafWitness d)
    (U V : Fin 13 → List ℕ) : Prop :=
  ∀ t : Fin 13,((U t).all (fun u => (V t).all (fun v =>
    decide (∃ p,(s.generators p).slot=t ∧ (s.generators p).left=u ∧ (s.generators p).right=v))))=true

def OrdinaryLeafWitness.rowsGood {d : CoefficientLeaf} (s : OrdinaryLeafWitness d)
    (q : Fin 13 → Fin 4 → F2) (T : Tensor3 (Fin 4) (Fin 7) (Fin 7)) : Prop :=
  ∀ k : Fin 4,∀ i j : Fin 7,
    (∀ p,bitF (d.rows.getD (49*k.val+7*i.val+j.val) 0) p.val=
      q (s.generators p).slot k*(vec 7 (s.generators p).left i*vec 7 (s.generators p).right j)) ∧
    bitF (d.rhs.getD (49*k.val+7*i.val+j.val) 0) 0=T k i j

def OrdinaryLeafWitness.readoutsGood {d : CoefficientLeaf} (s : OrdinaryLeafWitness d) : Prop :=
  ∀ r : Fin 4,∀ p,bitF (d.readoutMasks r) p.val=
    if (s.generators p).slot=s.minorSlot then
      vec 7 (s.generators p).left (s.minorRows ⟨r.val/2,by omega⟩)*
      vec 7 (s.generators p).right (s.minorCols ⟨r.val%2,by omega⟩) else 0

def OrdinaryLeafWitness.good {d : CoefficientLeaf} (s : OrdinaryLeafWitness d)
    (U V : Fin 13 → List ℕ) (q : Fin 13 → Fin 4 → F2)
    (T : Tensor3 (Fin 4) (Fin 7) (Fin 7)) : Prop :=
  s.cover U V ∧ s.rowsGood q T ∧ s.readoutsGood
instance instDecidableOrdinaryLeafGood {d : CoefficientLeaf} (s : OrdinaryLeafWitness d)
    (U V : Fin 13 → List ℕ) (q : Fin 13 → Fin 4 → F2)
    (T : Tensor3 (Fin 4) (Fin 7) (Fin 7)) : Decidable (s.good U V q T) := by
  unfold OrdinaryLeafWitness.good OrdinaryLeafWitness.cover
    OrdinaryLeafWitness.rowsGood OrdinaryLeafWitness.readoutsGood
  infer_instance

/-- Instantiation of a certified coefficient/minor leaf on ordinary factors.
Every source variable is derived from a full domain expansion of those factors. -/
theorem OrdinaryLeafWitness.actual_impossible {d : CoefficientLeaf}
    (s : OrdinaryLeafWitness d) (hd : d.good)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
    (q : Fin 13 → Fin 4 → F2) (hq : E.a=q)
    (T : Tensor3 (Fin 4) (Fin 7) (Fin 7)) (he : E.eval=T)
    (U V : Fin 13 → List ℕ)
    (hu : ∀ t,E.b t∈spanL 7 (U t)) (hv : ∀ t,E.c t∈spanL 7 (V t))
    (hcover : s.cover U V) (hrows : s.rowsGood q T) (hreadouts : s.readoutsGood) : False := by
  obtain ⟨w,hw⟩ := actual_source_coefficients E U V s.generators hu hv (by
    intro t u hu v hv
    exact of_decide_eq_true (List.all_eq_true.1 (List.all_eq_true.1 (hcover t) u hu) v hv))
  have hs : ∀ r,r<196 → rowEquation w (d.rows.getD r 0) (d.rhs.getD r 0) := by
    intro r hr
    let k : Fin 4 := ⟨r/49,by omega⟩
    let i : Fin 7 := ⟨(r%49)/7,by omega⟩
    let j : Fin 7 := ⟨(r%49)%7,by omega⟩
    have hi : 49*k.val+7*i.val+j.val=r := by dsimp [k,i,j];omega
    have hh := source_row_from_generators E s.generators w hw q hq T he
      (d.rows.getD r 0) (d.rhs.getD r 0) k i j
    apply hh
    · simpa only [hi] using (hrows k i j).1
    · simpa only [hi] using (hrows k i j).2
  have hr (r : Fin 4) : vec d.dimension (d.readoutMasks r) ⬝ᵥ w=
      E.b s.minorSlot (s.minorRows ⟨r.val/2,by omega⟩)*
      E.c s.minorSlot (s.minorCols ⟨r.val%2,by omega⟩) :=
    source_readout_from_generators E s.generators w hw _ _ _ _ (hreadouts r)
  apply d.impossible hd w hs
  rw [hr 0,hr 1,hr 2,hr 3]
  have heq : (E.b s.minorSlot (s.minorRows 0)*E.c s.minorSlot (s.minorCols 0))*
      (E.b s.minorSlot (s.minorRows 1)*E.c s.minorSlot (s.minorCols 1))=
      (E.b s.minorSlot (s.minorRows 0)*E.c s.minorSlot (s.minorCols 1))*
      (E.b s.minorSlot (s.minorRows 1)*E.c s.minorSlot (s.minorCols 0)) := by ring
  change (E.b s.minorSlot (s.minorRows 0)*E.c s.minorSlot (s.minorCols 0))*
      (E.b s.minorSlot (s.minorRows 1)*E.c s.minorSlot (s.minorCols 1))+
      (E.b s.minorSlot (s.minorRows 0)*E.c s.minorSlot (s.minorCols 1))*
      (E.b s.minorSlot (s.minorRows 1)*E.c s.minorSlot (s.minorCols 0))=0
  rw [heq,F2.add_self]
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.OrdinaryLeafWitness.actual_impossible
