import sl3_F_2.triangle_free_min6_residual18.MissingData

namespace Sl3Rank.TriangleFreeResidual.MissingTransport
open Finset Matrix Bits
set_option maxHeartbeats 12000000
set_option maxRecDepth 100000

def allMissing : List (List ℕ) := (List.range 13).flatMap fun a =>
  (List.range' (a+1) (13-a)).flatMap fun b =>
    (List.range' (b+1) (14-b)).flatMap fun c =>
      (List.range' (c+1) (15-c)).map fun d => [a,b,c,d]

theorem record_missing_lists : records.map Rec.missing=allMissing := by decide +kernel

theorem sorted_quad_mem (a b c d : ℕ) (hab : a<b) (hbc : b<c) (hcd : c<d) (hd : d<16) :
    [a,b,c,d]∈allMissing := by
  have ha : a≤13 := by omega
  have hb : b≤14 := by omega
  have hc : c≤15 := by omega
  have hsa : 13-a+a=13 := Nat.sub_add_cancel ha
  have hsb : 14-b+b=14 := Nat.sub_add_cancel hb
  have hsc : 15-c+c=15 := Nat.sub_add_cancel hc
  unfold allMissing
  apply List.mem_flatMap.2
  refine ⟨a,List.mem_range.2 (by omega),?_⟩
  apply List.mem_flatMap.2
  refine ⟨b,List.mem_range'.2 ⟨b-(a+1),by omega,by omega⟩,?_⟩
  apply List.mem_flatMap.2
  refine ⟨c,List.mem_range'.2 ⟨c-(b+1),by omega,by omega⟩,?_⟩
  exact List.mem_map.2 ⟨d,List.mem_range'.2 ⟨d-(c+1),by omega,by omega⟩,rfl⟩

/-- Every four-element missing set is one of the exact table entries. -/
theorem missing_covered (M : Finset (Fin 16)) (hc : M.card=4) :
    ∃ r∈records,r.missing.toFinset=M.image Fin.val := by
  let e := M.orderEmbOfFin hc
  have h01 : (e 0).val<(e 1).val := e.strictMono (by decide : (0 : Fin 4)<1)
  have h12 : (e 1).val<(e 2).val := e.strictMono (by decide : (1 : Fin 4)<2)
  have h23 : (e 2).val<(e 3).val := e.strictMono (by decide : (2 : Fin 4)<3)
  have hh := sorted_quad_mem (e 0).val (e 1).val (e 2).val (e 3).val h01 h12 h23 (e 3).isLt
  rw [← record_missing_lists] at hh
  obtain ⟨r,hr,he⟩ := List.mem_map.1 hh
  refine ⟨r,hr,?_⟩
  rw [he]
  ext n
  simp only [List.mem_toFinset,List.mem_cons,List.mem_singleton,List.not_mem_nil,or_false]
  constructor
  · intro hn
    rcases hn with h0 | h1 | h2 | h3
    · exact mem_image.2 ⟨e 0,orderEmbOfFin_mem M hc 0,h0.symm⟩
    · exact mem_image.2 ⟨e 1,orderEmbOfFin_mem M hc 1,h1.symm⟩
    · exact mem_image.2 ⟨e 2,orderEmbOfFin_mem M hc 2,h2.symm⟩
    · exact mem_image.2 ⟨e 3,orderEmbOfFin_mem M hc 3,h3.symm⟩
  · intro hn
    obtain ⟨j,hj,rfl⟩ := mem_image.1 hn
    have hj' : j∈Set.range e := by rw [Finset.range_orderEmbOfFin M hc];exact hj
    obtain ⟨i,rfl⟩ := hj'
    fin_cases i <;> simp

end Sl3Rank.TriangleFreeResidual.MissingTransport
#print axioms Sl3Rank.TriangleFreeResidual.MissingTransport.missing_covered
