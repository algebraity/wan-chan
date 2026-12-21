import sl3_F_2.minimal_pair_products18.Basic
import sl3_F_2.minimal_factors18.Main

namespace Sl3Rank.Sl3.MinimalPairProducts
open Sat Sat.TC
set_option maxHeartbeats 1000000

theorem actual_pairs_ne (hmin : 18≤tau.rank) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (hD : D.eval=tau) {s t : Fin 18} (hst : s≠t) :
    (D.a s≠D.a t ∨ D.b s≠D.b t) ∧ (D.a s≠D.a t ∨ D.c s≠D.c t) ∧
      (D.b s≠D.b t ∨ D.c s≠D.c t) := by
  have hm : 18≤D.eval.rank := hD ▸ hmin
  exact ⟨D.factors_pair_ne_of_le_rank hm hst,D.factors_pair13_ne_of_le_rank hm hst,
    D.factors_pair23_ne_of_le_rank hm hst⟩

theorem raw_pairs_ne (hmin : 18≤tau.rank) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (hD : D.eval=tau) {s t : Fin 18} (hst : s≠t) (m n : Fin 3) (hmn : m<n) :
    rawFam D m s≠rawFam D m t ∨ rawFam D n s≠rawFam D n t := by
  obtain ⟨hab,hac,hbc⟩ := actual_pairs_ne hmin D hD hst
  fin_cases m <;> fin_cases n <;> norm_num at hmn
  · exact hab
  · exact hac
  · exact hbc

theorem bF_fbD_raw (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (t : Fin 18) (m : Fin 3) (i : Fin 8) :
    bF (TC.fbD (P := tauShape 18) D t m i)=rawFam D m t i := by
  fin_cases m
  · exact TC.bF_fbD_a (P := tauShape 18) D t i
  · exact TC.bF_fbD_b (P := tauShape 18) D t i
  · exact TC.bF_fbD_c (P := tauShape 18) D t i

/-- The bitwise differences of a selected pair of factor modes contain a true bit. -/
theorem pair_diff_exists (hmin : 18≤tau.rank) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (hD : D.eval=tau) {s t : Fin 18} (hst : s≠t) (m n : Fin 3) (hmn : m<n) :
    (∃ i : Fin 8,xor (TC.fbD (P := tauShape 18) D s m i)
      (TC.fbD (P := tauShape 18) D t m i)=true) ∨
    (∃ i : Fin 8,xor (TC.fbD (P := tauShape 18) D s n i)
      (TC.fbD (P := tauShape 18) D t n i)=true) := by
  have hv := raw_pairs_ne hmin D hD hst m n hmn
  by_contra hn
  push Not at hn
  have he (p : Fin 3) (hp : ∀ i : Fin 8,xor (TC.fbD (P := tauShape 18) D s p i)
      (TC.fbD (P := tauShape 18) D t p i)≠true) : rawFam D p s=rawFam D p t := by
    funext i
    rw [← bF_fbD_raw D s p i,← bF_fbD_raw D t p i]
    apply congrArg bF
    have hi := hp i
    cases hs : TC.fbD (P := tauShape 18) D s p i <;>
      cases ht : TC.fbD (P := tauShape 18) D t p i <;> simp_all
  exact hv.elim (fun h => h (he m hn.1)) (fun h => h (he n hn.2))

end Sl3Rank.Sl3.MinimalPairProducts
#print axioms Sl3Rank.Sl3.MinimalPairProducts.pair_diff_exists
