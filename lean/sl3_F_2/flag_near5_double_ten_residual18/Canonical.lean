import sl3_F_2.flag_near5_double_ten_residual18.ActualCube

namespace Sl3Rank.Sl3.FlagDoubleTen
open Matrix Finset Bits PC FlagFour DoubleTen
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000

/-- The actual canonical commuting double trigger leaves only three terms for
one of the complete six-coefficient residual family, which is impossible. -/
theorem canonical_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (hay : D.wt1 (vec 8 2)=5) : False := by
  classical
  have hx : 1∈flagsL := by decide +kernel
  have hy : 2∈flagsL := by decide +kernel
  have hcomm : vec 8 2∈radical tau (vec 8 1) := by
    rw [mem_radical];decide +kernel
  have hprof := FlagCross.cross_trigger_profiles (by omega) D hD 1 2 hx hy (by decide) hcomm ha hc hay
  have hblocks := FlagCross.cross_block_sets D hD 1 2 hx hy (by decide) hcomm ha hc hay
  let I := activeSlots D.a (vec 8 1)
  let J := activeSlots D.a (vec 8 2)
  let Z := activeSlots D.b (vec 8 3)
  let R := univ\(I∪J∪Z)
  have headd : vec 8 1+vec 8 2=vec 8 3 := by decide +kernel
  rw [headd] at hblocks
  obtain ⟨hI,hJ,hZ,hIJ,hIZ,hJZ,_,_,_,_,hR⟩ := hblocks
  let e : Fin 3 ≃ R := (Fintype.equivFinOfCardEq (show Fintype.card R=3 by rw [Fintype.card_coe];exact hR)).symm
  let DR : Decomp (Fin 4) (Fin 4) (Fin 4) 3 :=
    ⟨fun t => K*ᵥ D.a (e t),fun t => K*ᵥ D.b (e t),fun t => K*ᵥ D.c (e t)⟩
  let F : Fin 18 → T4 := fun t i j k => (K*ᵥ D.a t) i*(K*ᵥ D.b t) j*(K*ᵥ D.c t) k
  have hRsum (i j k : Fin 4) : DR.eval i j k=∑ t∈R,F t i j k := by
    calc
      _ = ∑ t : R,F t i j k := Equiv.sum_comp e (fun t : R => F t i j k)
      _ = _ := Finset.sum_coe_sort R (fun t : Fin 18 => F t i j k)
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  obtain ⟨uX,hX⟩ := frame_cube_coefficients D hD 0 ha hc
  obtain ⟨uY,hY⟩ := frame_cube_coefficients D.swap23 h23 1 hay hprof.2.1
  obtain ⟨uZ,hZcube⟩ := frame_cube_coefficients D.swap12 h12 2 hprof.2.2.2.2.1 hprof.2.2.2.2.2
  let QX := orientedBig 0 (frameCube D 1)
  let QY := orientedBig 1 (frameCube D.swap23 2)
  let QZ := orientedBig 2 (frameCube D.swap12 3)
  have hXsum (i j k : Fin 4) : QX i j k=∑ t∈I,F t i j k :=
    Finset.sum_coe_sort I (fun t : Fin 18 => F t i j k)
  have hYsum (i j k : Fin 4) : QY i j k=∑ t∈J,F t i j k := by
    change (∑ t : J,(K*ᵥ D.a t) i*(K*ᵥ D.c t) k*(K*ᵥ D.b t) j)=_
    rw [Finset.sum_coe_sort J (fun t : Fin 18 => (K*ᵥ D.a t) i*(K*ᵥ D.c t) k*(K*ᵥ D.b t) j)]
    apply sum_congr rfl
    intro t _
    dsimp only [F]
    ring
  have hZsum (i j k : Fin 4) : QZ i j k=∑ t∈Z,F t i j k := by
    change (∑ t : Z,(K*ᵥ D.b t) j*(K*ᵥ D.a t) i*(K*ᵥ D.c t) k)=_
    rw [Finset.sum_coe_sort Z (fun t : Fin 18 => (K*ᵥ D.b t) j*(K*ᵥ D.a t) i*(K*ᵥ D.c t) k)]
    apply sum_congr rfl
    intro t _
    dsimp only [F]
    ring
  have hFull : tau.map K K K=QX+QY+QZ+DR.eval := by
    funext i j k
    have he := congrArg (fun T : T4 => T i j k) (D.eval_map K K K)
    rw [hD] at he
    have hsum : (∑ t : Fin 18,F t i j k)=
        (∑ t∈I,F t i j k)+(∑ t∈J,F t i j k)+(∑ t∈Z,F t i j k)+(∑ t∈R,F t i j k) := by
      have hs := sum_sdiff (f := fun t => F t i j k) (subset_univ (I∪J∪Z))
      rw [sum_union (disjoint_union_left.2 ⟨hIZ,hJZ⟩),sum_union hIJ] at hs
      change (∑ t∈R,F t i j k)+((∑ t∈I,F t i j k)+(∑ t∈J,F t i j k)+(∑ t∈Z,F t i j k))=
        ∑ t : Fin 18,F t i j k at hs
      calc
        _ = _ := hs.symm
        _ = _ := by abel
    change (∑ t : Fin 18,F t i j k)=(tau.map K K K) i j k at he
    rw [← he,hsum,← hXsum,← hYsum,← hZsum,← hRsum]
    rfl
  let u : Fin 6 → F2 := ![uX 0,uX 1,uY 0,uY 1,uZ 0,uZ 1]
  have hres : DR.eval=residualFamily u := by
    funext i j k
    have he := congrArg (fun T : T4 => T i j k) hFull
    rw [actual_K_tensor] at he
    change tensor 0 i j k=QX i j k+QY i j k+QZ i j k+DR.eval i j k at he
    have hxv := congrArg (fun T : T4 => T i j k) hX
    have hyv := congrArg (fun T : T4 => T i j k) hY
    have hzv := congrArg (fun T : T4 => T i j k) hZcube
    change QX i j k=_ at hxv
    change QY i j k=_ at hyv
    change QZ i j k=_ at hzv
    rw [hxv,hyv,hzv] at he
    dsimp only [residualFamily]
    rw [he]
    norm_num [u,Fin.sum_univ_succ,basisIndex]
    ring_nf <;> simp only [show (2 : F2)=0 from rfl,mul_zero,zero_add]
  exact residual_family_no_three u DR hres

end Sl3Rank.Sl3.FlagDoubleTen
#print axioms Sl3Rank.Sl3.FlagDoubleTen.canonical_impossible
