import sl3_F_2.rank4_low_direction18.PencilCoverage
import sl3_F_2.rank4_low_direction18.SortedPlane

namespace Sl3Rank.Sl3.Rank4LowDirection
open Matrix Finset Bits Sl3Rank.Sat.SharedCounters CommonPlanes LowWeightDirections TriangleFreeResidual
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000

/-- The complete actual pencil floors and plane65T8 forbid a six-triple in a
family whose rank-four point weights are all at least seven. -/
theorem no_six_triple (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hHigh : HighRank4 D) : NoSixTriple D.a := by
  intro x y hne hx6 hy6 hsum6
  change D.wt1 x=6 at hx6
  change D.wt1 y=6 at hy6
  change D.wt1 (x+y)=6 at hsum6
  obtain ⟨a,ha,hea⟩ := exists_vec 8 x
  obtain ⟨b,hb,heb⟩ := exists_vec 8 y
  have ha0 : a≠0 := by intro hh;rw [hh,vec_zero] at hea;rw [← hea,weight_zero] at hx6;omega
  have hb0 : b≠0 := by intro hh;rw [hh,vec_zero] at heb;rw [← heb,weight_zero] at hy6;omega
  have hab : a≠b := by intro he;apply hne;rw [← hea,← heb,he]
  have hw : ∀ z∈[a,b,a ^^^ b],D.wt1 (vec 8 z)=6 := by
    intro z hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl | rfl | rfl
    · rwa [hea]
    · rwa [heb]
    · rwa [vec_xor,hea,heb]
  let s := sortedPlane a b
  obtain ⟨hs0,hsxy,hsyz,hsz,hxor,hsx,hsy,hszz⟩ := sorted_facts a b ha hb ha0 hb0 hab
  have wsx : D.wt1 (vec 8 s.1)=6 := hw _ hsx
  have wsy : D.wt1 (vec 8 s.2.1)=6 := hw _ hsy
  have wsz : D.wt1 (vec 8 s.2.2)=6 := hw _ hszz
  have hsxor : s.2.1<s.1 ^^^ s.2.1 := by rw [hxor];exact hsyz
  obtain ⟨p,hp,hpx,hpy⟩ := pencil_exists hs0 hsxy (by omega) hsxor
  have hpready := List.all_eq_true.1 pencils18_ready p hp
  have hpgeom : p.geometryOK=true := by
    have hh : p.geometryOK=true ∧ p.boundsOK=true := by simpa only [PencilRec.ready,Bool.and_eq_true] using hpready
    exact hh.1
  have hpz : p.z=s.2.2 := by
    have hh := of_decide_eq_true hpgeom
    obtain ⟨_,_,_,_,_,_,_,_,_,_,_,he⟩ := hh
    rw [he,hpx,hpy,hxor]
  have hpx6 : D.wt1 (vec 8 p.x)=6 := by rwa [hpx]
  have hpy6 : D.wt1 (vec 8 p.y)=6 := by rwa [hpy]
  have hpz6 : D.wt1 (vec 8 p.z)=6 := by rwa [hpz]
  have h4x : p.x∉rank4 := by intro hr;have h:=hHigh p.x hr;rw [hpx6] at h;omega
  have h4y : p.y∉rank4 := by intro hr;have h:=hHigh p.y hr;rw [hpy6] at h;omega
  have h4z : p.z∉rank4 := by intro hr;have h:=hHigh p.z hr;rw [hpz6] at h;omega
  rcases pencil_low_alternative p hp h4x h4y h4z with hbnd | ⟨c,hc,h65,hd⟩
  · have hh := p.threshold_sound D hD 0 hpgeom (fun _ => 6) (2*p.bound-19) 0 0 (by change 6+6+6+((2*p.bound-19)+0+0)+1=2*p.bound;omega)
    simp only [rawWeight,ite_true,hpx6,hpy6,hpz6] at hh
    rcases hh with hh | hh | hh <;> omega
  · have hh := (c.plane65_weight_eight hc h65 D hD p.x hd).1
    rw [hpx6] at hh
    omega

end Sl3Rank.Sl3.Rank4LowDirection
#print axioms Sl3Rank.Sl3.Rank4LowDirection.no_six_triple
