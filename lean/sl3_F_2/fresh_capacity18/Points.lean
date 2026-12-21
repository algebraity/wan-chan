import sl3_F_2.fresh_capacity18.Counters
import sl3_F_2.cross_mode_rank4_pairs19.Main
import sl3_F_2.centralizer_tight_clusters18.Main

namespace Sl3Rank.Sat.FreshCapacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

def fullRowAt (rows : List (List FullRow)) (m y : ℕ) : FullRow :=
  (rows.getD m []).getD (y-1) ([],[])
def pointLit (rows : List (List FullRow)) (m y k : ℕ) : ℤ :=
  (fullRowAt rows m y).2.getD (k-1) 0
def pointK (x : ℕ) : ℕ := if x∈rank4 then 5 else 7
def rank4Dirs : List ℕ := (List.range' 1 255).filter (fun x => x∈rank4)
def regularDirs : List ℕ := (List.range' 1 255).filter (fun x => x∉rank4)
def pointDirs : List ℕ := rank4Dirs++regularDirs

theorem point_bounds_checked : pointDirs.all
    (fun x => decide (0<x ∧ x<256 ∧ 1≤pointK x ∧ pointK x≤limitAt x))=true := by decide +kernel

def pointStage (rows : List (List FullRow)) (x : ℕ) (s : St) : St :=
  let k := pointK x
  let a := pointLit rows 0 x k
  let b := pointLit rows 1 x k
  let c := pointLit rows 2 x k
  addClause [b,c] (addClause [a,c] (addClause [a,b] s))

def appendPoints (rows : List (List FullRow)) (s : St) : St := forS (pointStage rows) pointDirs s

variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem pointLit_holds {s : St} {rows : List (List FullRow)}
    (hrows : AllDirsSpec D ch rows s) (m : Fin 3) {y k : ℕ}
    (hy0 : 0<y) (hy : y<256) (hk0 : 1≤k) (hk : k≤limitAt y) :
    Holds ENV s (pointLit rows m y k) (decide (k≤rawWeight D m y)) := by
  have h := ((hrows m) y (by omega) hy).2.2 k hk0
    (Nat.le_min.mpr ⟨hk.trans (limitAt_le y hy),hk⟩)
  rw [countBits_eq_rawWeight D m y] at h
  exact h

theorem point_math (hD : D.eval=tau) (x : ℕ) (hx0 : 0<x) (hx : x<256) :
    (pointK x≤rawWeight D 0 x ∨ pointK x≤rawWeight D 1 x) ∧
    (pointK x≤rawWeight D 0 x ∨ pointK x≤rawWeight D 2 x) ∧
    (pointK x≤rawWeight D 1 x ∨ pointK x≤rawWeight D 2 x) := by
  by_cases h4 : x∈rank4
  · simpa [pointK,h4,rawWeight] using
      rank4_all_binary_threshold_pairs (by omega) D hD x h4
  · simpa [pointK,h4,rawWeight] using
      CommonPlanes.all_regular_point_threshold_pairs (by omega) D hD x hx0 hx h4

theorem pointStage_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    {rows : List (List FullRow)} (hrows : AllDirsSpec D ch rows s)
    (x : ℕ) (hx : x∈pointDirs) : Inv ENV (pointStage rows x s) ∧ Ext s (pointStage rows x s) := by
  obtain ⟨hx0,hxlt,hk0,hk⟩ := of_decide_eq_true
    (List.all_eq_true.1 point_bounds_checked x hx)
  obtain ⟨hab,hac,hbc⟩ := point_math D hD x hx0 hxlt
  have ha := pointLit_holds D ch hrows 0 hx0 hxlt hk0 hk
  have hb := pointLit_holds D ch hrows 1 hx0 hxlt hk0 hk
  have hc := pointLit_holds D ch hrows 2 hx0 hxlt hk0 hk
  obtain ⟨i1,e1⟩ := positive_threshold_pair hs _ _ _ _ ha hb hab
  obtain ⟨i2,e2⟩ := positive_threshold_pair i1 _ _ _ _ (ha.ext e1) (hc.ext e1) hac
  obtain ⟨i3,e3⟩ := positive_threshold_pair i2 _ _ _ _ (hb.ext (e1.trans e2))
    (hc.ext (e1.trans e2)) hbc
  exact ⟨i3,e1.trans (e2.trans e3)⟩

theorem appendPoints_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    {rows : List (List FullRow)} (hrows : AllDirsSpec D ch rows s) :
    Inv ENV (appendPoints rows s) ∧ Ext s (appendPoints rows s) := by
  exact forS_spec (pointStage rows) s pointDirs
    (fun x hx s' he hinv => pointStage_spec D ch hD hinv (hrows.ext D ch he) x hx)
    s (Ext.refl _) hs

end Sl3Rank.Sat.FreshCapacity
#print axioms Sl3Rank.Sat.FreshCapacity.appendPoints_spec
