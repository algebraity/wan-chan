import sl3_F_2.flag_six_common_lines_capacity18.Choose
import sl3_F_2.flag_six_common_lines_capacity18.RawLink

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive PC
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000

/-- This addresses witness input keys, independently of the allocated CNF IDs. -/
def freshBits (lines marks : ℕ → ℕ → ℕ → ℕ → Bool) (n : ℕ) : Bool :=
  let q := n/44
  let j := n%44
  if j<8 then lines (q/3) (q%3) (j/4) (j%4)
  else marks (q/3) (q%3) ((j-8)/18) ((j-8)%18)

theorem freshBits_line (lines marks : ℕ → ℕ → ℕ → ℕ → Bool)
    (i m k j : ℕ) (hm : m<3) (hk : k<2) (hj : j<4) :
    freshBits lines marks (44*(3*i+m)+4*k+j)=lines i m k j := by
  have hdiv : (44*(3*i+m)+4*k+j)/44=3*i+m := by omega
  have hmod : (44*(3*i+m)+4*k+j)%44=4*k+j := by omega
  have hmdiv : (3*i+m)/3=i := by omega
  have hmod3 : (3*i+m)%3=m := by omega
  have hjdiv : (4*k+j)/4=k := by omega
  have hjmod : (4*k+j)%4=j := by omega
  simp only [freshBits,hdiv,hmod,if_pos (show 4*k+j<8 by omega),hmdiv,hmod3,hjdiv,hjmod]

theorem freshBits_marker (lines marks : ℕ → ℕ → ℕ → ℕ → Bool)
    (i m k t : ℕ) (hm : m<3) (hk : k<2) (ht : t<18) :
    freshBits lines marks (44*(3*i+m)+8+18*k+t)=marks i m k t := by
  have hdiv : (44*(3*i+m)+8+18*k+t)/44=3*i+m := by omega
  have hmod : (44*(3*i+m)+8+18*k+t)%44=8+18*k+t := by omega
  have hmdiv : (3*i+m)/3=i := by omega
  have hmod3 : (3*i+m)%3=m := by omega
  have htdiv : (8+18*k+t-8)/18=k := by omega
  have htmod : (8+18*k+t-8)%18=t := by omega
  simp only [freshBits,hdiv,hmod,if_neg (show ¬8+18*k+t<8 by omega),hmdiv,hmod3,htdiv,htmod]

def InputValues (env : ℕ → Bool) (base : ℕ) (lines marks : ℕ → ℕ → ℕ → ℕ → Bool) : Prop :=
  (∀ i<21,∀ m<3,∀ k<2,∀ j<4,env (lineKey base i m k j)=lines i m k j) ∧
  (∀ i<21,∀ m<3,∀ k<2,∀ t<18,env (markerKey base i m k t)=marks i m k t)

theorem retained_inputs (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (old : ℕ → Bool)
    (s : St) (he : Ext (TC.stInputs shape18) s) (lines marks : ℕ → ℕ → ℕ → ℕ → Bool) :
    InputValues (TC.envD (P := shape18) D (InputRebase.choices D old s (freshBits lines marks)))
      s.n lines marks := by
  constructor
  · intro i hi m hm k hk j hj
    rw [lineKey,show s.n+44*(3*i+m)+4*k+j=s.n+(44*(3*i+m)+4*k+j) by omega,
      InputRebase.fresh_value D old s _ he]
    exact freshBits_line lines marks i m k j hm hk hj
  · intro i hi m hm k hk t ht
    rw [markerKey,show s.n+44*(3*i+m)+8+18*k+t=s.n+(44*(3*i+m)+8+18*k+t) by omega,
      InputRebase.fresh_value D old s _ he]
    exact freshBits_marker lines marks i m k t hm hk ht

theorem freshLine_spec {env : ℕ → Bool} {s : St} (hs : Inv env s) (base i m k : ℕ) :
    Inv env (freshLine base i m k s).2 ∧ Ext s (freshLine base i m k s).2 ∧
      List.Forall₂ (Holds env (freshLine base i m k s).2) (freshLine base i m k s).1
        ((List.range 4).map fun j => env (lineKey base i m k j)) := by
  unfold freshLine
  obtain ⟨a,b,c⟩ := mapS_spec (env := env) (fun j s => newVar (.input (lineKey base i m k j)) s) s (List.range 4)
    (fun j z s => Holds env s z (env (lineKey base i m k j)))
    (fun _ _ _ _ h he => h.ext he)
    (fun j hj s' he hinv => ⟨hinv.new_var _,Ext.new_var _ _,Holds.new_var env s' (.input (lineKey base i m k j))⟩)
    s (Ext.refl _) hs
  exact ⟨a,b,forall2_holds_map c⟩

theorem freshMarkers_spec {env : ℕ → Bool} {s : St} (hs : Inv env s) (base i m k : ℕ) :
    Inv env (freshMarkers base i m k s).2 ∧ Ext s (freshMarkers base i m k s).2 ∧
      List.Forall₂ (Holds env (freshMarkers base i m k s).2) (freshMarkers base i m k s).1
        ((List.range 18).map fun t => env (markerKey base i m k t)) := by
  unfold freshMarkers
  obtain ⟨a,b,c⟩ := mapS_spec (env := env) (fun t s => newVar (.input (markerKey base i m k t)) s) s (List.range 18)
    (fun t z s => Holds env s z (env (markerKey base i m k t)))
    (fun _ _ _ _ h he => h.ext he)
    (fun t ht s' he hinv => ⟨hinv.new_var _,Ext.new_var _ _,Holds.new_var env s' (.input (markerKey base i m k t))⟩)
    s (Ext.refl _) hs
  exact ⟨a,b,forall2_holds_map c⟩

theorem andZip_spec {env : ℕ → Bool} {s : St} (hs : Inv env s)
    {xs ys : List ℤ} {bs cs : List Bool}
    (hx : List.Forall₂ (Holds env s) xs bs) (hy : List.Forall₂ (Holds env s) ys cs) :
    let q := mapS (fun pair s => gAND pair.1 pair.2 s) (xs.zip ys) s
    Inv env q.2 ∧ Ext s q.2 ∧
      List.Forall₂ (Holds env q.2) q.1 ((bs.zip cs).map fun p => p.1 && p.2) := by
  induction xs generalizing ys bs cs s with
  | nil => cases hx;exact ⟨hs,Ext.refl _,.nil⟩
  | cons x xs ih =>
    cases hx with
    | cons hx hr =>
      cases hy with
      | nil => exact ⟨hs,Ext.refl _,.nil⟩
      | cons hy hs' =>
        obtain ⟨a1,a2,a3⟩ := gAND_spec hs hx hy
        obtain ⟨b1,b2,b3⟩ := ih a1 (Forall₂_ext hr a2) (Forall₂_ext hs' a2)
        exact ⟨b1,a2.trans b2,.cons (a3.ext b2) b3⟩


end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.retained_inputs
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.andZip_spec
