import sl3_F_2.flag_near5_line_block18.RankFiveLine
import sl3_F_2.flag_near5_line_block18.PlaneCover

namespace Sl3Rank.AltThree.FlagLine
open Matrix Finset Bits GroupProjection
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def coefficient (a c L : V3) : F2 := if a=0 then 0 else L ⬝ᵥ c

def aggregate {ι : Type*} [Fintype ι] (S : Finset ι) (a b c : ι → V3) (L : V3) : V3 :=
  ∑ t∈S,coefficient (a t) (c t) L • b t

theorem pair_decompose (α a c : V3) (r : Fin 7) (ha : a=0 ∨ a=α)
    (hc : vec 3 (r.val+1) ⬝ᵥ c=0) (i k : Fin 3) :
    a i*c k=α i*(coefficient a c (coord r 0)*planeA r k+coefficient a c (coord r 1)*planeC r k) := by
  rcases ha with hzero | he
  · simp [hzero,coefficient]
  · by_cases hz : a=0
    · simp [hz,coefficient]
    · simp only [coefficient,if_neg hz]
      have hh := congrFun (plane_decompose r c hc) k
      change c k=(coord r 0 ⬝ᵥ c)*planeA r k+(coord r 1 ⬝ᵥ c)*planeC r k at hh
      rw [he,hh]

 theorem line_plane_sum {ι : Type*} [Fintype ι] (S : Finset ι) (a b c : ι → V3)
    (α : V3) (r : Fin 7) (ha : ∀ t∈S,a t=0 ∨ a t=α)
    (hc : ∀ t∈S,vec 3 (r.val+1) ⬝ᵥ c t=0) (i j k : Fin 3) :
    (∑ t∈S,a t i*b t j*c t k)=
      α i*(aggregate S a b c (coord r 0) j*planeA r k+aggregate S a b c (coord r 1) j*planeC r k) := by
  have he : (∑ t∈S,a t i*b t j*c t k)=∑ t∈S,
      α i*(coefficient (a t) (c t) (coord r 0)*b t j*planeA r k+
        coefficient (a t) (c t) (coord r 1)*b t j*planeC r k) := by
    apply sum_congr rfl
    intro t ht
    calc
      _ = (a t i*c t k)*b t j := by ring
      _ = _ := by rw [pair_decompose α (a t) (c t) r (ha t ht) (hc t ht) i k];ring
  rw [he]
  simp only [aggregate,Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  simp only [Finset.sum_mul]
  rw [← Finset.sum_add_distrib,Finset.mul_sum]

/-- With at most six real slots, the two same-left basis products make a
rank-five augmented span impossible. Unused extra coefficients are allowed. -/
theorem compressed_impossible {n : ℕ} (hn : n≤6) (a b c : Fin (n+2) → V3)
    (hAlt : altSpace≤productSpan a c)
    (hB : Module.finrank F2 (Submodule.span F2 (Set.range b))=3)
    (hz : ∀ i j,∑ t : Fin (n+2),productVector (a t) (c t) i*b t j=0)
    (u v : Fin (n+2)) (ha : a u≠0) (hc : c u≠0) (hd : c v≠0)
    (he : a u=a v) (hne : c u≠c v) : False := by
  have hu := slot_pair_rank_bound (fun t => productVector (a t) (c t)) b hB hz
  have hl := productSpan_dim_ge_five a c hAlt
  have hP : Module.finrank F2 (productSpan a c)=5 := by
    change Module.finrank F2 (productSpan a c)+3≤n+2 at hu
    omega
  exact hne (rank_five_common_left a c hAlt hP u v ha hc hd he)

end Sl3Rank.AltThree.FlagLine
#print axioms Sl3Rank.AltThree.FlagLine.compressed_impossible
