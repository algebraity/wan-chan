import T_7_2.odd_output_rank_10.RankTight
import T_7_2.odd_output_rank_10.Profiles

open scoped BigOperators Matrix
namespace TanukiT72.OddOutputRankTen
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def pureSum {S : Type*} [Fintype S] (u v : S → Input) (w : S → Output) :
    Matrix (Fin 6) (Fin 6) F2 := fun i j =>
  ∑ s : S, if word (w s)=4 then u s i * v s (reverse j) else 0
theorem pure_rank_le {S : Type*} [Fintype S] (u v : S → Input) (w : S → Output) :
    (pureSum u v w).rank ≤ counts w 4 := by
  classical
  let A := {s : S // word (w s)=4}
  let B : Matrix (Fin 6) A F2 := fun i s => u s.val i
  let C : Matrix A (Fin 6) F2 := fun s j => v s.val (reverse j)
  have hf : pureSum u v w=B*C := by
    ext i j
    simp only [pureSum,Matrix.mul_apply]
    rw [← Finset.sum_filter,← Finset.sum_subtype_eq_sum_filter]
    simp [B,C,A]
  rw [hf]
  exact (Matrix.rank_mul_le_left B C).trans (Matrix.rank_le_card_width B)

def forcedIndices : Fin 4 → Fin 6 := ![0,1,4,5]
def forcedMinor (x : Fin 4 → F2) : Matrix (Fin 4) (Fin 4) F2 :=
  ![![1,0,x 0,x 1],![0,1,x 2,x 3],![0,0,1,0],![0,0,0,1]]
theorem forced_inverse : ∀ x : Fin 4 → F2, forcedMinor x * forcedMinor x=1 := by decide +kernel
theorem forced_rank (P : Matrix (Fin 6) (Fin 6) F2)
    (hc : ∀ i j : Fin 6, j.val < 2 → P i j=(1 : Matrix (Fin 6) (Fin 6) F2) i j)
    (hr : ∀ i j : Fin 6, 4 ≤ i.val → P i j=(1 : Matrix (Fin 6) (Fin 6) F2) i j) :
    4 ≤ P.rank := by
  let x : Fin 4 → F2 := ![P 0 4,P 0 5,P 1 4,P 1 5]
  have hm : P.submatrix forcedIndices forcedIndices=forcedMinor x := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.submatrix,forcedIndices,forcedMinor,x,Matrix.one_apply,hc,hr]
  apply ResidualContraction.minor_rank_lower P forcedIndices forcedIndices (forcedMinor x)
  rw [hm]
  exact forced_inverse x

theorem op_sum {S : Type*} [Fintype S] (q : Fin 7)
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w) (i j : Fin 6) :
    op q i j=∑ s : S, if eval q (w s)=1 then u s i*v s (reverse j) else 0 := by
  classical
  rw [active_factorization q u v w h,Matrix.mul_apply]
  rw [← Finset.sum_filter,← Finset.sum_subtype_eq_sum_filter]
  simp [columns,rows,Active]
theorem flag_word (q : Fin 7) (c : Output) : flag q (word c)=true ↔ eval q c=1 := by
  simp [flag,word_correct]
theorem pure_identity_flag (c : Output) (hc : word c=4) : eval 3 c=1 := by
  apply (flag_word 3 c).mp
  rw [hc]
  decide

theorem three_case_impossible {S : Type*} [Fintype S]
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w)
    (hn : ∀ s, w s≠0) (ht : ThreeCase (counts w)) : False := by
  classical
  obtain ⟨hthree,q₁,q₂,hq₁,hq₂,ht₁,ht₂,hcover⟩ := ht
  have ht₁' : Fintype.card (Active q₁ w)=AlternatingOutputCoupling.sliceBound q₁ :=
    (active_weight w q₁).trans ht₁
  have ht₂' : Fintype.card (Active q₂ w)=AlternatingOutputCoupling.sliceBound q₂ :=
    (active_weight w q₂).trans ht₂
  have hnonpure (s : S) (hs : word (w s)≠4) :
      (∀ i : Fin 6, 4 ≤ i.val → u s i=0) ∧
      (∀ j : Fin 6, j.val < 2 → v s (reverse j)=0) := by
    have hz : word (w s)≠0 := by
      intro hz
      exact hn s ((word_zero_iff (w s)).mp hz)
    rcases hcover (word (w s)) hz hs with ha|ha
    · exact nonunit_constituent q₁ u v w h hq₁ ht₁' ⟨s,(flag_word q₁ (w s)).mp ha⟩
    · exact nonunit_constituent q₂ u v w h hq₂ ht₂' ⟨s,(flag_word q₂ (w s)).mp ha⟩
  have heq (i j : Fin 6) (hij : 4 ≤ i.val ∨ j.val < 2) :
      pureSum u v w i j=(1 : Matrix (Fin 6) (Fin 6) F2) i j := by
    have hid : op 3=(1 : Matrix (Fin 6) (Fin 6) F2) := by decide +kernel
    rw [← hid,op_sum 3 u v w h]
    unfold pureSum
    apply Finset.sum_congr rfl
    intro s _
    by_cases hs : word (w s)=4
    · simp [hs,pure_identity_flag (w s) hs]
    · obtain ⟨hu,hv⟩ := hnonpure s hs
      rcases hij with hi|hj
      · simp [hs,hu i hi]
      · simp [hs,hv j hj]
  have hl := forced_rank (pureSum u v w) (fun i j hj => heq i j (Or.inr hj))
    (fun i j hi => heq i j (Or.inl hi))
  have hu := pure_rank_le u v w
  omega

theorem four_case_impossible {S : Type*} [Fintype S]
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w)
    (ht : FourCase (counts w)) : False := by
  classical
  obtain ⟨_,hzero,hcover⟩ := ht
  have h0 : Fintype.card (Active 0 w)=2 := (active_weight w 0).trans hzero
  have hn : Nonempty (Active 0 w) := Fintype.card_pos_iff.mp (by omega)
  obtain ⟨s⟩ := hn
  obtain ⟨q,hq,hqweight,hflag⟩ := hcover (word (w s.val)) ((flag_word 0 (w s.val)).mpr s.property)
  have hqcard : Fintype.card (Active q w)=6 := (active_weight w q).trans hqweight
  exact rank_tight_incompatible q u v w h hq h0 hqcard s.val s.property
    ((flag_word q (w s.val)).mp hflag)

theorem nonzero_formula_lower {S : Type*} [Fintype S]
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w)
    (hn : ∀ s, w s≠0) : 10 ≤ Fintype.card S := by
  by_contra hl
  have ht : (∑ z : Fin 8, counts w z)≤9 := by rw [counts_sum]; omega
  have hr : ∀ q, AlternatingOutputCoupling.sliceBound q ≤ weight (counts w) q := by
    intro q
    rw [← active_weight]
    exact active_lower q u v w h
  have hp := profiles_complete (counts w) (counts_zero w hn) ht hr
  rcases profiles_structure (counts w) hp with hthree|hfour
  · exact three_case_impossible u v w h hn hthree
  · exact four_case_impossible u v w h hfour

def Nonzero {S : Type*} (w : S → Output) := {s : S // w s≠0}
noncomputable instance nonzeroFintype {S : Type*} [Fintype S] (w : S → Output) :
    Fintype (Nonzero w) := by
  classical
  unfold Nonzero
  infer_instance
theorem extract_nonzero {S : Type*} [Fintype S]
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w) :
    CoefficientExact (fun s : Nonzero w => u s.val) (fun s => v s.val) (fun s => w s.val) := by
  classical
  intro i j k
  rw [← h i j k]
  change (∑ s : {s : S // w s≠0}, u s.val i*v s.val j*w s.val k)=_
  have hf : (∑ s : {s : S // w s≠0}, u s.val i*v s.val j*w s.val k)=
      ∑ s ∈ (Finset.univ.filter (fun s : S => w s≠0)), u s i*v s j*w s k :=
    (Finset.sum_subtype (Finset.univ.filter (fun s : S => w s≠0)) (by simp)
      (fun s : S => u s i*v s j*w s k)).symm
  rw [hf]
  apply Finset.sum_subset (Finset.filter_subset _ _)
  intro s _ hs
  have hz : w s=0 := by simpa using hs
  simp [hz]
theorem standalone_support_lower {S : Type*} [Fintype S]
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w) :
    10 ≤ Fintype.card (Nonzero w) :=
  nonzero_formula_lower _ _ _ (extract_nonzero u v w h) (fun s => s.property)
theorem standalone_length_lower {r : Nat} (u v : Fin r → Input) (w : Fin r → Output)
    (h : CoefficientExact u v w) : 10 ≤ r := by
  have hs := standalone_support_lower u v w h
  have hu := Fintype.card_subtype_le (fun s : Fin r => w s≠0)
  simp only [Fintype.card_fin] at hu
  exact hs.trans hu

#print axioms forced_inverse
#print axioms three_case_impossible
#print axioms four_case_impossible
#print axioms nonzero_formula_lower
#print axioms extract_nonzero
#print axioms standalone_support_lower
#print axioms standalone_length_lower
end
end TanukiT72.OddOutputRankTen
