import Sl3Rank.PencilWeights
import Sl3Rank.Floor8
import sl3_F_2.tensor_cnf_tau.Main
import sl3_F_2.multiset_floor_chain.SpanChecks

namespace Sl3Rank.Sat.SharedCounters
open Sl3Rank.Sl3 Sl3Rank.PC Sl3Rank.Bits

structure PencilRec where
  x : ℕ
  y : ℕ
  z : ℕ
  bound : ℕ
  witness : ℕ
  deriving DecidableEq

def PencilRec.orbit (p : PencilRec) := pencilOrbits.getD (p.witness/336) (0,0,0,0)
def PencilRec.aut (p : PencilRec) := autImgs.getD (p.witness%336) []

def PencilRec.geometryOK (p : PencilRec) : Bool := decide
  (p.witness/336 < pencilOrbits.length ∧ p.witness%336 < autImgs.length ∧
   p.bound = p.orbit.2.2.1 ∧
   [p.x,p.y,p.z].Perm [applyAut p.aut p.orbit.1,applyAut p.aut p.orbit.2.1,
     applyAut p.aut p.orbit.1 ^^^ applyAut p.aut p.orbit.2.1] ∧
   0 < p.x ∧ p.x < 256 ∧ 0 < p.y ∧ p.y < 256 ∧ 0 < p.z ∧ p.z < 256 ∧
   spanEqOK [p.x,p.y] [applyAut p.aut p.orbit.1,applyAut p.aut p.orbit.2.1] = true ∧
   p.z = p.x ^^^ p.y)

theorem spanL_pair_eq_plane (a b : ℕ) : spanL 8 [a,b] = plane (vec 8 a) (vec 8 b) := by
  unfold spanL plane
  congr 1
  ext v
  simp

theorem PencilRec.plane_bound (p : PencilRec) (hp : p.geometryOK = true) :
    p.bound ≤ tau.rrank (plane (vec 8 p.x) (vec 8 p.y)) ⊤ ⊤ := by
  have hf := of_decide_eq_true hp
  obtain ⟨hi,hj,hb,hperm,hx0,hx,hy0,hy,hz0,hz,hsp,hxor⟩ := hf
  have he : p.orbit ∈ pencilOrbits := getD_mem_of_lt _ hi
  have ha : p.aut ∈ autImgs := getD_mem_of_lt _ hj
  have h := Sl3Rank.Sl3.plane_bound he ha
  have hs := spanL_eq_of_span_check _ _ hsp
  rw [spanL_pair_eq_plane,spanL_pair_eq_plane] at hs
  rw [← hs] at h
  rwa [← hb] at h

def rawWeight {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (m : Fin 3)
    (x : ℕ) : ℕ := if m = 0 then D.wt1 (vec 8 x) else if m = 1 then D.wt2 (vec 8 x)
  else D.wt3 (vec 8 x)

/-- The existing orbit bound applies to each checked sorted plane record, in
every raw trace factor mode and at every decomposition length. -/
theorem PencilRec.threshold_sound {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (m : Fin 3) (p : PencilRec) (hp : p.geometryOK = true)
    (fl : ℕ → ℕ) (j0 j1 j2 : ℕ)
    (hj : fl p.x+fl p.y+fl p.z+(j0+j1+j2)+1 = 2*p.bound) :
    fl p.x+j0+1 ≤ rawWeight D m p.x ∨ fl p.y+j1+1 ≤ rawWeight D m p.y ∨
      fl p.z+j2+1 ≤ rawWeight D m p.z := by
  classical
  have hf := of_decide_eq_true hp
  let E := D.map (1 : Matrix (Fin 8) (Fin 8) F2) (1 : Matrix (Fin 8) (Fin 8) F2) G
  have hE : E.eval = T := by rw [Decomp.eval_map,hD,← T_eq_map]
  have hweight : ∀ x, cwWt E m (vec 8 x) = rawWeight D m x := by
    intro x
    fin_cases m <;> simp [E,cwWt,rawWeight,Decomp.wt1,Decomp.wt2,Decomp.wt3,Decomp.map,
      G_dot,G_mul_G]
  have he : p.orbit ∈ pencilOrbits := getD_mem_of_lt _ hf.1
  have ha : p.aut ∈ autImgs := getD_mem_of_lt _ hf.2.1
  have h := pencil_weights17_sound E hE m he ha p.x p.y p.z hf.2.2.2.1 fl j0 j1 j2
    (by rw [← hf.2.2.1];exact hj)
  simpa only [hweight] using h

end Sl3Rank.Sat.SharedCounters
#print axioms Sl3Rank.Sat.SharedCounters.PencilRec.threshold_sound
