import sl3_F_2.flag_near5_exclusion18.AffineTerms

namespace Sl3Rank.BinaryMinor
open Bits Matrix Finset CodeTightDomains
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- An auditable necessary-direction affine/minor leaf. The source coefficient
rows and right-hand sides are kept explicit rather than trusted as an RREF. -/
structure CoefficientLeaf where
  dimension : ℕ
  free : ℕ
  rows : List ℕ
  rhs : List ℕ
  freeAt : Fin free → Fin dimension
  readoutMasks : Fin 4 → ℕ
  formMasks : Fin 4 → ℕ
  references : Fin 4 → List ℕ

def CoefficientLeaf.term (d : CoefficientLeaf) (i : Fin 4) : Terms d.free :=
  affineTerms (bitF (d.formMasks i) 0) (vec d.free (d.formMasks i >>> 1))

def CoefficientLeaf.good (d : CoefficientLeaf) : Prop :=
  (∀ i,∀ j∈d.references i,j<196) ∧
  (∀ i,vec d.dimension (xorRows d.rows (d.references i))=
      vec d.dimension (d.readoutMasks i)+freeCoefficients d.freeAt (vec d.free (d.formMasks i >>> 1)) ∧
    bitF (xorRows d.rhs (d.references i)) 0=bitF (d.formMasks i) 0) ∧
  normalize (minor (d.term 0) (d.term 1) (d.term 2) (d.term 3))={∅}

instance (d : CoefficientLeaf) : Decidable d.good := by unfold CoefficientLeaf.good;infer_instance

theorem CoefficientLeaf.recovery (d : CoefficientLeaf) (hd : d.good) (v : Fin d.dimension → F2)
    (h : ∀ j,j<196 → rowEquation v (d.rows.getD j 0) (d.rhs.getD j 0)) (i : Fin 4) :
    vec d.dimension (d.readoutMasks i) ⬝ᵥ v=evaluate (d.term i) (fun j => v (d.freeAt j)) := by
  have hc := hd.2.1 i
  exact affine_readout v d.rows d.rhs (d.references i) _ d.freeAt _ _ hc.1 hc.2
    (fun j hj => h j (hd.1 i j hj))

/-- Soundness assumes only the original source equations and one necessary
rank-one minor. Every actual solution supplies its own free coordinates. -/
theorem CoefficientLeaf.impossible (d : CoefficientLeaf) (hd : d.good) (v : Fin d.dimension → F2)
    (h : ∀ j,j<196 → rowEquation v (d.rows.getD j 0) (d.rhs.getD j 0))
    (hm : (vec d.dimension (d.readoutMasks 0) ⬝ᵥ v)*(vec d.dimension (d.readoutMasks 3) ⬝ᵥ v)+
      (vec d.dimension (d.readoutMasks 1) ⬝ᵥ v)*(vec d.dimension (d.readoutMasks 2) ⬝ᵥ v)=0) : False := by
  have hs := d.recovery hd v h
  rw [hs 0,hs 1,hs 2,hs 3,← evaluate_minor] at hm
  have hn := congrArg (fun p : Normal d.free => normalEvaluate p (fun j => v (d.freeAt j))) hd.2.2
  rw [normalize_evaluate] at hn
  have hone : normalEvaluate ({∅} : Normal d.free) (fun j => v (d.freeAt j))=1 := by
    simp [normalEvaluate,monomial]
  rw [hone,hm] at hn
  exact zero_ne_one hn

end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.CoefficientLeaf.impossible
