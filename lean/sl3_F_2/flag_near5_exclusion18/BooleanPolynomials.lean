import Sl3Rank.Bits
import sl3_F_2.code19_tight_domain_obstruction18.Relations

namespace Sl3Rank.BinaryMinor
open Finset Matrix Bits
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

abbrev Monomial (n : ℕ) := Finset (Fin n)
abbrev Terms (n : ℕ) := List (Monomial n)
abbrev Normal (n : ℕ) := Finset (Monomial n)

def monomial {n : ℕ} (m : Monomial n) (v : Fin n → F2) : F2 := ∏ i∈m,v i

def evaluate {n : ℕ} : Terms n → (Fin n → F2) → F2
  | [],_ => 0
  | m::ms,v => monomial m v+evaluate ms v

def normalEvaluate {n : ℕ} (p : Normal n) (v : Fin n → F2) : F2 := ∑ m∈p,monomial m v

def toggle {n : ℕ} (p : Normal n) (m : Monomial n) : Normal n :=
  if m∈p then p.erase m else insert m p

def normalize {n : ℕ} : Terms n → Normal n
  | [] => ∅
  | m::ms => toggle (normalize ms) m

/-- Binary variables are idempotent, so repeated factors become set union.
This lemma states the exact F2 scope of the square reduction. -/
theorem monomial_union {n : ℕ} (s t : Monomial n) (v : Fin n → F2) :
    monomial (s∪t) v=monomial s v*monomial t v := by
  classical
  by_cases hs : ∃ i∈s,v i=0
  · obtain ⟨i,hi,hz⟩ := hs
    have h1 : monomial s v=0 := by apply Finset.prod_eq_zero hi;exact hz
    have h2 : monomial (s∪t) v=0 := by apply Finset.prod_eq_zero (mem_union_left t hi);exact hz
    rw [h1,h2,zero_mul]
  · by_cases ht : ∃ i∈t,v i=0
    · obtain ⟨i,hi,hz⟩ := ht
      have h1 : monomial t v=0 := by apply Finset.prod_eq_zero hi;exact hz
      have h2 : monomial (s∪t) v=0 := by apply Finset.prod_eq_zero (mem_union_right s hi);exact hz
      rw [h1,h2,mul_zero]
    · have one : ∀ a : F2,a≠0 → a=1 := by decide +kernel
      have h1 : monomial s v=1 := by
        apply Finset.prod_eq_one
        intro i hi
        exact one _ (fun hz => hs ⟨i,hi,hz⟩)
      have h2 : monomial t v=1 := by
        apply Finset.prod_eq_one
        intro i hi
        exact one _ (fun hz => ht ⟨i,hi,hz⟩)
      have h3 : monomial (s∪t) v=1 := by
        apply Finset.prod_eq_one
        intro i hi
        rcases mem_union.1 hi with hi | hi
        · exact one _ (fun hz => hs ⟨i,hi,hz⟩)
        · exact one _ (fun hz => ht ⟨i,hi,hz⟩)
      rw [h1,h2,h3,one_mul]

theorem normalEvaluate_toggle {n : ℕ} (p : Normal n) (m : Monomial n) (v : Fin n → F2) :
    normalEvaluate (toggle p m) v=normalEvaluate p v+monomial m v := by
  classical
  unfold toggle normalEvaluate
  by_cases hm : m∈p
  · rw [if_pos hm,← Finset.sum_erase_add p (fun m => monomial m v) hm]
    rw [add_assoc,F2.add_self,add_zero]
  · rw [if_neg hm,sum_insert hm]
    exact add_comm _ _

/-- A finite static normalization equality is a sound polynomial identity. -/
theorem normalize_evaluate {n : ℕ} (p : Terms n) (v : Fin n → F2) :
    normalEvaluate (normalize p) v=evaluate p v := by
  induction p with
  | nil => simp [normalize,normalEvaluate,evaluate]
  | cons m ms ih => rw [normalize,normalEvaluate_toggle,ih,evaluate,add_comm]

theorem evaluate_append {n : ℕ} (p q : Terms n) (v : Fin n → F2) :
    evaluate (p++q) v=evaluate p v+evaluate q v := by
  induction p with
  | nil => simp [evaluate]
  | cons m ms ih => simp only [List.cons_append,evaluate,ih,add_assoc]

def multiply {n : ℕ} (p q : Terms n) : Terms n := p.flatMap fun s => q.map fun t => s∪t

theorem evaluate_union_map {n : ℕ} (s : Monomial n) (q : Terms n) (v : Fin n → F2) :
    evaluate (q.map fun t => s∪t) v=monomial s v*evaluate q v := by
  induction q with
  | nil => simp [evaluate]
  | cons t ts ih => simp only [List.map_cons,evaluate,monomial_union,ih,mul_add]

theorem evaluate_multiply {n : ℕ} (p q : Terms n) (v : Fin n → F2) :
    evaluate (multiply p q) v=evaluate p v*evaluate q v := by
  induction p with
  | nil => simp [multiply,evaluate]
  | cons s ss ih =>
    simp only [multiply,List.flatMap_cons,evaluate_append,evaluate_union_map,evaluate,add_mul] at *
    rw [ih]

def minor {n : ℕ} (a b c d : Terms n) : Terms n := multiply a d++multiply b c

theorem evaluate_minor {n : ℕ} (a b c d : Terms n) (v : Fin n → F2) :
    evaluate (minor a b c d) v=evaluate a v*evaluate d v+evaluate b v*evaluate c v := by
  rw [minor,evaluate_append,evaluate_multiply,evaluate_multiply]

/-- Every 2x2 minor of an ordinary rank-one slot matrix vanishes. -/
theorem rank_one_minor {n : ℕ} (a b c d : Terms n) (v : Fin n → F2)
    (x y u w : F2) (ha : evaluate a v=x*u) (hb : evaluate b v=x*w)
    (hc : evaluate c v=y*u) (hd : evaluate d v=y*w) : evaluate (minor a b c d) v=0 := by
  rw [evaluate_minor,ha,hb,hc,hd]
  have hsame : x*u*(y*w)=x*w*(y*u) := by ring
  rw [hsame,F2.add_self]

def combine {n : ℕ} (rows : ℕ → Terms n) (refs : List ℕ) : Terms n := refs.flatMap rows

theorem combine_zero {n : ℕ} (rows : ℕ → Terms n) (refs : List ℕ) (v : Fin n → F2)
    (h : ∀ i∈refs,evaluate (rows i) v=0) : evaluate (combine rows refs) v=0 := by
  induction refs with
  | nil => rfl
  | cons i is ih =>
    rw [combine,List.flatMap_cons,evaluate_append,h i (by simp)]
    simpa only [combine,zero_add] using ih (fun j hj => h j (List.mem_cons_of_mem _ hj))

/-- A checker only needs exact coefficient equality, never Gaussian
completeness or a decision over every free assignment. -/
theorem certificate {n : ℕ} (rows : ℕ → Terms n) (refs : List ℕ) (target : Terms n)
    (hcheck : normalize (combine rows refs)=normalize target) (v : Fin n → F2)
    (h : ∀ i∈refs,evaluate (rows i) v=0) : evaluate target v=0 := by
  have hc := congrArg (fun p : Normal n => normalEvaluate p v) hcheck
  rw [normalize_evaluate,normalize_evaluate,combine_zero rows refs v h] at hc
  exact hc.symm

theorem contradiction_certificate {n : ℕ} (rows : ℕ → Terms n) (refs : List ℕ)
    (hcheck : normalize (combine rows refs)={∅}) (v : Fin n → F2)
    (h : ∀ i∈refs,evaluate (rows i) v=0) : False := by
  have hh := certificate rows refs [∅] (by simpa [normalize,toggle] using hcheck) v h
  have hone : evaluate ([∅] : Terms n) v=1 := by simp [evaluate,monomial]
  rw [hone] at hh
  exact one_ne_zero hh

end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.certificate
#print axioms Sl3Rank.BinaryMinor.contradiction_certificate
