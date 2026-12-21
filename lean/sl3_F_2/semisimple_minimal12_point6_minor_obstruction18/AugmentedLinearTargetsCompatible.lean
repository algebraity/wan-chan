import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.DiagonalRows
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.MinorChains

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 6000000

theorem getD_append_right_nat (xs ys : List ℕ) (j : ℕ) (hj : xs.length≤j) :
    (xs++ys).getD j 0=ys.getD (j-xs.length) 0 := by
  simp only [List.getD_eq_getElem?_getD,List.getElem?_append_right hj]

theorem original_source_holds_append {n : ℕ} (v : Fin n → F2)
    (rows rhs extraRows extraRhs : List ℕ) (hlen : rows.length=rhs.length)
    (hleft : SourceHolds v rows rhs) (hright : SourceHolds v extraRows extraRhs) :
    SourceHolds v (rows++extraRows) (rhs++extraRhs) := by
  intro j hj
  by_cases hlt : j<rows.length
  · rw [getD_append_left_nat rows extraRows j hlt,
      getD_append_left_nat rhs extraRhs j (hlen ▸ hlt)]
    exact hleft j hlt
  · have hge : rows.length≤j := by omega
    rw [getD_append_right_nat rows extraRows j hge,
      getD_append_right_nat rhs extraRhs j (hlen ▸ hge),← hlen]
    apply hright
    simp only [List.length_append] at hj
    omega

def packedDiagonalRows (U V : Fin 12 → Fin 5 → ℕ) (y : ℕ)
    (slots : Fin 6 → Fin 12) : List ℕ :=
  List.ofFn fun i : Fin 6 => packedDiagonalRow U V y (slots i)

def packedDiagonalRhs : List ℕ := List.replicate 6 1

theorem original_diagonal_source_holds
    (U V : Fin 12 → Fin 5 → ℕ) (a c : Fin 12 → Fin 5 → F2)
    (af cf : Fin 12 → Fin 8 → F2)
    (ha : ∀ t,∑ j,a t j • vec 8 (U t j)=af t)
    (hc : ∀ t,∑ j,c t j • vec 8 (V t j)=cf t)
    (y : ℕ) (slots : Fin 6 → Fin 12)
    (hdiag : ∀ i,(af (slots i) ⬝ᵥ vec 8 y)*(cf (slots i) ⬝ᵥ vec 8 y)=1) :
    SourceHolds (originalProducts a c) (packedDiagonalRows U V y slots) packedDiagonalRhs := by
  intro j hj
  have hj6 : j<6 := by simpa only [packedDiagonalRows,List.length_ofFn] using hj
  have hrow : (packedDiagonalRows U V y slots).getD j 0=
      packedDiagonalRow U V y (slots ⟨j,hj6⟩) :=
    getD_ofFn_fin _ ⟨j,hj6⟩
  have hrhs : packedDiagonalRhs.getD j 0=1 := by
    simp only [packedDiagonalRhs,List.getD_eq_getElem?_getD,
      List.getElem?_replicate_of_lt hj6,Option.getD_some]
  rw [hrow,hrhs]
  exact original_full_factor_packed_diagonal_row U V a c af cf ha hc y (slots ⟨j,hj6⟩)
    (hdiag ⟨j,hj6⟩)

structure AugmentedLinearTargetLeaf where
  profiles : Fin 12 → ℕ
  left : Fin 12 → Fin 5 → ℕ
  right : Fin 12 → Fin 5 → ℕ
  target : ℕ
  point : ℕ
  slots : Fin 6 → Fin 12
  rows : List ℕ
  rhs : List ℕ
  references : List ℕ

def AugmentedLinearTargetLeaf.sourceRows (s : AugmentedLinearTargetLeaf) : List ℕ :=
  packedSourceRows s.profiles s.left s.right++packedDiagonalRows s.left s.right s.point s.slots

def AugmentedLinearTargetLeaf.sourceRhs (s : AugmentedLinearTargetLeaf) : List ℕ :=
  packedSourceRhs s.target++packedDiagonalRhs

def AugmentedLinearTargetLeaf.good (s : AugmentedLinearTargetLeaf) : Prop :=
  s.references.all (fun j => decide (j<262))=true ∧
  s.references.all (fun j => decide (
    s.rows.getD j 0=s.sourceRows.getD j 0 ∧ s.rhs.getD j 0=s.sourceRhs.getD j 0))=true ∧
  xorRows s.rows s.references=0 ∧ xorRows s.rhs s.references=1

instance augmentedLinearCompatibleDecidableGood (s : AugmentedLinearTargetLeaf) : Decidable s.good := by
  unfold AugmentedLinearTargetLeaf.good
  infer_instance

theorem AugmentedLinearTargetLeaf.source_impossible (s : AugmentedLinearTargetLeaf) (hg : s.good)
    (v : Fin 300 → F2) (hsource : SourceHolds v s.sourceRows s.sourceRhs) : False := by
  have hrefs : ∀ j∈s.references,rowEquation v (s.rows.getD j 0) (s.rhs.getD j 0) := by
    intro j hj
    have hbound : j<262 := of_decide_eq_true (List.all_eq_true.1 hg.1 j hj)
    have heq := of_decide_eq_true (List.all_eq_true.1 hg.2.1 j hj)
    rw [heq.1,heq.2]
    apply hsource
    simpa only [AugmentedLinearTargetLeaf.sourceRows,packedSourceRows,packedDiagonalRows,
      List.length_append,List.length_ofFn] using hbound
  have hh := combine_rows v s.rows s.rhs s.references hrefs
  rw [hg.2.2.1,hg.2.2.2] at hh
  have hn : ¬rowEquation v 0 1 := by simp [rowEquation,vec_zero,bitF]
  exact hn hh

theorem AugmentedLinearTargetLeaf.ordinary_impossible (s : AugmentedLinearTargetLeaf) (hg : s.good)
    (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 (s.profiles t) h*(af t i*cf t k)=literalTarget256 s.target h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (s.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (s.right t j)))
    (hdiag : ∀ i,(af (s.slots i) ⬝ᵥ vec 8 s.point)*(cf (s.slots i) ⬝ᵥ vec 8 s.point)=1) : False := by
  classical
  choose a ha using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hA t)
  choose c hc using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hC t)
  have hbase := original_full_factors_source_holds (fun t => vec 4 (s.profiles t)) af cf
    (literalTarget256 s.target) hT (fun t j => vec 8 (s.left t j)) (fun t j => vec 8 (s.right t j))
    a c ha hc (packedSourceRows s.profiles s.left s.right) (packedSourceRhs s.target)
      (packed_full_rows_good s.profiles s.left s.right s.target)
  have hextra := original_diagonal_source_holds s.left s.right a c af cf ha hc s.point s.slots hdiag
  apply s.source_impossible hg (originalProducts a c)
  exact original_source_holds_append _ _ _ _ _
    (by simp only [packedSourceRows,packedSourceRhs,List.length_ofFn]) hbase hextra

/-- At an actual common point, the six extra equations are proved from the
full original decomposition. They are not independent completion assumptions. -/
theorem AugmentedLinearTargetLeaf.actual_common_point_impossible
    (s : AugmentedLinearTargetLeaf) (hg : s.good)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hT : ∀ h i k,∑ t,vec 4 (s.profiles t) h*(D.a (e t) i*D.c (e t) k)=
      literalTarget256 s.target h i k)
    (hA : ∀ t,D.a (e t)∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (s.left t j)))
    (hC : ∀ t,D.c (e t)∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (s.right t j)))
    (R : Finset (Fin r)) (hR : R.card=6)
    (hyRank : (tau.contract1 (vec 8 s.point)).rank=4)
    (hAs : Sem12CommonPoint.firstSupport D (vec 8 s.point)⊆R)
    (hCs : Sem12CommonPoint.thirdSupport D (vec 8 s.point)⊆R)
    (hB : 2≤(Sem12CommonPoint.middleRSupport D R (vec 8 s.point)).card)
    (hslots : ∀ i,e (s.slots i)∈R) : False := by
  apply s.ordinary_impossible hg (fun t => D.a (e t)) (fun t => D.c (e t)) hT hA hC
  intro i
  exact original_common_point_diagonal_value D hD R hR (vec 8 s.point) hyRank hAs hCs hB
    (e (s.slots i)) (hslots i)

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.original_source_holds_append
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.original_diagonal_source_holds
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.AugmentedLinearTargetLeaf.source_impossible
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.AugmentedLinearTargetLeaf.ordinary_impossible
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.AugmentedLinearTargetLeaf.actual_common_point_impossible
