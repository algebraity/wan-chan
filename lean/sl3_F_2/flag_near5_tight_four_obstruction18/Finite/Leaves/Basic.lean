import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.SelectionCover

namespace Sl3Rank.Sl3.FlagFour.Finite.Leaves
open Matrix Finset Bits Sl3Rank.AltThree
set_option maxRecDepth 100000
set_option maxHeartbeats 3000000

/-- Nonzero rows and the union of rows recover the two binary factors. -/
def leftCode (m : ℕ) : ℕ :=
  (if m%8=0 then 0 else 1)+(if m/8%8=0 then 0 else 2)+(if m/64%8=0 then 0 else 4)
def rightCode (m : ℕ) : ℕ := m%8 ||| m/8%8 ||| m/64%8

def left (ms : List ℕ) (t : Fin 9) : V3 := vec 3 (leftCode (ms.getD t.val 0))
def right (ms : List ℕ) (t : Fin 9) : V3 := vec 3 (rightCode (ms.getD t.val 0))

def codeValid (ms : List ℕ) : Prop := ms.length=9 ∧ ∀ t : Fin 9,
  left ms t≠0 ∧ right ms t≠0 ∧ productVector (left ms t) (right ms t)=vec 9 (ms.getD t.val 0)
instance (ms : List ℕ) : Decidable (codeValid ms) := by unfold codeValid;infer_instance

def smallWeight (f : Fin 9 → V3) (q : ℕ) : ℕ :=
  (univ.filter fun t => f t ⬝ᵥ vec 3 q=1).card

def contribution (l q : ℕ) (bit : Bool) : ℕ :=
  if vec 3 l ⬝ᵥ vec 3 q+(if bit then 1 else 0)=1 then 5 else 0

def rankFloor (q : ℕ) (bit : Bool) : ℕ :=
  (if bit then [4,4,6,6,6,6,4] else [4,4,6,4,4,4,6]).getD (q-1) 0

def PairedFloors (f : Fin 9 → V3) : Prop := ∃ l : Fin 8,∀ q : ℕ,0<q → q<8 →
  ∀ bit : Bool,rankFloor q bit≤smallWeight f q+contribution l.val q bit

structure PointHint where
  q : ℕ
  bit : Bool
structure PointCertificate where
  first : Bool
  hints : List PointHint

def PointCertificate.good (p : PointCertificate) (ms : List ℕ) : Prop :=
  p.hints.length=8 ∧ ∀ l : Fin 8,
    let h := p.hints.getD l.val ⟨0,false⟩
    0<h.q ∧ h.q<8 ∧
    smallWeight (if p.first then left ms else right ms) h.q+contribution l.val h.q h.bit<rankFloor h.q h.bit
instance (p : PointCertificate) (ms : List ℕ) : Decidable (p.good ms) := by
  unfold PointCertificate.good;infer_instance

structure DualHint where
  ab : Bool
  target : ℕ
  dual : ℕ
structure KernelCertificate where
  basis : List ℕ
  free : List ℕ
  duals : List DualHint

def kernelFree (p : KernelCertificate) (i : Fin 3) : Fin 9 := Fin.ofNat 9 (p.free.getD i.val 0)
def kernelVector (p : KernelCertificate) (i : Fin 3) : V9 := vec 9 (p.basis.getD i.val 0)
def kernelCandidate (p : KernelCertificate) (q : Fin 512) (t : Fin 9) : V3 := fun j =>
  ∑ k : Fin 3,vec 9 q.val (Fin.ofNat 9 (3*j.val+k.val))*kernelVector p k t

def KernelCertificate.good (p : KernelCertificate) (ms : List ℕ) : Prop :=
  p.basis.length=3 ∧ p.free.length=3 ∧ p.duals.length=512 ∧
  (∀ s : Fin 512,
    (∀ j : Fin 9,∑ t : Fin 9,vec 9 (ms.getD t.val 0) j*vec 9 s.val t=0) →
    ∀ t : Fin 9,vec 9 s.val t=∑ k : Fin 3,vec 9 s.val (kernelFree p k)*kernelVector p k t) ∧
  ∀ q : Fin 512,
    let h := p.duals.getD q.val ⟨true,0,0⟩
    h.target∈altCodes ∧ vec 9 h.dual ⬝ᵥ vec 9 h.target=1 ∧
    ∀ t : Fin 9,vec 9 h.dual ⬝ᵥ
      (if h.ab then productVector (left ms t) (kernelCandidate p q t)
       else productVector (kernelCandidate p q t) (right ms t))=0
instance (p : KernelCertificate) (ms : List ℕ) : Decidable (p.good ms) := by
  unfold KernelCertificate.good;infer_instance

inductive Certificate where
  | point : PointCertificate → Certificate
  | kernel : KernelCertificate → Certificate

def Certificate.good (p : Certificate) (ms : List ℕ) : Prop := codeValid ms ∧
  match p with
  | .point p => p.good ms
  | .kernel p => p.good ms
instance (p : Certificate) (ms : List ℕ) : Decidable (p.good ms) := by
  unfold Certificate.good;cases p <;> infer_instance

end Sl3Rank.Sl3.FlagFour.Finite.Leaves
