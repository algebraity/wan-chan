import T_7_2.normalized_residual_support.Monomials

namespace TanukiT72.ResidualHyperplanes
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def inputForbidden : Fin 4 → Fin 64 := ![4, 5, 6, 7]
def inputNormalizer : Fin 4 → Fin 32 := ![0, 10, 22, 31]

theorem transformed_active_exact : ∀ (m : Fin 4) (u : TanukiT62.Vec),
    TanukiT62.KerA2.active
      ((TanukiT62.UnitFirstForm.precompose (inputNormalizer m)).transpose.mulVec u)
      [1, 2, 8, 16, 32] ↔
      u ≠ 0 ∧ u ≠ TanukiT62.UnitFirstForm.mask (inputForbidden m) := by
  decide +kernel

theorem first_support {r : Nat} (u v w : Fin r → TanukiT62.Vec)
    (h : TanukiT62.coefficientExact u v w) (m : Fin 4) :
    13 ≤ Fintype.card {s : Fin r //
      u s ≠ 0 ∧ u s ≠ TanukiT62.UnitFirstForm.mask (inputForbidden m)} := by
  have ht := TanukiT62.UnitFirstForm.transport_first _ _
    (TanukiT62.UnitFirstForm.normalization_tensor_identity (inputNormalizer m)) u v w h
  have hs := TanukiT62.KerA2.ker_a2_support_at_least_thirteen _ _ _ ht
  simpa only [TanukiT62.KerA2.support, transformed_active_exact] using hs

theorem second_support {r : Nat} (u v w : Fin r → TanukiT62.Vec)
    (h : TanukiT62.coefficientExact u v w) (m : Fin 4) :
    13 ≤ Fintype.card {s : Fin r //
      v s ≠ 0 ∧ v s ≠ TanukiT62.UnitFirstForm.mask (inputForbidden m)} :=
  first_support v u w (TanukiT62.MonomialWeights.swap_inputs u v w h) m

theorem project_residual {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) :
    TanukiT62.coefficientExact u v (fun s => Residual.projected (w s)) := by
  intro i j k
  simpa only [Residual.projected, Residual.tensor, TanukiT62.tensor, Fin.val_castSucc]
    using h i j k.castSucc

def differentLow (word : Fin 128) (forbidden : Fin 64) : Bool :=
  (List.ofFn (fun i : Fin 6 => if forbidden.val.testBit i.val
    then !(word.val.testBit i.val) else word.val.testBit i.val)).foldl Bool.or false

theorem different_low_exact : ∀ (m : Fin 4) (word : Fin 128),
    1 ≤ word.val → word.val < 64 →
      (differentLow word (inputForbidden m) = true ↔
        Residual.projected (Masks.mask word) ≠ 0 ∧
        Residual.projected (Masks.mask word) ≠ TanukiT62.UnitFirstForm.mask (inputForbidden m)) := by
  decide +kernel

theorem normalized_first_clauses (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) (m : Fin 4) :
    SubsetCardinality.allSubsetClauses
      (fun s : Fin 15 => differentLow (a s.succ.succ) (inputForbidden m)) 3 := by
  have hr := project_residual _ _ _ (Residual.normalized_residual a b c h hn)
  have hs := first_support _ _ _ hr m
  have hx : ∀ s : Fin 15,
      differentLow (a s.succ.succ) (inputForbidden m) = true ↔
        Residual.projected (Masks.mask (a s.succ.succ)) ≠ 0 ∧
        Residual.projected (Masks.mask (a s.succ.succ)) ≠
          TanukiT62.UnitFirstForm.mask (inputForbidden m) :=
    fun s => different_low_exact m _ (hn.first_range s).1 (hn.first_range s).2
  have hc : 13 ≤ Fintype.card {s : Fin 15 //
      differentLow (a s.succ.succ) (inputForbidden m) = true} := by
    simpa only [hx] using hs
  apply (SubsetCardinality.clauses_iff_true_card _ (show 13 ≤ 15 by decide)).mpr
  simpa only [SubsetCardinality.true_card_subtype] using hc

theorem normalized_second_clauses (a b c : Fin 17 → Fin 128)
    (h : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hn : BilateralSocle.Normalized a b c) (m : Fin 4) :
    SubsetCardinality.allSubsetClauses
      (fun s : Fin 15 => differentLow (b s.succ.succ) (inputForbidden m)) 3 := by
  have hr := project_residual _ _ _ (Residual.normalized_residual a b c h hn)
  have hs := second_support _ _ _ hr m
  have hx : ∀ s : Fin 15,
      differentLow (b s.succ.succ) (inputForbidden m) = true ↔
        Residual.projected (Masks.mask (b s.succ.succ)) ≠ 0 ∧
        Residual.projected (Masks.mask (b s.succ.succ)) ≠
          TanukiT62.UnitFirstForm.mask (inputForbidden m) :=
    fun s => different_low_exact m _ (hn.second_range s).1 (hn.second_range s).2
  have hc : 13 ≤ Fintype.card {s : Fin 15 //
      differentLow (b s.succ.succ) (inputForbidden m) = true} := by
    simpa only [hx] using hs
  apply (SubsetCardinality.clauses_iff_true_card _ (show 13 ≤ 15 by decide)).mpr
  simpa only [SubsetCardinality.true_card_subtype] using hc

#print axioms transformed_active_exact
#print axioms first_support
#print axioms second_support
#print axioms project_residual
#print axioms different_low_exact
#print axioms normalized_first_clauses
#print axioms normalized_second_clauses
end
end TanukiT72.ResidualHyperplanes
