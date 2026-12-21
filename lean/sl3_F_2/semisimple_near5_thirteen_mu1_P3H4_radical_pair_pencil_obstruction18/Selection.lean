import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.Absorption
import Sl3Rank.Pencil

namespace Sl3Rank.Decomp
open Matrix Finset
set_option maxHeartbeats 3000000
variable {ι₁ ι₂ ι₃ : Type*} [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] {r m : ℕ}

/-- Restrict the first input to the physical plane spanned by x,y and retain
exactly the named original ordinary terms, with full middle/third factors. -/
def selectedPencil (D : Decomp ι₁ ι₂ ι₃ r) (g : Fin m → Fin r)
    (x y : ι₁ → F2) : Decomp (Fin 2) ι₂ ι₃ m :=
  ⟨fun u => ![D.a (g u) ⬝ᵥ x,D.a (g u) ⬝ᵥ y],D.b ∘ g,D.c ∘ g⟩

theorem selected_contraction_entry (D : Decomp ι₁ ι₂ ι₃ r)
    (g : Fin m → Fin r) (hg : Function.Injective g) (q : ι₁ → F2)
    (hzero : ∀ t,t∉Set.range g → D.a t ⬝ᵥ q=0) (j : ι₂) (k : ι₃) :
    (∑ u,(D.a (g u) ⬝ᵥ q)*D.b (g u) j*D.c (g u) k)=D.eval.contract1 q j k := by
  classical
  rw [D.contract1_eval]
  simp only [Matrix.sum_apply,Matrix.smul_apply,Matrix.vecMulVec_apply,smul_eq_mul]
  let f := fun t : Fin r => (D.a t ⬝ᵥ q)*(D.b t j*D.c t k)
  have hsub : (∑ t∈(univ : Finset (Fin m)).image g,f t)=∑ t,f t := by
    apply Finset.sum_subset (by intro t ht;exact mem_univ t)
    intro t ht hnot
    have hn : t∉Set.range g := by
      rintro ⟨u,rfl⟩
      exact hnot (Finset.mem_image.2 ⟨u,mem_univ _,rfl⟩)
    simp only [f,hzero t hn,zero_mul]
  rw [Finset.sum_image (by intro a ha b hb hab;exact hg hab)] at hsub
  simpa only [f,mul_assoc] using hsub

/-- The selected expression is the full actual pencil whenever all outside
original first factors vanish on the two actual basis directions. -/
theorem selectedPencil_eval (D : Decomp ι₁ ι₂ ι₃ r)
    (g : Fin m → Fin r) (hg : Function.Injective g) (x y : ι₁ → F2)
    (hx : ∀ t,t∉Set.range g → D.a t ⬝ᵥ x=0)
    (hy : ∀ t,t∉Set.range g → D.a t ⬝ᵥ y=0) :
    (D.selectedPencil g x y).eval=pencilT (D.eval.contract1 x) (D.eval.contract1 y) := by
  funext i j k
  fin_cases i
  · change (∑ u,(D.a (g u) ⬝ᵥ x)*D.b (g u) j*D.c (g u) k)=D.eval.contract1 x j k
    exact D.selected_contraction_entry g hg x hx j k
  · change (∑ u,(D.a (g u) ⬝ᵥ y)*D.b (g u) j*D.c (g u) k)=D.eval.contract1 y j k
    exact D.selected_contraction_entry g hg y hy j k

end Sl3Rank.Decomp
#print axioms Sl3Rank.Decomp.selected_contraction_entry
#print axioms Sl3Rank.Decomp.selectedPencil_eval
