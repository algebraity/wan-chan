import sl3_F_2.flag_near5_exclusion18.CertificateRounds
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits CodeTightDomains
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

structure MinorReadout where
  mask : ℕ
  form : ℕ
  references : List ℕ

/-- One certified necessary linear consequence of ordinary slot minors.
All variables stay in the original source space; free coordinates are read
from the actual source vector, and earlier consequences may be appended. -/
structure SourceMinorStep (dimension : ℕ) where
  free : ℕ
  freeAt : Fin free → Fin dimension
  count : ℕ
  readouts : Fin count → Fin 4 → MinorReadout
  targetRow : ℕ
  targetRhs : ℕ
  targetForm : ℕ

def SourceMinorStep.term {n : ℕ} (s : SourceMinorStep n)
    (m : Fin s.count) (r : Fin 4) : Terms s.free :=
  affineTerms (bitF (s.readouts m r).form 0)
    (vec s.free ((s.readouts m r).form >>> 1))

def SourceMinorStep.polynomial {n : ℕ} (s : SourceMinorStep n) (i : ℕ) : Terms s.free :=
  if h : i<s.count then minor (s.term ⟨i,h⟩ 0) (s.term ⟨i,h⟩ 1)
    (s.term ⟨i,h⟩ 2) (s.term ⟨i,h⟩ 3) else []

def SourceMinorStep.targetTerm {n : ℕ} (s : SourceMinorStep n) : Terms s.free :=
  affineTerms (bitF s.targetForm 0) (vec s.free (s.targetForm >>> 1))

def SourceMinorStep.good {n : ℕ} (s : SourceMinorStep n) (rows rhs : List ℕ) : Prop :=
  (∀ m r,((s.readouts m r).references.all (fun j => decide (j<rows.length)))=true ∧
    vec n (xorRows rows (s.readouts m r).references)=vec n (s.readouts m r).mask+
      freeCoefficients s.freeAt (vec s.free ((s.readouts m r).form >>> 1)) ∧
    bitF (xorRows rhs (s.readouts m r).references) 0=bitF (s.readouts m r).form 0) ∧
  vec n s.targetRow=freeCoefficients s.freeAt (vec s.free (s.targetForm >>> 1)) ∧
  bitF s.targetRhs 0=bitF s.targetForm 0 ∧
  normalize (combine s.polynomial (List.range s.count))=normalize s.targetTerm

instance instDecidableSourceMinorStepGood {n : ℕ} (s : SourceMinorStep n) (rows rhs : List ℕ) :
    Decidable (s.good rows rhs) := by unfold SourceMinorStep.good;infer_instance

theorem SourceMinorStep.recovery {n : ℕ} (s : SourceMinorStep n) (rows rhs : List ℕ)
    (hg : s.good rows rhs) (v : Fin n → F2)
    (hsource : ∀ j,j<rows.length → rowEquation v (rows.getD j 0) (rhs.getD j 0))
    (m : Fin s.count) (r : Fin 4) :
    vec n (s.readouts m r).mask ⬝ᵥ v=evaluate (s.term m r) (fun j => v (s.freeAt j)) := by
  have h := hg.1 m r
  exact affine_readout v rows rhs (s.readouts m r).references _ s.freeAt _ _ h.2.1 h.2.2
    (fun j hj => hsource j (of_decide_eq_true (List.all_eq_true.1 h.1 j hj)))

/-- Exact source-XOR rows and normalized minor identities establish the next
necessary original-variable equation. No RREF completeness is assumed. -/
theorem SourceMinorStep.sound {n : ℕ} (s : SourceMinorStep n) (rows rhs : List ℕ)
    (hg : s.good rows rhs) (v : Fin n → F2)
    (hsource : ∀ j,j<rows.length → rowEquation v (rows.getD j 0) (rhs.getD j 0))
    (hminor : ∀ m : Fin s.count,
      (vec n (s.readouts m 0).mask ⬝ᵥ v)*(vec n (s.readouts m 3).mask ⬝ᵥ v)+
      (vec n (s.readouts m 1).mask ⬝ᵥ v)*(vec n (s.readouts m 2).mask ⬝ᵥ v)=0) :
    rowEquation v s.targetRow s.targetRhs := by
  have hc : evaluate s.targetTerm (fun j => v (s.freeAt j))=0 := by
    apply certificate s.polynomial (List.range s.count) s.targetTerm hg.2.2.2
    intro i hi
    have hlt := List.mem_range.1 hi
    rw [SourceMinorStep.polynomial,dif_pos hlt,evaluate_minor]
    have hr := s.recovery rows rhs hg v hsource ⟨i,hlt⟩
    rw [← hr 0,← hr 1,← hr 2,← hr 3]
    exact hminor ⟨i,hlt⟩
  have he := (affine_zero_iff (bitF s.targetForm 0)
    (vec s.free (s.targetForm >>> 1)) (fun j => v (s.freeAt j))).1 hc
  unfold rowEquation
  rw [hg.2.1,freeCoefficients_dot,hg.2.2.1]
  exact he
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.SourceMinorStep.sound
