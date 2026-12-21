import Sl3Rank.FlagFloor
import Sl3Rank.Sub3
import sl3_F_2.plane65_capacity18.Local

namespace Sl3Rank.Sl3
open Finset Matrix Bits PC

def chainClassLabels : List ℕ := [1,5,6,25,27,63]
def chainClassByPoint : List ℕ := [0,0,0,0,0,1,2,1,0,2,0,2,0,1,2,1,0,2,1,1,0,1,1,2,2,3,1,4,2,4,1,3,0,0,2,2,2,1,3,4,1,1,1,1,1,2,4,3,0,2,1,1,2,1,4,3,1,4,2,3,1,3,3,5,5,1,5,1,1,0,1,2,5,1,5,1,1,2,1,0,5,1,3,3,1,2,3,4,1,4,3,2,5,3,3,1,5,1,1,5,1,2,4,3,3,3,3,3,3,4,2,1,5,1,3,3,1,0,2,1,3,2,1,4,3,1,4,2,5,5,5,5,5,3,1,3,1,1,1,1,1,3,5,3,5,1,3,3,5,3,3,1,1,4,3,2,1,2,3,4,1,1,1,1,1,3,4,2,0,2,2,0,2,4,3,1,1,5,3,3,1,3,2,4,2,3,4,1,0,1,1,2,5,5,1,1,5,3,1,3,5,1,1,5,5,3,1,3,1,1,0,2,1,3,2,4,1,4,2,3,1,2,0,1,5,5,1,1,1,3,4,2,3,3,3,3,3,1,2,4,1,1,2,0,5,3,3,1,3,2,4,1,3,4,1,2]
def chainClassAut : List ℕ := [0,0,16,32,48,0,0,36,64,48,80,49,96,1,1,37,112,16,16,32,128,4,20,4,24,0,84,0,25,36,85,36,144,160,64,65,8,52,16,16,64,65,80,81,96,12,18,18,176,17,17,33,9,133,32,32,69,2,28,2,97,96,50,0,251,50,118,103,2,192,38,2,155,102,119,51,39,3,3,208,22,134,202,71,167,11,33,33,267,6,6,43,2,69,166,117,75,135,283,50,166,10,17,17,203,97,55,134,19,19,13,153,23,53,54,87,5,224,5,21,7,47,251,7,38,73,38,29,203,55,117,53,7,251,231,155,146,162,163,147,179,119,4,135,21,215,214,73,3,75,153,203,178,5,5,45,151,14,35,35,66,83,82,67,98,23,23,44,240,67,66,256,40,20,20,54,99,20,51,98,71,39,30,39,41,4,4,118,272,6,22,6,202,54,114,183,6,267,130,133,153,230,131,52,5,118,115,167,18,34,288,18,87,37,27,37,86,1,26,1,23,7,304,7,73,51,182,119,214,22,22,42,215,117,53,99,21,202,46,21,35,19,19,320,1,86,52,55,3,31,3,75,34,34,155,15]
def chainClassIndex (n : ℕ) : ℕ := chainClassByPoint.getD n 0
def chainClassRep (c : ℕ) : ℕ := chainClassLabels.getD c 0

def chainInitialFl : List ℕ := [6,6,6,6,6,4]
def chainInitialEff : List ℕ := [8,10,8,10,10,8,10,10,10,8,10,10,8,10,8,8,8,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,8,10,10,10,10,10,8,9,10,10,6,8]
def chainPlaneRep (o : ℕ) : ℕ × ℕ × ℕ × ℕ := pencilOrbits.getD o (0,0,0,0)

def chainPointFloor (fl : List ℕ) (n : ℕ) : ℕ := fl.getD (chainClassIndex n) 0

def chainPlaneValue {r : ℕ} (f : Fin r → Fin 8 → F2) (o : ℕ) (imgs : List ℕ) : ℕ :=
  let e := chainPlaneRep o
  liveF f (vec 8 (applyAut imgs e.1)) (vec 8 (applyAut imgs e.2.1))

def chainPlaneRepValue {r : ℕ} (f : Fin r → Fin 8 → F2) (o : ℕ) : ℕ :=
  let e := chainPlaneRep o
  liveF f (vec 8 e.1) (vec 8 e.2.1)

/-- The finite state holds for every actual17-term decomposition and every family.
Its universal scope permits automorphism transport of every newly proved bound. -/
def ChainBounds (fl eff : List ℕ) : Prop :=
  ∀ (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17), D.eval = T → ∀ m : Fin 3,
    (∀ n < 256, n ≠ 0 → chainPointFloor fl n ≤ wtF (famT D m) (vec 8 n)) ∧
    (∀ o < 70, ∀ imgs ∈ autImgs, eff.getD o 0 ≤ chainPlaneValue (famT D m) o imgs)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem chain_class_witnesses : (List.range' 1 255).all (fun n =>
    decide (chainClassIndex n < 6 ∧ chainClassAut.getD n 0 < 336) &&
    decide (applyAut (autImgs.getD (chainClassAut.getD n 0) []) (chainClassRep (chainClassIndex n)) = n)) = true := by
  decide +kernel

theorem chain_pencil_length : pencilOrbits.length = 70 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem chain_initial_points : (List.range' 1 255).all
    (fun n => decide (chainPointFloor chainInitialFl n ≤ flv 6 n)) = true := by
  decide +kernel

set_option maxRecDepth 100000 in
theorem chain_initial_planes : (List.range 70).all
    (fun o => decide (chainInitialEff.getD o 0 ≤ (chainPlaneRep o).2.2.1)) = true := by
  decide +kernel

theorem chain_initial : ChainBounds chainInitialFl chainInitialEff := by
  intro D hD m
  refine ⟨?_,?_⟩
  · intro n hn hn0
    have hc := of_decide_eq_true (List.all_eq_true.1 chain_initial_points n
      (List.mem_range'.2 ⟨n-1,by omega,by omega⟩))
    exact hc.trans (flv_le D hD m 6 (flag_floor D hD m) n hn hn0)
  · intro o ho imgs hi
    have hc := of_decide_eq_true (List.all_eq_true.1 chain_initial_planes o (List.mem_range.2 ho))
    have he : chainPlaneRep o ∈ pencilOrbits := getD_mem_of_lt _ (by rw [chain_pencil_length];exact ho)
    exact hc.trans ((plane_bound he hi).trans (rrank_le_live D hD m _ _))

theorem dot_family_pullback (Φ : Matrix (Fin 8) (Fin 8) F2) (f x : Fin 8 → F2) :
    (Φ *ᵥ f) ⬝ᵥ x = f ⬝ᵥ (x ᵥ* Φ) := by
  rw [dotProduct_comm,Matrix.dotProduct_mulVec,dotProduct_comm]

theorem wtF_pullback {r : ℕ} (Φ : Matrix (Fin 8) (Fin 8) F2)
    (f : Fin r → Fin 8 → F2) (x : Fin 8 → F2) :
    wtF (fun t => Φ *ᵥ f t) x = wtF f (x ᵥ* Φ) := by
  simp only [wtF,dot_family_pullback]

theorem liveF_pullback {r : ℕ} (Φ : Matrix (Fin 8) (Fin 8) F2)
    (f : Fin r → Fin 8 → F2) (x y : Fin 8 → F2) :
    liveF (fun t => Φ *ᵥ f t) x y = liveF f (x ᵥ* Φ) (y ᵥ* Φ) := by
  simp only [liveF,dot_family_pullback]

theorem exists_bracket_pullback {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = T) (m : Fin 3)
    (imgs : List ℕ) (hi : imgs ∈ autImgs) :
    ∃ E : Decomp (Fin 8) (Fin 8) (Fin 8) r, E.eval = T ∧
      famT E 0 = fun t => autMat imgs *ᵥ famT D m t := by
  obtain ⟨A,hA,ha⟩ := exists_decomp_fam D hD m
  let B := A.map (autMat imgs) (autMat imgs) (autMat imgs)
  have hB : B.eval = tau := by rw [Decomp.eval_map,hA,autMat_inv hi]
  let E := B.map (1 : Matrix (Fin 8) (Fin 8) F2) (1 : Matrix (Fin 8) (Fin 8) F2) G
  refine ⟨E,?_,?_⟩
  · rw [Decomp.eval_map,hB,← T_eq_map]
  · funext t
    simp only [E,B,famT,Fin.val_zero,ite_true,Decomp.map,Matrix.one_mulVec]
    rw [ha]
    rfl

theorem chain_plane_upgrade_transport (o bound : ℕ)
    (hb : ∀ (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17), D.eval = T → ∀ m : Fin 3,
      bound ≤ chainPlaneRepValue (famT D m) o)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17) (hD : D.eval = T) (m : Fin 3)
    (imgs : List ℕ) (hi : imgs ∈ autImgs) :
    bound ≤ chainPlaneValue (famT D m) o imgs := by
  obtain ⟨E,hE,he⟩ := exists_bracket_pullback D hD m imgs hi
  have h := hb E hE 0
  unfold chainPlaneRepValue at h
  rw [he,liveF_pullback,← vec_applyAut,← vec_applyAut] at h
  exact h

theorem chain_point_upgrade_transport (c bound : ℕ)
    (hb : ∀ (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17), D.eval = T → ∀ m : Fin 3,
      bound ≤ wtF (famT D m) (vec 8 (chainClassRep c)))
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17) (hD : D.eval = T) (m : Fin 3)
    (n : ℕ) (hn : n < 256) (hn0 : n ≠ 0) (hc : chainClassIndex n = c) :
    bound ≤ wtF (famT D m) (vec 8 n) := by
  have hw := List.all_eq_true.1 chain_class_witnesses n (List.mem_range'.2 ⟨n-1,by omega,by omega⟩)
  simp only [Bool.and_eq_true,decide_eq_true_eq] at hw
  obtain ⟨⟨_,hi⟩,heq⟩ := hw
  have himg : autImgs.getD (chainClassAut.getD n 0) [] ∈ autImgs :=
    getD_mem_of_lt [] (by rw [autImgs_length];exact hi)
  obtain ⟨E,hE,he⟩ := exists_bracket_pullback D hD m _ himg
  have h := hb E hE 0
  rw [he,wtF_pullback,← vec_applyAut,← hc,heq] at h
  exact h

theorem chain_plane_upgrade (fl eff fl' eff' : List ℕ) (o bound : ℕ)
    (hB : ChainBounds fl eff)
    (hb : ∀ (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17), D.eval = T → ∀ m : Fin 3,
      bound ≤ chainPlaneRepValue (famT D m) o)
    (hfl : ∀ n : Fin 256, chainPointFloor fl' n ≤ chainPointFloor fl n)
    (heff : ∀ j : Fin 70, eff'.getD j 0 ≤ if (j : ℕ) = o then bound else eff.getD j 0) :
    ChainBounds fl' eff' := by
  intro D hD m
  obtain ⟨hp,hq⟩ := hB D hD m
  refine ⟨fun n hn hn0 => (hfl ⟨n,hn⟩).trans (hp n hn hn0),?_⟩
  intro j hj imgs hi
  have ht := heff ⟨j,hj⟩
  by_cases he : j = o
  · subst j
    simp only [ite_true] at ht
    exact ht.trans (chain_plane_upgrade_transport o bound hb D hD m imgs hi)
  · simp only [he,ite_false] at ht
    exact ht.trans (hq j hj imgs hi)

theorem chain_point_upgrade (fl eff fl' eff' : List ℕ) (c bound : ℕ)
    (hB : ChainBounds fl eff)
    (hb : ∀ (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17), D.eval = T → ∀ m : Fin 3,
      bound ≤ wtF (famT D m) (vec 8 (chainClassRep c)))
    (hfl : ∀ n : Fin 256, chainPointFloor fl' n ≤
      if chainClassIndex n = c then bound else chainPointFloor fl n)
    (heff : ∀ j : Fin 70, eff'.getD j 0 ≤ eff.getD j 0) : ChainBounds fl' eff' := by
  intro D hD m
  obtain ⟨hp,hq⟩ := hB D hD m
  refine ⟨?_,fun j hj imgs hi => (heff ⟨j,hj⟩).trans (hq j hj imgs hi)⟩
  intro n hn hn0
  have ht := hfl ⟨n,hn⟩
  by_cases he : chainClassIndex n = c
  · simp only [he,ite_true] at ht
    exact ht.trans (chain_point_upgrade_transport c bound hb D hD m n hn hn0 he)
  · simp only [he,ite_false] at ht
    exact ht.trans (hp n hn hn0)

theorem liveF_of_plane_eq {r : ℕ} (f : Fin r → Fin 8 → F2)
    (a b x y : Fin 8 → F2) (he : plane a b = plane x y) : liveF f a b = liveF f x y := by
  unfold liveF
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and]
  constructor
  · intro hab
    by_contra hn
    push Not at hn
    have hv := vanish_plane hn.1 hn.2
    have ha := hv a (he ▸ Submodule.subset_span (by simp))
    have hb := hv b (he ▸ Submodule.subset_span (by simp))
    exact hab.elim (fun h => h ha) (fun h => h hb)
  · intro hab
    by_contra hn
    push Not at hn
    have hv := vanish_plane hn.1 hn.2
    have hx := hv x (he.symm ▸ Submodule.subset_span (by simp))
    have hy := hv y (he.symm ▸ Submodule.subset_span (by simp))
    exact hab.elim (fun h => h hx) (fun h => h hy)

/-- The strengthened plane floor follows from any exact original orbit witness. -/
theorem chain_plane_floor (fl eff : List ℕ) (hB : ChainBounds fl eff)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17) (hD : D.eval = T) (m : Fin 3)
    (a b wi : ℕ) (hwi : wi < 70*336)
    (hpair : pairCase a b (applyAut (autImgs.getD (wi%336) []) (chainPlaneRep (wi/336)).1)
      (applyAut (autImgs.getD (wi%336) []) (chainPlaneRep (wi/336)).2.1) = true) :
    eff.getD (wi/336) 0 ≤ liveF (famT D m) (vec 8 a) (vec 8 b) := by
  have ho : wi/336 < 70 := by omega
  have himg : autImgs.getD (wi%336) [] ∈ autImgs := getD_mem_of_lt [] (by
    rw [autImgs_length]
    exact Nat.mod_lt _ (by decide))
  have h := (hB D hD m).2 (wi/336) ho _ himg
  unfold chainPlaneValue at h
  rw [liveF_of_plane_eq (famT D m) _ _ (vec 8 a) (vec 8 b) (plane_of_pairCase hpair)] at h
  exact h

theorem plane_weight_identity {r : ℕ} (f : Fin r → Fin 8 → F2) (x y : Fin 8 → F2) :
    wtF f x + wtF f y + wtF f (x+y) = 2*liveF f x y := by
  have h := wt_pair f x y
  have hl := liveF_eq f x y
  rw [add_comm y x] at h
  omega

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.chain_initial
#print axioms Sl3Rank.Sl3.chain_point_upgrade_transport
