import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseDomainChecks
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseDomainOrigins

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def fullBaseSpan (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (side : Bool) (t : Fin 12) : Submodule F2 (Fin 8 → F2) :=
  Submodule.span F2 (Set.range fun j : Fin 7=>vec 8 (basisRows (contextId i ch side t) j))

/-- Every row used for full-domain extraction is an original zero evaluation. -/
theorem original_context_zero_evaluations (i : Fin 14)
    (ch : Fin (2^(nearPoints14 i).length))
    (af cf : Fin 12 → Fin 8 → F2)
    (hbase : OriginalBaseConditions (representativeProfiles14 i) af cf)
    (hnear : ∀ (j : Fin (nearPoints14 i).length) (t : Fin 12),
      vec 4 ((representativeProfiles14 i t).val+1) ⬝ᵥvec 4 ((nearPoint14 i j).val+1)=1 →
      ∀ z∈radical tau (canonicalPoint ((nearPoint14 i j).val+1)),
        (if bitF ch.val j.val=1 then af t else cf t) ⬝ᵥz=0)
    (side : Bool) (t : Fin 12) (j : Fin 8) :
    (if side then af t else cf t) ⬝ᵥvec 8 (constraintsRows (contextId i ch side t) j)=0 := by
  rcases all6624_context_zero_origins i ch side t j with h0 | h64 | ⟨u,k,hcode,hactive,hway⟩
  · rw [h0,vec_zero,dotProduct_zero]
  · rw [h64]
    cases side with
    | false => simpa only [Bool.false_eq_true,ite_false] using (hbase.point_zero t).2
    | true => simpa only [ite_true] using (hbase.point_zero t).1
  · rw [hcode]
    have hz : vec 8 (actualRadicalBasis u k)∈radical tau (canonicalPoint (u.val+1)) :=
      mem_radical.2 (actual_radical_basis_valid u k)
    rcases hway with htight | ⟨a,hu,hside⟩
    · have h:=hbase.tight u htight t hactive _ hz
      cases side with
      | false => simpa only [Bool.false_eq_true,ite_false] using h.2
      | true => simpa only [ite_true] using h.1
    · have h:=hnear a t (by simpa only [hu] using hactive) _ (by simpa only [hu] using hz)
      cases side with
      | false =>
        have hb : ¬bitF ch.val a.val=1 := fun hh=>Bool.false_ne_true (hside.1 hh)
        simpa only [hb,ite_false,Bool.false_eq_true] using h
      | true =>
        have hb : bitF ch.val a.val=1 := hside.2 rfl
        simpa only [hb,ite_true] using h

/-- Full original factors enter the exact displayed base spaces. -/
theorem original_context_mem_full_base_span (i : Fin 14)
    (ch : Fin (2^(nearPoints14 i).length))
    (af cf : Fin 12 → Fin 8 → F2)
    (hbase : OriginalBaseConditions (representativeProfiles14 i) af cf)
    (hnear : ∀ (j : Fin (nearPoints14 i).length) (t : Fin 12),
      vec 4 ((representativeProfiles14 i t).val+1) ⬝ᵥvec 4 ((nearPoint14 i j).val+1)=1 →
      ∀ z∈radical tau (canonicalPoint ((nearPoint14 i j).val+1)),
        (if bitF ch.val j.val=1 then af t else cf t) ⬝ᵥz=0)
    (side : Bool) (t : Fin 12) :
    (if side then af t else cf t)∈fullBaseSpan i ch side t := by
  let d:=contextId i ch side t
  let v:=if side then af t else cf t
  have hv : domainC d*ᵥv=0 := by
    ext j
    change vec 8 (constraintsRows d j) ⬝ᵥv=0
    rw [dotProduct_comm]
    exact original_context_zero_evaluations i ch af cf hbase hnear side t j
  exact Sl3Rank.Sem12FullDomainFactorization.mem_column_span_of_zero_evaluations
    (domainB d) (domainL d) (domainR d) (domainC d)
    (all150_full_domain_factorizations d) v hv

/-- A single global near choice puts both unchanged full outer factors in
their exact literal base domains, at every original selected slot. -/
theorem actual_original_profile14_full_base_domains {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 14)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 i t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0) :
    ∃ ch : Fin (2^(nearPoints14 i).length),∀ t,
      D.a (e t)∈fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t := by
  have hbase:=original_selected_base_conditions D hD e (representativeProfiles14 i) hq hout
  obtain ⟨ch,hnear⟩:=original_profile14_near_orientation D hD e i hq hout
  refine ⟨ch,fun t=>⟨?_,?_⟩⟩
  · exact original_context_mem_full_base_span i ch _ _ hbase hnear true t
  · exact original_context_mem_full_base_span i ch _ _ hbase hnear false t

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.original_context_zero_evaluations
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.original_context_mem_full_base_span
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_original_profile14_full_base_domains
