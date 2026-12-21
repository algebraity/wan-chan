import sl3_F_2.plane65_capacity18.Main
import sl3_F_2.tensor_cnf_tau.Main

namespace Sl3Rank.Sat.Plane65
open TC Bits Matrix Sl3Rank.Sl3

abbrev shape : Shp := ⟨8,8,18⟩

def evalLive (m t : ℕ) (p : CapacityPlane) (s : St) : ℤ × St :=
  let a := evaluation (TC.factorLits shape t m) p.x s
  let b := evaluation (TC.factorLits shape t m) p.y a.2
  let c := gAND (-a.1) (-b.1) b.2
  (-c.1,c.2)

def countPlane (m : ℕ) (p : CapacityPlane) (s : St) : St :=
  let e := mapS (fun t s => evalLive m t p s) (List.range 18) s
  let a := atLeast e.1 10 e.2
  addClause [a.1] a.2

def appendPacket (s : St) : St :=
  forS (fun m s => forS (countPlane m) capacityPlanes s) (List.range 3) s

def encode : St := appendPacket (TC.encode shape tauTable)

variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape) D ch

theorem evalLive_spec {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape) s) {m t : ℕ} (hm : m < 3) (ht : t < 18)
    (p : CapacityPlane) (hx0 : 0 < p.x) (hx : p.x < 256) (hy0 : 0 < p.y) (hy : p.y < 256) :
    GateSpec ENV s (evalLive m t p s)
      (TC.dotv (P := shape) D t m p.x || TC.dotv (P := shape) D t m p.y) := by
  have hd : shape.dimOf m = 8 := by
    cases m <;> rfl
  obtain ⟨a1,a2,a3⟩ := TC.evaluation_spec (P := shape) D ch hs h0 ht hm hx0 (by simpa [hd] using hx)
  obtain ⟨b1,b2,b3⟩ := TC.evaluation_spec (P := shape) D ch a1 (h0.trans a2) ht hm hy0 (by simpa [hd] using hy)
  obtain ⟨c1,c2,c3⟩ := gAND_spec b1 (a3.ext b2).neg b3.neg
  refine ⟨c1,a2.trans (b2.trans c2), ?_⟩
  exact c3.neg.of_eq (by
    cases TC.dotv (P := shape) D t m p.x <;>
      cases TC.dotv (P := shape) D t m p.y <;> rfl)

theorem countLive_eq (m : Fin 3) (p : CapacityPlane) :
    cntT ((List.range 18).map fun t =>
      TC.dotv (P := shape) D t m p.x || TC.dotv (P := shape) D t m p.y) =
        liveF (rawFam D m) (vec 8 p.x) (vec 8 p.y) := by
  rw [cntT_map_range]
  unfold liveF
  congr 1
  ext t
  simp only [Finset.mem_filter,Finset.mem_univ,true_and]
  fin_cases m
  · change (TC.dotv (P := shape) D t 0 p.x || TC.dotv (P := shape) D t 0 p.y) = true ↔
      D.a t ⬝ᵥ vec 8 p.x ≠ 0 ∨ D.a t ⬝ᵥ vec 8 p.y ≠ 0
    rw [TC.dotv0 (P := shape) D t p.x,TC.dotv0 (P := shape) D t p.y]
    simp [F2.ne_zero_iff]
  · change (TC.dotv (P := shape) D t 1 p.x || TC.dotv (P := shape) D t 1 p.y) = true ↔
      D.b t ⬝ᵥ vec 8 p.x ≠ 0 ∨ D.b t ⬝ᵥ vec 8 p.y ≠ 0
    rw [TC.dotv1 (P := shape) D t p.x,TC.dotv1 (P := shape) D t p.y]
    simp [F2.ne_zero_iff]
  · change (TC.dotv (P := shape) D t 2 p.x || TC.dotv (P := shape) D t 2 p.y) = true ↔
      D.c t ⬝ᵥ vec 8 p.x ≠ 0 ∨ D.c t ⬝ᵥ vec 8 p.y ≠ 0
    rw [TC.dotv2 (P := shape) D t p.x,TC.dotv2 (P := shape) D t p.y]
    simp [F2.ne_zero_iff]

theorem plane_masks (p : CapacityPlane) (hp : p ∈ capacityPlanes) :
    0 < p.x ∧ p.x < 256 ∧ 0 < p.y ∧ p.y < 256 := by
  have h : capacityPlanes.all (fun p => decide (0 < p.x ∧ p.x < 256 ∧ 0 < p.y ∧ p.y < 256)) = true := by
    decide +kernel
  exact of_decide_eq_true (List.all_eq_true.1 h p hp)

theorem countPlane_spec (hD : D.eval = tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape) s) {m : ℕ} (hm : m < 3)
    (p : CapacityPlane) (hp : p ∈ capacityPlanes) :
    Inv ENV (countPlane m p s) ∧ Ext s (countPlane m p s) := by
  obtain ⟨hx0,hx,hy0,hy⟩ := plane_masks p hp
  obtain ⟨e1,e2,e3⟩ := mapS_spec (env := ENV)
    (fun t s => evalLive m t p s) s (List.range 18)
    (fun t z s => Holds ENV s z (TC.dotv (P := shape) D t m p.x || TC.dotv (P := shape) D t m p.y))
    (fun _ _ _ _ h e => h.ext e)
    (fun t ht s' hs' hinv => evalLive_spec D ch hinv (h0.trans hs') hm (List.mem_range.1 ht) p hx0 hx hy0 hy)
    s (Ext.refl _) hs
  have hlits := forall2_holds_map e3
  obtain ⟨a1,a2,a3⟩ := atLeast_spec e1 hlits 10
  have hfloor : 10 ≤ cntT ((List.range 18).map fun t =>
      TC.dotv (P := shape) D t m p.x || TC.dotv (P := shape) D t m p.y) := by
    rw [countLive_eq D ⟨m,hm⟩ p]
    exact plane65_capacity18_tau D hD ⟨m,hm⟩ p hp
  obtain ⟨c1,c2⟩ := step_clause a1 (c := [(atLeast _ _ _).1]) (bs := [true])
    (.cons (a3.of_eq (decide_eq_true hfloor)) .nil) rfl
  exact ⟨c1,e2.trans (a2.trans c2)⟩

theorem packet_spec (hD : D.eval = tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape) s) :
    Inv ENV (appendPacket s) ∧ Ext s (appendPacket s) := by
  unfold appendPacket
  apply forS_spec _ s _ (fun m hm s' hs' hinv => ?_) s (Ext.refl _) hs
  apply forS_spec _ s' _ (fun p hp s'' hs'' hinv' => ?_) s' (Ext.refl _) hinv
  exact countPlane_spec D ch hD hinv' ((h0.trans hs').trans hs'') (List.mem_range.1 hm) p hp

/-- Recover both the canonical model and preservation of the raw factor inputs
through all six stages of the existing base encoder. -/
theorem base_inv_ext (hD : D.eval = tau)
    (hsort : ∀ t, t + 1 < 18 → keyNat (TC.bitsD (P := shape) D t) ≤ keyNat (TC.bitsD (P := shape) D (t+1))) :
    Inv (TC.envD (P := shape) D (TC.choiceOf (P := shape) D tauTable)) (TC.encode shape tauTable) ∧
      Ext (TC.stInputs shape) (TC.encode shape tauTable) := by
  have hDt : D.eval = TC.sT shape tauTable := hD.trans (tauTable_eq 18).symm
  obtain ⟨ab1,ab2,ab3⟩ := TC.stage_ab (P := shape) D (TC.choiceOf (P := shape) D tauTable)
  obtain ⟨t1,t2⟩ := TC.stage_tensor (P := shape) D (TC.choiceOf (P := shape) D tauTable)
    (by decide) tauTable hDt _ _ ab3 ab2 ab1
  obtain ⟨l1,l2⟩ := TC.stage_lex (P := shape) D (TC.choiceOf (P := shape) D tauTable) hsort _ (ab2.trans t2) t1
  obtain ⟨fl1,fl2,sF,hF1,hF2,hF3⟩ := TC.stage_floors (P := shape) D tauTable hDt _ (ab2.trans (t2.trans l2)) l1
  obtain ⟨r1,r2⟩ := TC.stage_radicals (P := shape) D tauTable hDt (tauTable_sym 18) (tauTable_rad 18)
    _ sF hF3 _ (ab2.trans (t2.trans (l2.trans fl2))) hF1 fl1
  exact ⟨r1,ab2.trans (t2.trans (l2.trans (fl2.trans r2)))⟩

/-- Every ordinary length18 trace-tensor decomposition gives a satisfying assignment
of the exact base encoder with the24 plane live-count constraints appended. -/
theorem encode_sat (hD : D.eval = tau) :
    ∃ σ : ℕ → Bool, (toCNF encode).eval σ = true := by
  let key : Fin 18 → ℕ := fun t => keyNat (TC.bitsD (P := shape) D t)
  let π := Tuple.sort key
  let E := D.reindex π
  have hE : E.eval = tau := by rw [Decomp.eval_reindex,hD]
  have hmono := Tuple.monotone_sort key
  have hsort : ∀ t, t+1 < 18 → keyNat (TC.bitsD (P := shape) E t) ≤ keyNat (TC.bitsD (P := shape) E (t+1)) := by
    intro t ht
    rw [TC.bitsD_reindex (P := shape) D π (show t < 18 by omega),TC.bitsD_reindex (P := shape) D π ht]
    exact hmono (show (⟨t,by omega⟩ : Fin 18) ≤ ⟨t+1,ht⟩ from Fin.mk_le_mk.2 (by omega))
  obtain ⟨hi,he⟩ := base_inv_ext E hE hsort
  exact ⟨_,sat_of_inv (packet_spec E (TC.choiceOf (P := shape) E tauTable) hE hi he).1⟩

end Sl3Rank.Sat.Plane65
#print axioms Sl3Rank.Sat.Plane65.encode_sat
