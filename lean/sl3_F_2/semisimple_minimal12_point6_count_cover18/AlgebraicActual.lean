import sl3_F_2.semisimple_minimal12_point6_count_cover18.OriginalRawCases
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.MinorChains
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.LinearTargetsCompatible

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

/-- Checked algebraic target contradictions apply to the full original raw
factors; only the exact literal profile/basis/target matches remain explicit. -/
theorem linear_target_actual_original_raw_impossible
    (s : LinearTargetLeaf) (hg : s.good)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hp : s.profiles=canonicalProfile i)
    (hleft : s.left=canonicalLayoutLeft i a c)
    (hright : s.right=canonicalLayoutRight i a c)
    (htarget : s.target=canonicalTargetCode)
    (hc : CanonicalOriginalRawCase D e i a c) : False := by
  apply s.ordinary_impossible hg (fun t => D.a (e t)) (fun t => D.c (e t))
  · rw [hp,htarget]
    exact hc.2.2.2.2.2
  · rw [hleft]
    exact hc.2.2.1
  · rw [hright]
    exact hc.2.2.2.1

/-- Checked algebraic target contradictions apply to the full original raw
factors; only the exact literal profile/basis/target matches remain explicit. -/
theorem one_round_minor_target_actual_original_raw_impossible
    (s : OriginalMinorTarget) (hg : s.good)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hp : s.profiles=canonicalProfile i)
    (hleft : s.left=canonicalLayoutLeft i a c)
    (hright : s.right=canonicalLayoutRight i a c)
    (htarget : s.target=canonicalTargetCode)
    (hc : CanonicalOriginalRawCase D e i a c) : False := by
  apply s.ordinary_impossible hg (fun t => D.a (e t)) (fun t => D.c (e t))
  · rw [hp,htarget]
    exact hc.2.2.2.2.2
  · rw [hleft]
    exact hc.2.2.1
  · rw [hright]
    exact hc.2.2.2.1

/-- Checked algebraic target contradictions apply to the full original raw
factors; only the exact literal profile/basis/target matches remain explicit. -/
theorem multi_round_minor_target_actual_original_raw_impossible
    (s : OriginalMinorChainTarget) (hg : s.good)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hp : s.profiles=canonicalProfile i)
    (hleft : s.left=canonicalLayoutLeft i a c)
    (hright : s.right=canonicalLayoutRight i a c)
    (htarget : s.target=canonicalTargetCode)
    (hc : CanonicalOriginalRawCase D e i a c) : False := by
  apply s.ordinary_impossible hg (fun t => D.a (e t)) (fun t => D.c (e t))
  · rw [hp,htarget]
    exact hc.2.2.2.2.2
  · rw [hleft]
    exact hc.2.2.1
  · rw [hright]
    exact hc.2.2.2.1

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.linear_target_actual_original_raw_impossible
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.one_round_minor_target_actual_original_raw_impossible
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.multi_round_minor_target_actual_original_raw_impossible
