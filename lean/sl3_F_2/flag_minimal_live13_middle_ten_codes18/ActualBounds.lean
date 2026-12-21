import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CountBounds
import sl3_F_2.pencil_capacity18.Records
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits PC Sat.SharedCounters
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000

def CoverPencil.record (p : CoverPencil) : PencilRec := ⟨p.a,p.b,p.c,p.bound,p.witness⟩

theorem point_geometry_checked : ∀ p∈coverPoints,
    p.physical=physical p.input ∧ p.physical<256 ∧
    rankRows 8 (List.ofFn (contrRows p.physical))=p.floor := by decide +kernel

theorem pencil_geometry_checked : ∀ p∈coverPencils,
    physical p.x=p.a ∧ physical p.y=p.b ∧ physical p.z=p.c ∧
    vec 8 p.a+vec 8 p.b=vec 8 p.c ∧ p.record.geometryOK=true ∧ p.bound≤13 := by
  decide +kernel

theorem fast_multiplicity_weight (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (u : Fin 16) :
    fastIncidence (multiplicity E) u=E.wt1 (vec 4 u.val) := by
  rw [fastIncidence_eq,weight_multiplicities]
  rfl

theorem actual_point_bounds (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (e : Fin 13 ≃ selected D)
    (ha : ∀ t,E.a t=R*ᵥ D.b (e t)) :
    ∀ p∈coverPoints,p.floor≤fastIncidence (multiplicity E) p.input := by
  intro p hp
  obtain ⟨he,hlt,hr⟩ := point_geometry_checked p hp
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hf := D.swap12.rank_contract1_le_wt1 (vec 8 p.physical)
  rw [h12,rank_contract1_vec,hr] at hf
  rw [fast_multiplicity_weight,extracted_mask_weight D E e ha,← he]
  exact hf

theorem actual_pencil_bounds (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (e : Fin 13 ≃ selected D)
    (ha : ∀ t,E.a t=R*ᵥ D.b (e t)) (hn : ∀ t,E.a t≠0) :
    ∀ p∈coverPencils,zeroCount (multiplicity E) p≤13-p.bound := by
  intro p hp
  obtain ⟨hx,hy,hz,hadd,hgeo,hb⟩ := pencil_geometry_checked p hp
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hf := p.record.plane_bound hgeo
  have hw := D.swap12.weight_sum_ge (vec 8 p.a) (vec 8 p.b)
  rw [h12,hadd] at hw
  have hweights : 2*p.bound≤D.wt2 (vec 8 p.a)+D.wt2 (vec 8 p.b)+D.wt2 (vec 8 p.c) :=
    (Nat.mul_le_mul_left 2 hf).trans hw
  have hid := pencil_count_identity (multiplicity E) (multiplicity_zero E hn) (multiplicity_total E) p hp
  simp only [fast_multiplicity_weight,extracted_mask_weight D E e ha,hx,hy,hz] at hid
  omega

theorem actual_neighbor_bounds (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (e : Fin 13 ≃ selected D)
    (ha : ∀ t,E.a t=R*ᵥ D.b (e t)) :
    ∀ q∈([2,3,4,5] : List (Fin 16)),fastIncidence (multiplicity E) q≠5 := by
  have hn := (canonical_profile D hD hl).2.2.2.2.2
  intro q hq
  rw [fast_multiplicity_weight,extracted_mask_weight D E e ha]
  apply hn
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl | rfl | rfl | rfl <;> decide +kernel

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.actual_pencil_bounds
#print axioms Sl3Rank.Sl3.FlagTenCodes.actual_neighbor_bounds
