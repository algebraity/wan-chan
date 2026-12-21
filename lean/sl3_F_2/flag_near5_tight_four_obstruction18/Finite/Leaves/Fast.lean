import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Basic

namespace Sl3Rank.Sl3.FlagFour.Finite.Leaves
open Matrix Finset Bits Sl3Rank.AltThree Sl3Rank.AltThree.Superspaces
set_option maxRecDepth 100000
set_option maxHeartbeats 3000000

/-- A Boolean dot product implemented by verified binary XOR selection. -/
def dotBool (n a b : ℕ) : Bool := (xorSel a (fun i => if b.testBit i then 1 else 0) n).testBit 0

theorem dotBool_value (n a b : ℕ) :
    (if dotBool n a b then (1 : F2) else 0)=vec n a ⬝ᵥ vec n b := by
  have h := bitF_xorSel a (fun i => if b.testBit i then 1 else 0) 0 n
  change bitF (xorSel a (fun i => if b.testBit i then 1 else 0) n) 0=_ at h
  change bitF (xorSel a (fun i => if b.testBit i then 1 else 0) n) 0=_
  rw [h]
  apply sum_congr rfl
  intro i _
  change bitF a i.val*bitF (if b.testBit i.val then 1 else 0) 0=bitF a i.val*bitF b i.val
  cases hh : b.testBit i.val <;> simp [hh,bitF]

theorem dotBool_zero (n a b : ℕ) : dotBool n a b=false ↔ vec n a ⬝ᵥ vec n b=0 := by
  rw [← dotBool_value]
  cases dotBool n a b <;> decide

theorem dotBool_one (n a b : ℕ) : dotBool n a b=true ↔ vec n a ⬝ᵥ vec n b=1 := by
  rw [← dotBool_value]
  cases dotBool n a b <;> decide

def weightCode (f : Fin 9 → ℕ) (q : ℕ) : ℕ := (univ.filter fun t => dotBool 3 (f t) q).card

theorem weightCode_eq (f : Fin 9 → ℕ) (q : ℕ) :
    weightCode f q=smallWeight (fun t => vec 3 (f t)) q := by
  unfold weightCode smallWeight
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and]
  exact dotBool_one 3 (f t) q

def contributionCode (l q : ℕ) (bit : Bool) : ℕ := if Bool.xor (dotBool 3 l q) bit then 5 else 0

theorem contributionCode_eq (l q : ℕ) (bit : Bool) : contributionCode l q bit=contribution l q bit := by
  unfold contributionCode contribution
  rw [← dotBool_value]
  cases dotBool 3 l q <;> cases bit <;> decide

def CodeCheck (ms : List ℕ) : Prop := ms.length=9 ∧ ∀ t : Fin 9,
  0<leftCode (ms.getD t.val 0) ∧ leftCode (ms.getD t.val 0)<8 ∧
  0<rightCode (ms.getD t.val 0) ∧ rightCode (ms.getD t.val 0)<8 ∧
  productCode (leftCode (ms.getD t.val 0)) (rightCode (ms.getD t.val 0))=ms.getD t.val 0
instance (ms : List ℕ) : Decidable (CodeCheck ms) := by unfold CodeCheck;infer_instance

theorem nonzero3_checked : ∀ a : Fin 8,0<a.val → vec 3 a.val≠0 := by decide +kernel

theorem codeCheck_sound (ms : List ℕ) (h : CodeCheck ms) : codeValid ms := by
  refine ⟨h.1,?_⟩
  intro t
  have ht := h.2 t
  refine ⟨nonzero3_checked ⟨_,ht.2.1⟩ ht.1,nonzero3_checked ⟨_,ht.2.2.2.1⟩ ht.2.2.1,?_⟩
  have hc := product_code_checked ⟨_,ht.2.1⟩ ⟨_,ht.2.2.2.1⟩
  change vec 9 (productCode _ _)=productVector (left ms t) (right ms t) at hc
  rw [ht.2.2.2.2] at hc
  exact hc.symm

def PointCertificate.fastGood (p : PointCertificate) (ms : List ℕ) : Prop :=
  p.hints.length=8 ∧ ∀ l : Fin 8,
    let h := p.hints.getD l.val ⟨0,false⟩
    0<h.q ∧ h.q<8 ∧
    weightCode (fun t => (if p.first then leftCode else rightCode) (ms.getD t.val 0)) h.q+
      contributionCode l.val h.q h.bit<rankFloor h.q h.bit
instance (p : PointCertificate) (ms : List ℕ) : Decidable (p.fastGood ms) := by
  unfold PointCertificate.fastGood;infer_instance

theorem PointCertificate.fast_sound (p : PointCertificate) (ms : List ℕ) (h : p.fastGood ms) : p.good ms := by
  refine ⟨h.1,?_⟩
  intro l
  have hh := h.2 l
  refine ⟨hh.1,hh.2.1,?_⟩
  have hw : weightCode (fun t => (if p.first then leftCode else rightCode) (ms.getD t.val 0))
      (p.hints.getD l.val ⟨0,false⟩).q =
      smallWeight (if p.first then left ms else right ms) (p.hints.getD l.val ⟨0,false⟩).q := by
    cases p.first <;> exact weightCode_eq _ _
  have hbad := hh.2.2
  rw [hw,contributionCode_eq] at hbad
  exact hbad

end Sl3Rank.Sl3.FlagFour.Finite.Leaves
#print axioms Sl3Rank.Sl3.FlagFour.Finite.Leaves.PointCertificate.fast_sound
