import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Fast

namespace Sl3Rank.Sl3.FlagFour.Finite.Leaves
open Matrix Finset Bits Sl3Rank.AltThree Sl3Rank.AltThree.Superspaces
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

theorem vec_pack (n : ℕ) (g : ℕ → Bool) (i : Fin n) :
    vec n (packBits n g) i=(if g i.val then 1 else 0) := by
  simp [vec,bitF,testBit_packBits,i.isLt]

theorem packBound (n : ℕ) (g : ℕ → Bool) : packBits n g<2^n := by
  apply Nat.lt_pow_two_of_testBit
  intro i hi
  rw [testBit_packBits]
  simp [show ¬ i<n by omega]

def rowMask (ms : List ℕ) (j : Fin 9) : ℕ := packBits 9 fun t => (ms.getD t 0).testBit j.val

def freeMask (p : KernelCertificate) (s : ℕ) : ℕ :=
  packBits 3 fun k => s.testBit (p.free.getD k 0%9)

def reconstruction (p : KernelCertificate) (s : ℕ) : ℕ :=
  xorSel (freeMask p s) (fun k => p.basis.getD k 0) 3

def coefficientRow (q : ℕ) (j : Fin 3) : ℕ := packBits 3 fun k => q.testBit (3*j.val+k)
def coefficientColumn (p : KernelCertificate) (t : Fin 9) : ℕ :=
  packBits 3 fun k => (p.basis.getD k 0).testBit t.val

def candidateCode (p : KernelCertificate) (q : Fin 512) (t : Fin 9) : ℕ :=
  packBits 3 fun j => dotBool 3 (coefficientRow q.val (Fin.ofNat 3 j)) (coefficientColumn p t)

theorem rowMask_vec (ms : List ℕ) (j t : Fin 9) :
    vec 9 (rowMask ms j) t=vec 9 (ms.getD t.val 0) j := by
  rw [rowMask,vec_pack]
  rfl

theorem freeMask_vec (p : KernelCertificate) (s : ℕ) (k : Fin 3) :
    vec 3 (freeMask p s) k=vec 9 s (kernelFree p k) := by
  rw [freeMask,vec_pack]
  rfl

theorem reconstruction_vec (p : KernelCertificate) (s : ℕ) (t : Fin 9) :
    vec 9 (reconstruction p s) t=∑ k : Fin 3,vec 9 s (kernelFree p k)*kernelVector p k t := by
  unfold reconstruction
  change bitF (xorSel (freeMask p s) (fun k => p.basis.getD k 0) 3) t.val=_
  rw [bitF_xorSel]
  apply sum_congr rfl
  intro k _
  rw [show bitF (freeMask p s) k.val=vec 3 (freeMask p s) k from rfl,freeMask_vec]
  rfl

theorem candidateCode_vec (p : KernelCertificate) (q : Fin 512) (t : Fin 9) :
    vec 3 (candidateCode p q t)=kernelCandidate p q t := by
  funext j
  rw [candidateCode,vec_pack]
  have hj : Fin.ofNat 3 j.val=j := by fin_cases j <;> rfl
  rw [hj,dotBool_value]
  change (∑ k : Fin 3,vec 3 (coefficientRow q.val j) k*vec 3 (coefficientColumn p t) k)=_
  apply sum_congr rfl
  intro k _
  have hcol : vec 3 (coefficientColumn p t) k=kernelVector p k t := by
    rw [coefficientColumn,vec_pack]
    rfl
  have hrow : vec 3 (coefficientRow q.val j) k=vec 9 q.val (Fin.ofNat 9 (3*j.val+k.val)) := by
    rw [coefficientRow,vec_pack]
    fin_cases j <;> fin_cases k <;> rfl
  rw [hcol,hrow]

def KernelCertificate.fastGood (p : KernelCertificate) (ms : List ℕ) : Prop :=
  p.basis.length=3 ∧ p.free.length=3 ∧ p.duals.length=512 ∧
  (∀ s : Fin 512,(∀ j : Fin 9,dotBool 9 (rowMask ms j) s.val=false) → s.val=reconstruction p s.val) ∧
  ∀ q : Fin 512,
    let h := p.duals.getD q.val ⟨true,0,0⟩
    h.target∈altCodes ∧ dotBool 9 h.dual h.target=true ∧
    ∀ t : Fin 9,dotBool 9 h.dual
      (if h.ab then productCode (leftCode (ms.getD t.val 0)) (candidateCode p q t)
       else productCode (candidateCode p q t) (rightCode (ms.getD t.val 0)))=false
instance (p : KernelCertificate) (ms : List ℕ) : Decidable (p.fastGood ms) := by
  unfold KernelCertificate.fastGood;infer_instance

theorem KernelCertificate.fast_sound (p : KernelCertificate) (ms : List ℕ)
    (hcode : CodeCheck ms) (hp : p.fastGood ms) : p.good ms := by
  refine ⟨hp.1,hp.2.1,hp.2.2.1,?_,?_⟩
  · intro s hs t
    have hb (j : Fin 9) : dotBool 9 (rowMask ms j) s.val=false := by
      apply (dotBool_zero _ _ _).2
      change (∑ i : Fin 9,vec 9 (rowMask ms j) i*vec 9 s.val i)=0
      simpa only [rowMask_vec] using hs j
    have he := hp.2.2.2.1 s hb
    exact (congrArg (fun z => vec 9 z t) he).trans (reconstruction_vec p s.val t)
  · intro q
    let h := p.duals.getD q.val ⟨true,0,0⟩
    have hh := hp.2.2.2.2 q
    refine ⟨hh.1,(dotBool_one _ _ _).1 hh.2.1,?_⟩
    intro t
    have ht := hcode.2 t
    have hbnd : candidateCode p q t<8 := packBound _ _
    have hleft := product_code_checked ⟨leftCode (ms.getD t.val 0),ht.2.1⟩ ⟨candidateCode p q t,hbnd⟩
    have hright := product_code_checked ⟨candidateCode p q t,hbnd⟩ ⟨rightCode (ms.getD t.val 0),ht.2.2.2.1⟩
    have hz := (dotBool_zero _ _ _).1 (hh.2.2 t)
    change vec 9 h.dual ⬝ᵥ vec 9
      (if h.ab then productCode (leftCode (ms.getD t.val 0)) (candidateCode p q t)
       else productCode (candidateCode p q t) (rightCode (ms.getD t.val 0)))=0 at hz
    cases hab : h.ab
    · simpa only [hab,Bool.false_eq_true,ite_false,hright,candidateCode_vec,right,h] using hz
    · simpa only [hab,ite_true,hleft,candidateCode_vec,left,h] using hz


def Certificate.fastGood (p : Certificate) (ms : List ℕ) : Prop := CodeCheck ms ∧
  match p with
  | .point p => p.fastGood ms
  | .kernel p => p.fastGood ms
instance (p : Certificate) (ms : List ℕ) : Decidable (p.fastGood ms) := by
  unfold Certificate.fastGood;cases p <;> infer_instance

theorem Certificate.fast_sound (p : Certificate) (ms : List ℕ) (h : p.fastGood ms) : p.good ms := by
  refine ⟨codeCheck_sound ms h.1,?_⟩
  cases p with
  | point p => exact p.fast_sound ms h.2
  | kernel p => exact p.fast_sound ms h.1 h.2

end Sl3Rank.Sl3.FlagFour.Finite.Leaves
#print axioms Sl3Rank.Sl3.FlagFour.Finite.Leaves.KernelCertificate.fast_sound
