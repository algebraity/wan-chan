import sl3_F_2.multiset_floor_chain.DomainApplication
namespace Sl3Rank.Sl3
open Bits Matrix PC
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem live3_zero_eq_live {r : ℕ} (f : Fin r → Fin 8 → F2) (x y : Fin 8 → F2) :
    live3F f x y 0 = liveF f x y := by
  simp [live3F,liveF]

def dDomainOK (fl eff : List ℕ) (p : DomainProfile) (witnesses : List ℕ) : Bool :=
  decide (p.y=0) && (List.range 256).all (fun i =>
    if 0 < p.low.getD i 0 then
      let wi := witnesses.getD i 0
      decide (0 < i ∧ i < 256 ∧ 0 < (p.x ^^^ i) ∧ (p.x ^^^ i) < 256 ∧ wi < 70*336 ∧
        (p.L+p.low.getD i 0 ≤ eff.getD (wi/336) 0 ∨
        2*(p.L+p.low.getD i 0) ≤ p.L+chainPointFloor fl i+chainPointFloor fl (p.x ^^^ i)+1)) &&
      pairCase p.x i (applyAut (autImgs.getD (wi%336) []) (chainPlaneRep (wi/336)).1)
        (applyAut (autImgs.getD (wi%336) []) (chainPlaneRep (wi/336)).2.1) &&
      spanEqOK [p.x,i,0] [p.x,p.y,i]
    else true)

theorem dDomain_excludes (fl eff : List ℕ) (hB : ChainBounds fl eff)
    (p : DomainProfile) (hp : domainProfileOK p = true) (witnesses : List ℕ)
    (hg : dDomainOK fl eff p witnesses = true)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17) (hD : D.eval = T) (m : Fin 3)
    (hL : wtF (famT D m) (vec 8 p.x) = p.L) : False := by
  simp only [dDomainOK,Bool.and_eq_true] at hg
  have hy := of_decide_eq_true hg.1
  have hgeom : ∀ i : Fin 256, 0 < p.lowAt i → spanEqOK [p.x,i,0] [p.x,p.y,i] = true := by
    intro i hi
    have h := List.all_eq_true.1 hg.2 i (List.mem_range.2 i.2)
    change (if 0 < p.lowAt i then _ else true) = true at h
    simp only [hi,ite_true,Bool.and_eq_true] at h
    exact h.2
  apply domainProfile_excludes p hp (famT D m) (fun i => (p.x,i,0))
    (fun i => p.L+p.lowAt i)
  · rw [hy,vec_zero,liveF_zero_eq_wt]
    exact hL
  · exact hgeom
  · intro i hi
    rfl
  · intro i hi
    have h := List.all_eq_true.1 hg.2 i (List.mem_range.2 i.2)
    change (if 0 < p.lowAt i then _ else true) = true at h
    simp only [hi,ite_true,Bool.and_eq_true] at h
    obtain ⟨hi0,hi256,hxi0,hxi256,hwi,harith⟩ := of_decide_eq_true h.1.1
    rw [vec_zero,live3_zero_eq_live]
    change p.L+p.low.getD i 0 ≤ liveF (famT D m) (vec 8 p.x) (vec 8 i)
    rcases harith with ha | ha
    · exact ha.trans (chain_plane_floor fl eff hB D hD m p.x i _ hwi h.1.2)
    · have h1 := (hB D hD m).1 i hi256 (by omega)
      have h2 := (hB D hD m).1 (p.x ^^^ i) hxi256 (by omega)
      have hw := plane_weight_identity (famT D m) (vec 8 p.x) (vec 8 i)
      rw [← vec_xor,hL] at hw
      omega
end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.dDomain_excludes
