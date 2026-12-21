import sl3_F_2.pencil_capacity18.Counters
import sl3_F_2.pencil_capacity18.Checks
import sl3_F_2.plane65_capacity18.CNF
import sl3_F_2.minimal_factors18.Main

namespace Sl3Rank.Sat.SharedCounters
open TC Sl3Rank.Sl3
set_option maxHeartbeats 800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

abbrev shape18 : Shp := ⟨8,8,18⟩
def threshold (rows : List (List ℤ)) (y j : ℕ) : ℤ := (rows.getD (y-1) []).getD (j-1) 0

def pencilStage (rows : List (List ℤ)) (p : PencilRec) (s : St) : St :=
  forS (fun jx s => forS (fun jy s =>
    addClause [threshold rows p.x (floorAt p.x+jx+1),
      threshold rows p.y (floorAt p.y+jy+1),
      threshold rows p.z (floorAt p.z+(p.extra-1-jx-jy)+1)] s)
    (List.range (p.extra-jx)) s) (List.range p.extra) s

variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem countBits_eq_rawWeight (m : Fin 3) (y : ℕ) :
    countBits shape18 D m y = rawWeight D m y := by
  fin_cases m
  · rw [countBits,TC.cnt_dotv0];rfl
  · rw [countBits,TC.cnt_dotv1];rfl
  · rw [countBits,TC.cnt_dotv2];rfl

theorem threshold_holds {s : St} {m y j : ℕ} (hm : m < 3)
    {rows : List (List ℤ)} (hrows : TableSpec shape18 D ch limitAt m rows s)
    (hy0 : 0 < y) (hy : y < 256) (hj0 : 1 ≤ j) (hj : j ≤ limitAt y) :
    Holds ENV s (threshold rows y j) (decide (j ≤ rawWeight D ⟨m,hm⟩ y)) := by
  have hd : shape18.dimOf m = 8 := by cases m <;> rfl
  have h := (hrows y (by omega) (by simpa [hd] using hy)).2 j hj0
    (Nat.le_min.mpr ⟨hj.trans (limitAt_le y hy),hj⟩)
  rw [countBits_eq_rawWeight D ⟨m,hm⟩ y] at h
  exact h

theorem pencilStage_spec (hD : D.eval = tau) {s : St} (hs : Inv ENV s)
    {m : ℕ} (hm : m < 3) {rows : List (List ℤ)}
    (hrows : TableSpec shape18 D ch limitAt m rows s)
    (p : PencilRec) (hp : p.ready = true) :
    Inv ENV (pencilStage rows p s) ∧ Ext s (pencilStage rows p s) := by
  have hp' : p.geometryOK = true ∧ p.boundsOK = true := by
    simpa only [PencilRec.ready,Bool.and_eq_true] using hp
  have hgeom := of_decide_eq_true hp'.1
  obtain ⟨hi,ha,hb,hperm,hx0,hx,hy0,hy,hz0,hz,hsp,hxor⟩ := hgeom
  have hbounds := of_decide_eq_true hp'.2
  unfold pencilStage
  apply forS_spec _ s _ (fun jx hjx s' he hinv => ?_) s (Ext.refl _) hs
  apply forS_spec _ s' _ (fun jy hjy s'' he' hinv' => ?_) s' (Ext.refl _) hinv
  have hjx' := List.mem_range.1 hjx
  have hjy' := List.mem_range.1 hjy
  have hk : 0 < p.extra := by omega
  obtain ⟨hbx,hby,hbz⟩ := hbounds hk
  have hrow := hrows.ext (he.trans he')
  have hX := threshold_holds D ch hm hrow hx0 hx
    (by omega : 1 ≤ floorAt p.x+jx+1) (by omega)
  have hY := threshold_holds D ch hm hrow hy0 hy
    (by omega : 1 ≤ floorAt p.y+jy+1) (by omega)
  have hZ := threshold_holds D ch hm hrow hz0 hz
    (by omega : 1 ≤ floorAt p.z+(p.extra-1-jx-jy)+1) (by omega)
  have hmath := p.threshold_sound D hD ⟨m,hm⟩ hp'.1 floorAt jx jy (p.extra-1-jx-jy) (by
    have he : p.extra = 2*p.bound-floorAt p.x-floorAt p.y-floorAt p.z := rfl
    omega)
  exact positive_threshold_clause hinv' _ _ _ _ _ _ hX hY hZ hmath

def modePencilStage (ps : List PencilRec) (m : ℕ) (s : St) : List (List ℤ) × St :=
  let c := modeCounters shape18 limitAt m s
  (c.1,forS (pencilStage c.1) ps c.2)

theorem modePencilStage_spec (ps : List PencilRec) (hps : ∀ p ∈ ps, p.ready = true)
    (hD : D.eval = tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) {m : ℕ} (hm : m < 3) :
    Inv ENV (modePencilStage ps m s).2 ∧ Ext s (modePencilStage ps m s).2 ∧
      TableSpec shape18 D ch limitAt m (modePencilStage ps m s).1 (modePencilStage ps m s).2 := by
  obtain ⟨c1,c2,c3⟩ := modeCounters_spec shape18 D ch hs h0 hm limitAt
  obtain ⟨p1,p2⟩ := forS_spec (pencilStage (modeCounters shape18 limitAt m s).1)
    (modeCounters shape18 limitAt m s).2 ps
    (fun p hp s' he hinv => pencilStage_spec D ch hD hinv hm (c3.ext he) p
      (hps p hp))
    (modeCounters shape18 limitAt m s).2 (Ext.refl _) c1
  exact ⟨p1,c2.trans p2,c3.ext p2⟩

def appendPencils (ps : List PencilRec) (s : St) : List (List (List ℤ)) × St :=
  mapS (modePencilStage ps) (List.range 3) s

def AllTables (rows : List (List (List ℤ))) (s : St) : Prop :=
  ∀ m : Fin 3, TableSpec shape18 D ch limitAt m (rows.getD m []) s

theorem appendPencils_spec (ps : List PencilRec) (hps : ∀ p ∈ ps, p.ready = true)
    (hD : D.eval = tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) :
    Inv ENV (appendPencils ps s).2 ∧ Ext s (appendPencils ps s).2 ∧
      AllTables D ch (appendPencils ps s).1 (appendPencils ps s).2 := by
  obtain ⟨h1,h2,h3⟩ := mapS_spec (env := ENV) (modePencilStage ps) s (List.range 3)
    (fun m rows s => TableSpec shape18 D ch limitAt m rows s)
    (fun _ _ _ _ h he => h.ext he)
    (fun m hm s' he hinv => modePencilStage_spec D ch ps hps hD hinv (h0.trans he) (List.mem_range.1 hm))
    s (Ext.refl _) hs
  exact ⟨h1,h2,fun m => (forall2_range [] h3).2 m m.isLt⟩

end Sl3Rank.Sat.SharedCounters
#print axioms Sl3Rank.Sat.SharedCounters.appendPencils_spec
