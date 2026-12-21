import sl3_F_2.flag_near5_lower10_capacity18.Semantics

namespace Sl3Rank.Sat.FlagNearFiveLower10Capacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 1800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

/-- Every sorted actual decomposition extends the admitted stage-fifteen
prefix for that same E and satisfies the fresh positive lower-ten guards. -/
theorem sorted_inv_ext (hcap : (toCNF AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(toCNF (TriangleFreeLifts.encode k)).Unsat) (hmin : 18≤tau.rank)
    (E : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hE : E.eval=tau)
    (hsort : ∀ t,t+1<18 → keyNat (TC.bitsD (P := shape18) E t)≤
      keyNat (TC.bitsD (P := shape18) E (t+1))) :
    ∃ ch : ℕ → Bool,Inv (TC.envD (P := shape18) E ch) encode ∧
      Ext (TC.stInputs shape18) encode := by
  obtain ⟨ch,hi,he⟩ := FlagSixCommonLinesContinuation.sorted_inv_ext hcap hlifts hmin E hE hsort
  obtain ⟨hf,hef⟩ := append_spec E ch hE hi he
  exact ⟨ch,hf,he.trans hef⟩

theorem encode_sat (hcap : (toCNF AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(toCNF (TriangleFreeLifts.encode k)).Unsat) (hmin : 18≤tau.rank)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    ∃ σ : ℕ → Bool,(toCNF encode).eval σ=true := by
  let key : Fin 18 → ℕ := fun t => keyNat (TC.bitsD (P := shape18) D t)
  let π := Tuple.sort key
  let E := D.reindex π
  have hE : E.eval=tau := by rw [Decomp.eval_reindex,hD]
  have hmono := Tuple.monotone_sort key
  have hsort : ∀ t,t+1<18 → keyNat (TC.bitsD (P := shape18) E t)≤
      keyNat (TC.bitsD (P := shape18) E (t+1)) := by
    intro t ht
    rw [TC.bitsD_reindex (P := shape18) D π (show t<18 by omega),TC.bitsD_reindex (P := shape18) D π ht]
    exact hmono (show (⟨t,by omega⟩ : Fin 18)≤⟨t+1,ht⟩ from Fin.mk_le_mk.2 (by omega))
  obtain ⟨ch,hi,_⟩ := sorted_inv_ext hcap hlifts hmin E hE hsort
  exact ⟨_,sat_of_inv hi⟩

end Sl3Rank.Sat.FlagNearFiveLower10Capacity
#print axioms Sl3Rank.Sat.FlagNearFiveLower10Capacity.encode_sat
