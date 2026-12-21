import sl3_F_2.rank4_low_direction18.SectionChecks
import sl3_F_2.rank4_low_direction18.LowChecks

namespace Sl3Rank.Sl3.Rank4LowDirection
open Matrix Finset Bits Sl3Rank.Sat.SharedCounters CommonPlanes
set_option maxHeartbeats 100000000
set_option maxRecDepth 1000000

theorem pencil_pair_coverage : (pencils18.map fun p => (p.x,p.y))=allPairs := by rfl

theorem pair_mem {x y : ℕ} (hx0 : 0<x) (hxy : x<y) (hy : y<256) (hyxor : y<x ^^^ y) :
    (x,y)∈allPairs := by
  have hx : x<256 := by omega
  have hc := List.all_eq_true.1 sections_checked x (List.mem_range.2 hx)
  have hm := List.all_eq_true.1 hc y (List.mem_range.2 hy)
  rw [if_pos (show 0<x ∧ x<y ∧ y<x ^^^ y from ⟨hx0,hxy,hyxor⟩)] at hm
  have hym : y∈sections.getD x [] := by simpa using hm
  unfold allPairs
  exact List.mem_flatMap.2 ⟨x,List.mem_range.2 hx,List.mem_map.2 ⟨y,hym,rfl⟩⟩

theorem pencil_exists {x y : ℕ} (hx0 : 0<x) (hxy : x<y) (hy : y<256) (hyxor : y<x ^^^ y) :
    ∃ p∈pencils18,p.x=x ∧ p.y=y := by
  have hm := pair_mem hx0 hxy hy hyxor
  rw [← pencil_pair_coverage] at hm
  obtain ⟨p,hp,he⟩ := List.mem_map.1 hm
  exact ⟨p,hp,Prod.mk.inj he⟩

theorem pencil_low_alternative (p : PencilRec) (hp : p∈pencils18)
    (h4x : p.x∉rank4) (h4y : p.y∉rank4) (h4z : p.z∉rank4) :
    10≤p.bound ∨ ∃ c∈commonPlanes,c.plane65=true ∧ p.x∈c.regular := by
  have hh := List.all_eq_true.1 pencil_low_checked p hp
  simp only [PencilLowOK,Bool.or_eq_true,decide_eq_true_eq,h4x,h4y,h4z,false_or] at hh
  rcases hh with h | h
  · exact Or.inl h
  · obtain ⟨c,hc,he⟩ := List.any_eq_true.1 h
    simp only [Bool.and_eq_true,decide_eq_true_eq] at he
    exact Or.inr ⟨c,hc,he⟩

end Sl3Rank.Sl3.Rank4LowDirection
#print axioms Sl3Rank.Sl3.Rank4LowDirection.pencil_pair_coverage
#print axioms Sl3Rank.Sl3.Rank4LowDirection.pencil_low_alternative
