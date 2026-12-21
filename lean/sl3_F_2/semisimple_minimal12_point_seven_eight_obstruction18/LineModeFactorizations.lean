import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeData

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits Sem12EncodedFullFactorization
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

theorem all150_line_original_constraint_rows : ∀ (d : Fin 150) (j : Fin 8),
    lineOriginalConstraintRows d j=Sem12SevenEightBaseDomains.constraintsRows d j := by
  decide +kernel

theorem all15_line_base_context_ids : ∀ (k : Fin 15) (side : Bool) (t : Fin 12),
    caseBaseContextId k side t=Sem12SevenEightBaseDomains.contextId
      (Sem12SevenEightBaseDomains.remainingProfile k)
      (Sem12SevenEightBaseDomains.remainingNearChoice k) side t := by
  decide +kernel

theorem all150_line_domain_basis_entries : ∀ (d : Fin 150) (a : Fin 7) (i : Fin 8),
    bitF (lineBRowCodes d i) a.val=bitF (lineBasisRows d a) i.val := by decide +kernel

theorem all150_line_domain_basis_columns (d : Fin 150) (a : Fin 7) :
    (lineDomainB d)ᵀ a=vec 8 (lineBasisRows d a) := by
  ext i
  exact all150_line_domain_basis_entries d a i

theorem all150_line_domain_packed_rows : ∀ (d : Fin 150) (i : Fin 8),
    xorSel (lineBRowCodes d i) (fun j=>lineLRowCodes d ⟨j%7,by omega⟩) 7 ^^^
      xorSel (lineRRowCodes d i) (fun j=>lineCRowCodes d ⟨j%8,by omega⟩) 8=2^i.val := by
  decide +kernel

theorem all150_line_domain_full_factorizations (d : Fin 150) :
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      lineDomainB d*lineDomainL d+lineDomainR d*lineDomainC d := by
  have hh:=full_identity_of_eight_packed_rows
    (fun j=>lineBRowCodes d ⟨j%8,by omega⟩)
    (fun j=>lineLRowCodes d ⟨j%7,by omega⟩)
    (fun j=>lineRRowCodes d ⟨j%8,by omega⟩)
    (fun j=>lineCRowCodes d ⟨j%8,by omega⟩)
    (by intro i hi;simpa only [Nat.mod_eq_of_lt hi] using all150_line_domain_packed_rows d ⟨i,hi⟩)
  simpa [lineDomainB,lineDomainL,lineDomainR,lineDomainC,mat8,Nat.mod_eq_of_lt] using hh

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all150_line_original_constraint_rows
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all15_line_base_context_ids
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all150_line_domain_basis_entries
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all150_line_domain_basis_columns
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all150_line_domain_packed_rows
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all150_line_domain_full_factorizations
