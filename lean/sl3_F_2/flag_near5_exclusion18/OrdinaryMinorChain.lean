import sl3_F_2.flag_near5_exclusion18.OrdinarySource
import sl3_F_2.flag_near5_exclusion18.SourceEquationChain
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits CodeTightDomains
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def GeneratorRowsGood {n : ℕ} (G : Fin n → SourceGenerator)
    (q : Fin 13 → Fin 4 → F2) (T : Tensor3 (Fin 4) (Fin 7) (Fin 7))
    (rows rhs : List ℕ) : Prop :=
  rows.length=196 ∧ rhs.length=196 ∧
  ∀ k : Fin 4,∀ i j : Fin 7,
    (∀ p,bitF (rows.getD (49*k.val+7*i.val+j.val) 0) p.val=
      q (G p).slot k*(vec 7 (G p).left i*vec 7 (G p).right j)) ∧
    bitF (rhs.getD (49*k.val+7*i.val+j.val) 0) 0=T k i j
instance instDecidableGeneratorRowsGood {n : ℕ} (G : Fin n → SourceGenerator)
    (q : Fin 13 → Fin 4 → F2) (T : Tensor3 (Fin 4) (Fin 7) (Fin 7))
    (rows rhs : List ℕ) : Decidable (GeneratorRowsGood G q T rows rhs) := by
  unfold GeneratorRowsGood
  infer_instance

theorem actual_original_source_holds {n : ℕ}
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (G : Fin n → SourceGenerator)
    (v : Fin n → F2)
    (hw : ∀ t i j,E.b t i*E.c t j=∑ p,v p*(G p).matrix t i j)
    (q : Fin 13 → Fin 4 → F2) (hq : E.a=q)
    (T : Tensor3 (Fin 4) (Fin 7) (Fin 7)) (he : E.eval=T)
    (rows rhs : List ℕ) (hg : GeneratorRowsGood G q T rows rhs) : SourceHolds v rows rhs := by
  intro r hr
  rw [hg.1] at hr
  let k : Fin 4 := ⟨r/49,by omega⟩
  let i : Fin 7 := ⟨(r%49)/7,by omega⟩
  let j : Fin 7 := ⟨(r%49)%7,by omega⟩
  have hi : 49*k.val+7*i.val+j.val=r := by dsimp [k,i,j];omega
  apply source_row_from_generators E G v hw q hq T he _ _ k i j
  · simpa only [hi] using (hg.2.2 k i j).1
  · simpa only [hi] using (hg.2.2 k i j).2

def minorRowIndex (m : SlotMinor) : Fin 4 → Fin 7 := ![m.row0,m.row0,m.row1,m.row1]
def minorColIndex (m : SlotMinor) : Fin 4 → Fin 7 := ![m.col0,m.col1,m.col0,m.col1]

def SourceMinorStep.matches {n : ℕ} (s : SourceMinorStep n) (G : Fin n → SourceGenerator)
    (labels : Fin s.count → SlotMinor) : Prop :=
  ∀ m r p,bitF (s.readouts m r).mask p.val=
    if (G p).slot=(labels m).term then
      vec 7 (G p).left (minorRowIndex (labels m) r)*
      vec 7 (G p).right (minorColIndex (labels m) r) else 0
instance instDecidableSourceMinorStepMatches {n : ℕ} (s : SourceMinorStep n)
    (G : Fin n → SourceGenerator) (labels : Fin s.count → SlotMinor) :
    Decidable (s.matches G labels) := by unfold SourceMinorStep.matches;infer_instance

/-- All minor premises of a source step come from the same ordinary factors,
with literal readout coverage checked in the original source-variable space. -/
theorem SourceMinorStep.ordinary_minors {n : ℕ} (s : SourceMinorStep n)
    (G : Fin n → SourceGenerator) (labels : Fin s.count → SlotMinor)
    (hg : s.matches G labels)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (v : Fin n → F2)
    (hw : ∀ t i j,E.b t i*E.c t j=∑ p,v p*(G p).matrix t i j) :
    ∀ m : Fin s.count,
      (vec n (s.readouts m 0).mask ⬝ᵥ v)*(vec n (s.readouts m 3).mask ⬝ᵥ v)+
      (vec n (s.readouts m 1).mask ⬝ᵥ v)*(vec n (s.readouts m 2).mask ⬝ᵥ v)=0 := by
  intro m
  have hr (r : Fin 4) : vec n (s.readouts m r).mask ⬝ᵥ v=
      E.b (labels m).term (minorRowIndex (labels m) r)*
      E.c (labels m).term (minorColIndex (labels m) r) :=
    source_readout_from_generators E G v hw _ _ _ _ (hg m r)
  rw [hr 0,hr 1,hr 2,hr 3]
  change (E.b (labels m).term (labels m).row0*E.c (labels m).term (labels m).col0)*
      (E.b (labels m).term (labels m).row1*E.c (labels m).term (labels m).col1)+
      (E.b (labels m).term (labels m).row0*E.c (labels m).term (labels m).col1)*
      (E.b (labels m).term (labels m).row1*E.c (labels m).term (labels m).col0)=0
  have he : (E.b (labels m).term (labels m).row0*E.c (labels m).term (labels m).col0)*
      (E.b (labels m).term (labels m).row1*E.c (labels m).term (labels m).col1)=
      (E.b (labels m).term (labels m).row0*E.c (labels m).term (labels m).col1)*
      (E.b (labels m).term (labels m).row1*E.c (labels m).term (labels m).col0) := by ring
  rw [he,F2.add_self]
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.actual_original_source_holds
#print axioms Sl3Rank.BinaryMinor.SourceMinorStep.ordinary_minors
