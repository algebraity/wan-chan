import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin

namespace TanukiC62.HyperplaneProfiles

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option synthInstance.maxSize 100000

theorem finite_profile : ∀ (n1 n2 n3 : Fin 3) (n4 n5 n6 n7 : Fin 2),
  let n0 : Nat := 0;
  let n1 : Nat := n1.val; let n2 : Nat := n2.val; let n3 : Nat := n3.val;
  let n4 : Nat := n4.val; let n5 : Nat := n5.val; let n6 : Nat := n6.val; let n7 : Nat := n7.val;
n0+n1+n2+n3+n4+n5+n6+n7 ≤ 7 →
4 ≤ n1+n3+n5+n7 →
4 ≤ n2+n3+n6+n7 →
4 ≤ n1+n2+n5+n6 →
2 ≤ n4+n5+n6+n7 →
4 ≤ n1+n3+n4+n6 →
4 ≤ n2+n3+n4+n5 →
4 ≤ n1+n2+n4+n7 →
    (n0 = 0 ∧ n1 = 2 ∧ n2 = 1 ∧ n3 = 2 ∧ n4 = 0 ∧ n5 = 1 ∧ n6 = 0 ∧ n7 = 1) ∨
    (n0 = 0 ∧ n1 = 1 ∧ n2 = 2 ∧ n3 = 2 ∧ n4 = 0 ∧ n5 = 0 ∧ n6 = 1 ∧ n7 = 1) ∨
    (n0 = 0 ∧ n1 = 2 ∧ n2 = 2 ∧ n3 = 1 ∧ n4 = 0 ∧ n5 = 1 ∧ n6 = 1 ∧ n7 = 0) ∨
    (n0 = 0 ∧ n1 = 1 ∧ n2 = 1 ∧ n3 = 1 ∧ n4 = 1 ∧ n5 = 1 ∧ n6 = 1 ∧ n7 = 1) ∨
    (n0 = 0 ∧ n1 = 2 ∧ n2 = 1 ∧ n3 = 2 ∧ n4 = 1 ∧ n5 = 0 ∧ n6 = 1 ∧ n7 = 0) ∨
    (n0 = 0 ∧ n1 = 1 ∧ n2 = 2 ∧ n3 = 2 ∧ n4 = 1 ∧ n5 = 1 ∧ n6 = 0 ∧ n7 = 0) ∨
    (n0 = 0 ∧ n1 = 2 ∧ n2 = 2 ∧ n3 = 1 ∧ n4 = 1 ∧ n5 = 0 ∧ n6 = 0 ∧ n7 = 1) := by decide

theorem profile_arith (n0 n1 n2 n3 n4 n5 n6 n7 : Nat)
    (hs : n0+n1+n2+n3+n4+n5+n6+n7 ≤ 7)
    (h1 : 4 ≤ n1+n3+n5+n7)
    (h2 : 4 ≤ n2+n3+n6+n7)
    (h3 : 4 ≤ n1+n2+n5+n6)
    (h4 : 2 ≤ n4+n5+n6+n7)
    (h5 : 4 ≤ n1+n3+n4+n6)
    (h6 : 4 ≤ n2+n3+n4+n5)
    (h7 : 4 ≤ n1+n2+n4+n7) :
    (n0 = 0 ∧ n1 = 2 ∧ n2 = 1 ∧ n3 = 2 ∧ n4 = 0 ∧ n5 = 1 ∧ n6 = 0 ∧ n7 = 1) ∨
    (n0 = 0 ∧ n1 = 1 ∧ n2 = 2 ∧ n3 = 2 ∧ n4 = 0 ∧ n5 = 0 ∧ n6 = 1 ∧ n7 = 1) ∨
    (n0 = 0 ∧ n1 = 2 ∧ n2 = 2 ∧ n3 = 1 ∧ n4 = 0 ∧ n5 = 1 ∧ n6 = 1 ∧ n7 = 0) ∨
    (n0 = 0 ∧ n1 = 1 ∧ n2 = 1 ∧ n3 = 1 ∧ n4 = 1 ∧ n5 = 1 ∧ n6 = 1 ∧ n7 = 1) ∨
    (n0 = 0 ∧ n1 = 2 ∧ n2 = 1 ∧ n3 = 2 ∧ n4 = 1 ∧ n5 = 0 ∧ n6 = 1 ∧ n7 = 0) ∨
    (n0 = 0 ∧ n1 = 1 ∧ n2 = 2 ∧ n3 = 2 ∧ n4 = 1 ∧ n5 = 1 ∧ n6 = 0 ∧ n7 = 0) ∨
    (n0 = 0 ∧ n1 = 2 ∧ n2 = 2 ∧ n3 = 1 ∧ n4 = 1 ∧ n5 = 0 ∧ n6 = 0 ∧ n7 = 1) := by
  have hn0 : n0 = 0 := by omega
  have hn1 : n1 < 3 := by omega
  have hn2 : n2 < 3 := by omega
  have hn3 : n3 < 3 := by omega
  have hn4 : n4 < 2 := by omega
  have hn5 : n5 < 2 := by omega
  have hn6 : n6 < 2 := by omega
  have hn7 : n7 < 2 := by omega
  subst n0
  exact finite_profile ⟨n1, hn1⟩ ⟨n2, hn2⟩ ⟨n3, hn3⟩ ⟨n4, hn4⟩ ⟨n5, hn5⟩ ⟨n6, hn6⟩ ⟨n7, hn7⟩ hs h1 h2 h3 h4 h5 h6 h7

end TanukiC62.HyperplaneProfiles

namespace TanukiC62.HyperplaneProfiles
abbrev Param := Fin 8

def dot (a h : Param) : Nat :=
 ((a.val%2)*(h.val%2) + (a.val/2%2)*(h.val/2%2) + (a.val/4%2)*(h.val/4%2))%2

def rho : Param → Nat := ![0,4,4,4,2,4,4,4]

def canonical : Fin 7 → List Param :=
 ![[1,1,2,3,3,5,7], [1,2,2,3,3,6,7], [1,1,2,2,3,5,6],
   [1,2,3,4,5,6,7], [1,1,2,3,3,4,6], [1,2,2,3,3,4,5], [1,1,2,2,3,4,7]]

def weight (fs : List Param) (a : Param) : Nat := (fs.map (dot a)).sum

theorem weighted_counts (fs : List Param) (f : Param → Nat) :
    (∑ h, fs.count h * f h) = (fs.map f).sum := by
  induction fs with
  | nil => simp
  | cons h fs ih =>
    simp_rw [List.count_cons, Nat.add_mul]
    rw [Finset.sum_add_distrib, ih]
    simp [ite_mul, Nat.add_comm]

theorem sum_counts (fs : List Param) : (∑ h, fs.count h) = fs.length := by
  induction fs with
  | nil => simp
  | cons h fs ih =>
    simp_rw [List.count_cons]
    rw [Finset.sum_add_distrib, ih]
    simp [Nat.add_comm]

theorem classified_counts (n : Param → Nat)
    (hs : (∑ h, n h) ≤ 7)
    (hlow : ∀ a, rho a ≤ ∑ h, n h * dot a h) :
    ∃ k : Fin 7, ∀ h, n h = (canonical k).count h := by
  have hs' : n 0+n 1+n 2+n 3+n 4+n 5+n 6+n 7 ≤ 7 := by
    simpa [Fin.sum_univ_succ, Nat.add_assoc] using hs
  have h1 := hlow 1
  have h2 := hlow 2
  have h3 := hlow 3
  have h4 := hlow 4
  have h5 := hlow 5
  have h6 := hlow 6
  have h7 := hlow 7
  simp [rho, dot, Fin.sum_univ_succ, Nat.add_assoc] at h1 h2 h3 h4 h5 h6 h7
  have hp := profile_arith (n 0) (n 1) (n 2) (n 3) (n 4) (n 5) (n 6) (n 7)
    hs' (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  rcases hp with hp | hp | hp | hp | hp | hp | hp
  · refine ⟨0, ?_⟩
    intro h
    fin_cases h <;> simp_all [canonical]
  · refine ⟨1, ?_⟩
    intro h
    fin_cases h <;> simp_all [canonical]
  · refine ⟨2, ?_⟩
    intro h
    fin_cases h <;> simp_all [canonical]
  · refine ⟨3, ?_⟩
    intro h
    fin_cases h <;> simp_all [canonical]
  · refine ⟨4, ?_⟩
    intro h
    fin_cases h <;> simp_all [canonical]
  · refine ⟨5, ?_⟩
    intro h
    fin_cases h <;> simp_all [canonical]
  · refine ⟨6, ?_⟩
    intro h
    fin_cases h <;> simp_all [canonical]

theorem forms_perm_canonical (fs : List Param) (hlen : fs.length ≤ 7)
    (hlow : ∀ a, rho a ≤ weight fs a) :
    ∃ k : Fin 7, fs.Perm (canonical k) := by
  have hs : (∑ h, fs.count h) ≤ 7 := by rw [sum_counts]; exact hlen
  have hh : ∀ a, rho a ≤ ∑ h, fs.count h * dot a h := by
    intro a
    rw [weighted_counts]
    exact hlow a
  obtain ⟨k, hk⟩ := classified_counts (fun h => fs.count h) hs hh
  exact ⟨k, List.perm_iff_count.mpr hk⟩

#print axioms profile_arith
#print axioms forms_perm_canonical
end TanukiC62.HyperplaneProfiles
