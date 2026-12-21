import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.DerivedDomainConstraints

namespace Sl3Rank.Sl3.Sem12EncodedFullFactorization
open Matrix Finset Bits

theorem packed_identity_rows : mat8 (fun i=>2^i)=(1 : Matrix (Fin 8) (Fin 8) F2) := by
  decide +kernel

/-- Eight exact packed rows certify the full, unprojected I=BL+RC identity. -/
theorem full_identity_of_eight_packed_rows
    (brows lrows rrows crows : ℕ → ℕ)
    (hrows : ∀ i<8,
      xorSel (brows i) lrows 7 ^^^ xorSel (rrows i) crows 8=2^i) :
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      ofRows 7 (fun i : Fin 8=>brows i)*ofRows 8 (fun i : Fin 7=>lrows i)+
        mat8 rrows*mat8 crows := by
  have hh : mat8 (fun i=>xorSel (brows i) lrows 7 ^^^ xorSel (rrows i) crows 8)=
      mat8 (fun i=>2^i) := by
    ext i j
    change bitF (xorSel (brows i.val) lrows 7 ^^^ xorSel (rrows i.val) crows 8) j.val=
      bitF (2^i.val) j.val
    rw [hrows i.val i.isLt]
  calc
    (1 : Matrix (Fin 8) (Fin 8) F2)=mat8 (fun i=>2^i) := packed_identity_rows.symm
    _=mat8 (fun i=>xorSel (brows i) lrows 7 ^^^ xorSel (rrows i) crows 8) := hh.symm
    _=mat8 (fun i=>xorSel (brows i) lrows 7)+mat8 (fun i=>xorSel (rrows i) crows 8) := mat8_xor _ _
    _=ofRows 7 (fun i : Fin 8=>brows i)*ofRows 8 (fun i : Fin 7=>lrows i)+
        mat8 rrows*mat8 crows := by
      rw [mat8,ofRows_xorSel_mul,mat8,ofRows_xorSel_mul]
      rfl

end Sl3Rank.Sl3.Sem12EncodedFullFactorization
#print axioms Sl3Rank.Sl3.Sem12EncodedFullFactorization.packed_identity_rows
#print axioms Sl3Rank.Sl3.Sem12EncodedFullFactorization.full_identity_of_eight_packed_rows
