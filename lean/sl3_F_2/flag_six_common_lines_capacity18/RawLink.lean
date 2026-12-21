import sl3_F_2.flag_six_common_lines_capacity18.InputPrefix

namespace Sl3Rank.Sat.InputRebase
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- Retain the explicitly known prefix valuation, then place independent witness
bits at fresh input keys. The first 432 keys remain the given decomposition. -/
def choices (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (old : ℕ → Bool)
    (s : St) (fresh : ℕ → Bool) (y : ℕ) : Bool :=
  if 432+y<s.n then (valsOf (TC.envD (P := shape18) D old) s.defs).getD (432+y) false
  else fresh (432+y-s.n)

theorem env_raw_eq (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (old fresh : ℕ → Bool) (k : ℕ) (hk : k<432) :
    TC.envD (P := shape18) D fresh k=TC.envD (P := shape18) D old k := by
  simp only [TC.envD,show shape18.w*shape18.nT=432 from rfl,if_pos hk]

theorem retained_values (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (old : ℕ → Bool)
    (s : St) (fresh : ℕ → Bool) (he : Ext (TC.stInputs shape18) s) :
    ∀ k<s.n,TC.envD (P := shape18) D (choices D old s fresh) k=
      (valsOf (TC.envD (P := shape18) D old) s.defs).getD k false := by
  intro k hk
  by_cases hr : k<432
  · have hh := (TC.holds_input shape18 (TC.envD (P := shape18) D old)
      (v := k+1) (by omega) (by change k+1≤432;omega)).ext he
    have hv := hh.2
    simp only [litVal,Int.natCast_pos,show 0<k+1 by omega,if_pos,
      Int.toNat_natCast,Nat.add_sub_cancel] at hv
    rw [env_raw_eq D old _ k hr]
    simpa only [Nat.add_sub_cancel] using hv.symm
  · have heq : k=432+(k-432) := by omega
    rw [heq]
    rw [show TC.envD (P := shape18) D (choices D old s fresh) (432+(k-432))=choices D old s fresh (k-432) from TC.envD_choice (P := shape18) D (k-432) _]
    simp only [choices,show 432+(k-432)=k by omega,if_pos hk]

theorem rebased_inv (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (old : ℕ → Bool)
    (s : St) (fresh : ℕ → Bool) (hi : Inv (TC.envD (P := shape18) D old) s)
    (he : Ext (TC.stInputs shape18) s) :
    Inv (TC.envD (P := shape18) D (choices D old s fresh)) (rebase s) :=
  inv _ _ s hi (retained_values D old s fresh he)

theorem fresh_value (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (old : ℕ → Bool)
    (s : St) (fresh : ℕ → Bool) (he : Ext (TC.stInputs shape18) s) (k : ℕ) :
    TC.envD (P := shape18) D (choices D old s fresh) (s.n+k)=fresh k := by
  have hn : 432≤s.n := by
    have hh := he.n_le
    have : (TC.stInputs shape18).n=432 := by
      rw [← inputPrefix_eq]
      simp [inputPrefix,St.n,shape18,Shp.w]
    omega
  have heq : s.n+k=432+(s.n+k-432) := by omega
  rw [heq]
  rw [show TC.envD (P := shape18) D (choices D old s fresh) (432+(s.n+k-432))=choices D old s fresh (s.n+k-432) from TC.envD_choice (P := shape18) D (s.n+k-432) _]
  simp only [choices,show 432+(s.n+k-432)=s.n+k by omega,
    if_neg (show ¬s.n+k<s.n by omega),Nat.add_sub_cancel_left]

end Sl3Rank.Sat.InputRebase
#print axioms Sl3Rank.Sat.InputRebase.retained_values
#print axioms Sl3Rank.Sat.InputRebase.rebased_inv
