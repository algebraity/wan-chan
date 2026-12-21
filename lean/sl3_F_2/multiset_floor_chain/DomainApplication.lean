import sl3_F_2.multiset_floor_chain.DomainLocal
import sl3_F_2.multiset_floor_chain.DomainData
import sl3_F_2.multiset_floor_chain.UApplication

namespace Sl3Rank.Sl3
open Bits Finset Matrix PC
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

structure DomainProfile where
  x : ℕ
  y : ℕ
  L : ℕ
  cert : DomainMomentCert
  low : List ℕ

def DomainProfile.lowAt (p : DomainProfile) (i : Fin 256) : ℕ := p.low.getD i 0

def domainProfileOK (p : DomainProfile) : Bool :=
  decide (p.cert.n+p.L=17 ∧ p.cert.minZero=0 ∧ ∀ k : Fin (p.cert.n+1),
    ((univ.filter fun i : Fin 256 => p.lowAt i ≤ k).card : ℤ) ≤ p.cert.prefixes.getD k 0) &&
  domainMomentCertOK p.cert

theorem domainProfile_excludes (p : DomainProfile) (hp : domainProfileOK p = true)
    (f : Fin 17 → Fin 8 → F2)
    (basis : Fin 256 → ℕ × ℕ × ℕ) (ubound : Fin 256 → ℕ)
    (hL : liveF f (vec 8 p.x) (vec 8 p.y) = p.L)
    (hgeom : ∀ i, 0 < p.lowAt i → spanEqOK [(basis i).1,(basis i).2.1,(basis i).2.2] [p.x,p.y,i] = true)
    (harith : ∀ i, 0 < p.lowAt i → p.L+p.lowAt i ≤ ubound i)
    (hU : ∀ i, 0 < p.lowAt i → ubound i ≤ live3F f
      (vec 8 (basis i).1) (vec 8 (basis i).2.1) (vec 8 (basis i).2.2)) : False := by
  simp only [domainProfileOK,Bool.and_eq_true] at hp
  obtain ⟨hn,hzero,hcount⟩ := of_decide_eq_true hp.1
  apply domain_excludes_live f p.x p.y p.L p.cert.n p.lowAt basis ubound
    (fun k => p.cert.prefixes.getD k 0) (fun k => p.cert.lambda.getD k 0) p.cert.mu
    hL hn hgeom harith hU
  · intro k hk
    exact hcount ⟨k,by omega⟩
  · simpa only [domainMomentCertOK,hzero] using hp.2

def qDomainOK (p : DomainProfile) (apps : List UApplication) (indices : List ℕ) : Bool :=
  (List.range 256).all (fun i =>
    if 0 < p.low.getD i 0 then
      let idx := indices.getD i 0
      let a := apps.getD idx ⟨0,0,false,0,0⟩
      decide (idx < apps.length ∧ p.L+p.low.getD i 0 ≤ a.bound) &&
        spanEqOK [a.g.a,a.g.b,a.g.c] [p.x,p.y,i]
    else true)

theorem qDomain_excludes (fl eff : List ℕ) (hB : ChainBounds fl eff) (hC3 : C3Bounds)
    (p : DomainProfile) (hp : domainProfileOK p = true)
    (apps : List UApplication) (happs : apps.all (uApplicationOK fl eff) = true)
    (indices : List ℕ) (hg : qDomainOK p apps indices = true)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17) (hD : D.eval = T) (m : Fin 3)
    (hL : liveF (famT D m) (vec 8 p.x) (vec 8 p.y) = p.L) : False := by
  let app := fun i : Fin 256 => apps.getD (indices.getD i 0) ⟨0,0,false,0,0⟩
  have hx : ∀ i, 0 < p.lowAt i →
      indices.getD i 0 < apps.length ∧ p.L+p.lowAt i ≤ (app i).bound ∧
      spanEqOK [(app i).g.a,(app i).g.b,(app i).g.c] [p.x,p.y,i] = true := by
    intro i hi
    have h := List.all_eq_true.1 hg i (List.mem_range.2 i.2)
    simp only [qDomainOK] at hg
    change (if 0 < p.lowAt i then _ else true) = true at h
    simp only [hi,ite_true,Bool.and_eq_true,decide_eq_true_eq] at h
    exact ⟨h.1.1,h.1.2,h.2⟩
  apply domainProfile_excludes p hp (famT D m)
    (fun i => ((app i).g.a,(app i).g.b,(app i).g.c)) (fun i => (app i).bound) hL
  · intro i hi
    exact (hx i hi).2.2
  · intro i hi
    exact (hx i hi).2.1
  · intro i hi
    apply uApplication_sound fl eff hB hC3 (app i)
    · exact List.all_eq_true.1 happs (app i)
        (getD_mem_of_lt (⟨0,0,false,0,0⟩ : UApplication) (hx i hi).1)
    · exact hD

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.domainProfile_excludes
#print axioms Sl3Rank.Sl3.qDomain_excludes
