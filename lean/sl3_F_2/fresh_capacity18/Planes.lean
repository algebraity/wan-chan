import sl3_F_2.fresh_capacity18.Points
import sl3_F_2.plane65_capacity11_19.Main

namespace Sl3Rank.Sat.FreshCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix
set_option maxHeartbeats 800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

def planeRecords : List CommonPlanes.Rec := CommonPlanes.commonPlanes.filter (fun p => p.plane65)
def planeTargets : List (ℕ × CommonPlanes.Rec) :=
  (List.range 3).flatMap (fun m => planeRecords.map (fun p => (m,p)))

def slotOR (rows : List (List FullRow)) (m t : ℕ) (p : CommonPlanes.Rec) (s : St) : ℤ × St :=
  let a := (fullRowAt rows m p.planeRec.x).1.getD t 0
  let b := (fullRowAt rows m p.planeRec.y).1.getD t 0
  let c := gAND (-a) (-b) s
  (-c.1,c.2)

def planeCounter (rows : List (List FullRow)) (target : ℕ × CommonPlanes.Rec) (s : St) : ℤ × St :=
  let e := mapS (fun t s => slotOR rows target.1 t target.2 s) (List.range 18) s
  let c := counterRows e.1 11 0 e.1 [] e.2
  (c.1.getD 10 0,c.2)

def appendUnits (lits : List ℤ) (s : St) : St := forS (fun z s => addClause [z] s) lits s
def appendPlanes (rows : List (List FullRow)) (s : St) : St :=
  let p := mapS (planeCounter rows) planeTargets s
  appendUnits p.1 p.2

variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem slot_holds {s : St} {rows : List (List FullRow)}
    (hrows : AllDirsSpec D ch rows s) (m : Fin 3) {y t : ℕ}
    (hy0 : 0<y) (hy : y<256) (ht : t<18) :
    Holds ENV s ((fullRowAt rows m y).1.getD t 0) (TC.dotv (P := shape18) D t m y) := by
  have hr := ((hrows m) y (by omega) hy).1
  have h := forall2_getD hr (i := t) (by rw [hr.length_eq];simpa using ht) 0 false
  rw [getD_map_range _ ht] at h
  exact h

theorem planeRecord_facts (p : CommonPlanes.Rec) (hp : p∈planeRecords) :
    p∈CommonPlanes.commonPlanes ∧ p.plane65=true ∧
    0<p.planeRec.x ∧ p.planeRec.x<256 ∧ 0<p.planeRec.y ∧ p.planeRec.y<256 := by
  obtain ⟨hmem,h65⟩ := List.mem_filter.1 hp
  have hready := List.all_eq_true.1 CommonPlanes.commonPlanes_ready p hmem
  have hparts : (p.planeRec.geometryOK=true ∧ 8≤p.planeRec.bound) ∧
      p.regular.all p.pointOK=true := by
    simpa only [CommonPlanes.Rec.ready,Bool.and_eq_true,decide_eq_true_eq] using hready
  have hg := of_decide_eq_true hparts.1.1
  obtain ⟨_,_,_,_,hx0,hx,hy0,hy,_,_,_,_⟩ := hg
  exact ⟨hmem,h65,hx0,hx,hy0,hy⟩

theorem slotOR_spec {s : St} (hs : Inv ENV s) {rows : List (List FullRow)}
    (hrows : AllDirsSpec D ch rows s) {m t : ℕ} (hm : m<3) (ht : t<18)
    (p : CommonPlanes.Rec) (hp : p∈planeRecords) :
    GateSpec ENV s (slotOR rows m t p s)
      (TC.dotv (P := shape18) D t m p.planeRec.x || TC.dotv (P := shape18) D t m p.planeRec.y) := by
  obtain ⟨_,_,hx0,hx,hy0,hy⟩ := planeRecord_facts p hp
  have ha := slot_holds D ch hrows ⟨m,hm⟩ hx0 hx ht
  have hb := slot_holds D ch hrows ⟨m,hm⟩ hy0 hy ht
  obtain ⟨c1,c2,c3⟩ := gAND_spec hs ha.neg hb.neg
  exact ⟨c1,c2,c3.neg.of_eq (by
    cases TC.dotv (P := shape18) D t m p.planeRec.x <;>
      cases TC.dotv (P := shape18) D t m p.planeRec.y <;> rfl)⟩

theorem plane_bits_floor (hD : D.eval=tau) (m : Fin 3) (p : CommonPlanes.Rec)
    (hp : p∈planeRecords) : 11≤cntT ((List.range 18).map (fun t =>
      TC.dotv (P := shape18) D t m p.planeRec.x || TC.dotv (P := shape18) D t m p.planeRec.y)) := by
  obtain ⟨hmem,h65,_,_,_,_⟩ := planeRecord_facts p hp
  have hf := p.plane65_live_eleven hmem h65 (by omega) D hD
  have he := Plane65.countLive_eq D m ⟨p.planeRec.x,p.planeRec.y,0,[]⟩
  rw [he]
  fin_cases m
  · exact hf.1
  · exact hf.2.1
  · exact hf.2.2

theorem planeCounter_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    {rows : List (List FullRow)} (hrows : AllDirsSpec D ch rows s)
    (target : ℕ × CommonPlanes.Rec) (htarget : target∈planeTargets) :
    GateSpec ENV s (planeCounter rows target s) true := by
  obtain ⟨m,hm,hpair⟩ := List.mem_flatMap.1 htarget
  obtain ⟨p,hp,heq⟩ := List.mem_map.1 hpair
  obtain rfl : (m,p)=target := heq
  have hm' := List.mem_range.1 hm
  let e := mapS (fun t s => slotOR rows m t p s) (List.range 18) s
  obtain ⟨e1,e2,e3⟩ := mapS_spec (env := ENV)
    (fun t s => slotOR rows m t p s) s (List.range 18)
    (fun t z s => Holds ENV s z
      (TC.dotv (P := shape18) D t m p.planeRec.x || TC.dotv (P := shape18) D t m p.planeRec.y))
    (fun _ _ _ _ h he => h.ext he)
    (fun t ht s' he hinv => slotOR_spec D ch hinv (hrows.ext D ch he) hm'
      (List.mem_range.1 ht) p hp) s (Ext.refl _) hs
  have hlits := forall2_holds_map e3
  have hlen : e.1.length=18 := by simpa using hlits.length_eq
  obtain ⟨c1,c2,c3,c4⟩ := counterRows_spec (k := 11) e.2 hlits e.1 0 [] e.2
    (by rfl) (by omega) (Ext.refl _) e1 (by simp) (by intro j hj hk;omega)
  have hc := c4 11 (by omega) (by change 11≤min e.1.length 11;rw [hlen];decide)
  have hf := plane_bits_floor D hD ⟨m,hm'⟩ p hp
  exact ⟨c1,e2.trans c2,hc.of_eq (decide_eq_true hf)⟩

theorem appendUnits_spec {s : St} (hs : Inv ENV s) (lits : List ℤ)
    (hlits : ∀ z∈lits,Holds ENV s z true) : Inv ENV (appendUnits lits s) ∧ Ext s (appendUnits lits s) := by
  exact forS_spec (fun z s => addClause [z] s) s lits
    (fun z hz s' he hinv => step_clause hinv (.cons ((hlits z hz).ext he) .nil) rfl)
    s (Ext.refl _) hs

private theorem holds_all_right {α : Type*} {env : ℕ → Bool} {s : St}
    {xs : List α} {zs : List ℤ} (h : List.Forall₂ (fun _ z => Holds env s z true) xs zs) :
    ∀ z∈zs,Holds env s z true := by
  induction h with
  | nil => simp
  | cons h _ ih => intro z hz;rcases List.mem_cons.1 hz with rfl | hz;exact h;exact ih z hz

theorem appendPlanes_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    {rows : List (List FullRow)} (hrows : AllDirsSpec D ch rows s) :
    Inv ENV (appendPlanes rows s) ∧ Ext s (appendPlanes rows s) := by
  obtain ⟨p1,p2,p3⟩ := mapS_spec (env := ENV) (planeCounter rows) s planeTargets
    (fun _ z s => Holds ENV s z true) (fun _ _ _ _ h he => h.ext he)
    (fun target ht s' he hinv => planeCounter_spec D ch hD hinv (hrows.ext D ch he) target ht)
    s (Ext.refl _) hs
  have hlits := holds_all_right p3
  obtain ⟨u1,u2⟩ := appendUnits_spec D ch p1 _ hlits
  exact ⟨u1,p2.trans u2⟩

end Sl3Rank.Sat.FreshCapacity
#print axioms Sl3Rank.Sat.FreshCapacity.appendPlanes_spec
