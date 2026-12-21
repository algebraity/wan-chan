import sl3_F_2.pencil_capacity18.CNF

namespace Sl3Rank.Sat.FreshCapacity
open TC SharedCounters
set_option maxHeartbeats 800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

abbrev FullRow := List ℤ × List ℤ

/-- Return both the slot evaluations and the complete threshold row. -/
def fullDirection (m y : ℕ) (s : St) : FullRow × St :=
  let e := mapS (fun t s => evaluation (TC.factorLits shape18 t m) y s) (List.range 18) s
  let c := counterRows e.1 (limitAt y) 0 e.1 [] e.2
  ((e.1,c.1),c.2)

def fullMode (m : ℕ) (s : St) : List FullRow × St :=
  mapS (fullDirection m) (List.range' 1 255) s

def allDirs (s : St) : List (List FullRow) × St := mapS fullMode (List.range 3) s

variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def FullRowSpec (m y : ℕ) (row : FullRow) (s : St) : Prop :=
  List.Forall₂ (Holds ENV s) row.1 ((List.range 18).map fun t => TC.dotv (P := shape18) D t m y) ∧
    RowSpec shape18 D ch m y (limitAt y) row.2 s

theorem FullRowSpec.ext {m y : ℕ} {row : FullRow} {s s' : St}
    (h : FullRowSpec D ch m y row s) (he : Ext s s') : FullRowSpec D ch m y row s' :=
  ⟨h.1.imp (fun _ _ hh => hh.ext he),h.2.ext he⟩

theorem fullDirection_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    {m y : ℕ} (hm : m<3) (hy0 : 0<y) (hy : y<256) :
    Inv ENV (fullDirection m y s).2 ∧ Ext s (fullDirection m y s).2 ∧
      FullRowSpec D ch m y (fullDirection m y s).1 (fullDirection m y s).2 := by
  let e := mapS (fun t s => evaluation (TC.factorLits shape18 t m) y s) (List.range 18) s
  have hd : shape18.dimOf m=8 := by cases m <;> rfl
  obtain ⟨e1,e2,e3⟩ := mapS_spec (env := ENV)
    (fun t s => evaluation (TC.factorLits shape18 t m) y s) s (List.range 18)
    (fun t z s => Holds ENV s z (TC.dotv (P := shape18) D t m y))
    (fun _ _ _ _ h he => h.ext he)
    (fun t ht s' he hinv => TC.evaluation_spec (P := shape18) D ch hinv (h0.trans he)
      (List.mem_range.1 ht) hm hy0 (by simpa [hd] using hy)) s (Ext.refl _) hs
  have hlits := forall2_holds_map e3
  change List.Forall₂ (Holds ENV e.2) e.1
    ((List.range 18).map fun t => TC.dotv (P := shape18) D t m y) at hlits
  have hlen : e.1.length=18 := by simpa using hlits.length_eq
  obtain ⟨c1,c2,c3,c4⟩ := counterRows_spec (k := limitAt y) e.2 hlits e.1 0 [] e.2
    (by rfl) (by omega) (Ext.refl _) e1 (by simp) (by intro j hj hk;omega)
  refine ⟨c1,e2.trans c2,hlits.imp (fun _ _ h => h.ext c2),?_,?_⟩
  · simpa only [fullDirection,e,hlen] using c3
  · intro j hj hk
    exact c4 j hj (by simpa only [hlen] using hk)

def FullModeSpec (m : ℕ) (rows : List FullRow) (s : St) : Prop :=
  ∀ y,1≤y → y<256 → FullRowSpec D ch m y (rows.getD (y-1) ([],[])) s

theorem FullModeSpec.ext {m : ℕ} {rows : List FullRow} {s s' : St}
    (h : FullModeSpec D ch m rows s) (he : Ext s s') : FullModeSpec D ch m rows s' :=
  fun y hy0 hy => (h y hy0 hy).ext D ch he

theorem fullMode_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    {m : ℕ} (hm : m<3) : Inv ENV (fullMode m s).2 ∧ Ext s (fullMode m s).2 ∧
      FullModeSpec D ch m (fullMode m s).1 (fullMode m s).2 := by
  obtain ⟨h1,h2,h3⟩ := mapS_spec (env := ENV) (fullDirection m) s (List.range' 1 255)
    (fun y row s => FullRowSpec D ch m y row s) (fun _ _ _ _ h he => h.ext D ch he)
    (fun y hy s' he hinv => fullDirection_spec D ch hinv (h0.trans he) hm
      (by have := List.mem_range'_1.1 hy;omega) (by have := List.mem_range'_1.1 hy;omega))
    s (Ext.refl _) hs
  exact ⟨h1,h2,fun y hy0 hy => (forall2_range' ([],[]) h3).2 y hy0 (by omega)⟩

def AllDirsSpec (rows : List (List FullRow)) (s : St) : Prop :=
  ∀ m : Fin 3,FullModeSpec D ch m (rows.getD m []) s

theorem AllDirsSpec.ext {rows : List (List FullRow)} {s s' : St}
    (h : AllDirsSpec D ch rows s) (he : Ext s s') : AllDirsSpec D ch rows s' :=
  fun m => (h m).ext D ch he

theorem allDirs_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s) :
    Inv ENV (allDirs s).2 ∧ Ext s (allDirs s).2 ∧ AllDirsSpec D ch (allDirs s).1 (allDirs s).2 := by
  obtain ⟨h1,h2,h3⟩ := mapS_spec (env := ENV) fullMode s (List.range 3)
    (fun m rows s => FullModeSpec D ch m rows s) (fun _ _ _ _ h he => h.ext D ch he)
    (fun m hm s' he hinv => fullMode_spec D ch hinv (h0.trans he) (List.mem_range.1 hm))
    s (Ext.refl _) hs
  exact ⟨h1,h2,fun m => (forall2_range [] h3).2 m m.isLt⟩

end Sl3Rank.Sat.FreshCapacity
#print axioms Sl3Rank.Sat.FreshCapacity.allDirs_spec
