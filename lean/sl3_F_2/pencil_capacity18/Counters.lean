import Sl3Rank.Sat.TensorCNFSound

namespace Sl3Rank.Sat.SharedCounters
open TC
set_option maxHeartbeats 400000
set_option maxRecDepth 10000

/-- The inherited XOR evaluation, followed by the WHOLE final counter row. -/
def directionCounter (P : Shp) (m y k : ℕ) (s : St) : List ℤ × St :=
  let e := mapS (fun t s => evaluation (TC.factorLits P t m) y s) (List.range P.nT) s
  counterRows e.1 k 0 e.1 [] e.2

def countBits (P : Shp) (D : Decomp (Fin P.k) (Fin P.n) (Fin P.n) P.nT)
    (m y : ℕ) : ℕ := cntT ((List.range P.nT).map fun t => TC.dotv D t m y)

def RowSpec (P : Shp) (D : Decomp (Fin P.k) (Fin P.n) (Fin P.n) P.nT)
    (ch : ℕ → Bool) (m y k : ℕ) (row : List ℤ) (s : St) : Prop :=
  row.length = min P.nT k ∧ ∀ j, 1 ≤ j → j ≤ min P.nT k →
    Holds (TC.envD D ch) s (row.getD (j-1) 0) (decide (j ≤ countBits P D m y))

theorem RowSpec.ext {P : Shp} {D : Decomp (Fin P.k) (Fin P.n) (Fin P.n) P.nT}
    {ch : ℕ → Bool} {m y k : ℕ} {row : List ℤ} {s s' : St}
    (h : RowSpec P D ch m y k row s) (he : Ext s s') :
    RowSpec P D ch m y k row s' :=
  ⟨h.1,fun j hj hk => (h.2 j hj hk).ext he⟩

/-- Every exposed threshold is correct simultaneously, and the state extends
all old variables and clauses. No nonzero or tensor-specific premise is used. -/
theorem directionCounter_spec (P : Shp)
    (D : Decomp (Fin P.k) (Fin P.n) (Fin P.n) P.nT) (ch : ℕ → Bool)
    {s : St} (hs : Inv (TC.envD D ch) s) (h0 : Ext (TC.stInputs P) s)
    {m y : ℕ} (hm : m < 3) (hy0 : 0 < y) (hy : y < 2^P.dimOf m) (k : ℕ) :
    Inv (TC.envD D ch) (directionCounter P m y k s).2 ∧
      Ext s (directionCounter P m y k s).2 ∧
      RowSpec P D ch m y k (directionCounter P m y k s).1
        (directionCounter P m y k s).2 := by
  let e := mapS (fun t s => evaluation (TC.factorLits P t m) y s) (List.range P.nT) s
  obtain ⟨e1,e2,e3⟩ := mapS_spec (env := TC.envD D ch)
    (fun t s => evaluation (TC.factorLits P t m) y s) s (List.range P.nT)
    (fun t z s => Holds (TC.envD D ch) s z (TC.dotv D t m y))
    (fun _ _ _ _ h he => h.ext he)
    (fun t ht s' he hinv => TC.evaluation_spec D ch hinv (h0.trans he)
      (List.mem_range.1 ht) hm hy0 hy) s (Ext.refl _) hs
  have hlits := forall2_holds_map e3
  change List.Forall₂ (Holds (TC.envD D ch) e.2) e.1
    ((List.range P.nT).map fun t => TC.dotv D t m y) at hlits
  have hlen : e.1.length = P.nT := by
    have h := Forall₂_length hlits
    simpa [List.length_map,List.length_range] using h
  have hlen_full : (mapS (fun t s => evaluation (TC.factorLits P t m) y s)
      (List.range P.nT) s).1.length = P.nT := hlen
  obtain ⟨c1,c2,c3,c4⟩ := counterRows_spec (k := k) e.2 hlits e.1 0 [] e.2
    (by rfl) (by omega) (Ext.refl _) e1 (by simp) (by intro j hj hk;omega)
  refine ⟨c1,e2.trans c2,?_,?_⟩
  · simpa only [directionCounter,e,hlen_full] using c3
  · intro j hj hk
    exact c4 j hj (by simpa [hlen] using hk)

def modeCounters (P : Shp) (limits : ℕ → ℕ) (m : ℕ) (s : St) : List (List ℤ) × St :=
  mapS (fun y s => directionCounter P m y (limits y) s)
    (List.range' 1 (2^P.dimOf m-1)) s

def TableSpec (P : Shp) (D : Decomp (Fin P.k) (Fin P.n) (Fin P.n) P.nT)
    (ch : ℕ → Bool) (limits : ℕ → ℕ) (m : ℕ) (rows : List (List ℤ)) (s : St) : Prop :=
  ∀ y, 1 ≤ y → y < 2^P.dimOf m →
    RowSpec P D ch m y (limits y) (rows.getD (y-1) []) s

theorem TableSpec.ext {P : Shp} {D : Decomp (Fin P.k) (Fin P.n) (Fin P.n) P.nT}
    {ch : ℕ → Bool} {limits : ℕ → ℕ} {m : ℕ} {rows : List (List ℤ)} {s s' : St}
    (h : TableSpec P D ch limits m rows s) (he : Ext s s') :
    TableSpec P D ch limits m rows s' := fun y hy0 hy => (h y hy0 hy).ext he

theorem modeCounters_spec (P : Shp)
    (D : Decomp (Fin P.k) (Fin P.n) (Fin P.n) P.nT) (ch : ℕ → Bool)
    {s : St} (hs : Inv (TC.envD D ch) s) (h0 : Ext (TC.stInputs P) s)
    {m : ℕ} (hm : m < 3) (limits : ℕ → ℕ) :
    Inv (TC.envD D ch) (modeCounters P limits m s).2 ∧
      Ext s (modeCounters P limits m s).2 ∧
      TableSpec P D ch limits m (modeCounters P limits m s).1
        (modeCounters P limits m s).2 := by
  obtain ⟨h1,h2,h3⟩ := mapS_spec (env := TC.envD D ch)
    (fun y s => directionCounter P m y (limits y) s) s
    (List.range' 1 (2^P.dimOf m-1))
    (fun y row s => RowSpec P D ch m y (limits y) row s)
    (fun _ _ _ _ h he => h.ext he)
    (fun y hy s' he hinv => by
      have hy' := List.mem_range'.1 hy
      have hp : 1 ≤ 2^P.dimOf m := Nat.one_le_two_pow
      exact directionCounter_spec P D ch hinv (h0.trans he) hm (by omega) (by omega) _)
    s (Ext.refl _) hs
  refine ⟨h1,h2,?_⟩
  intro y hy0 hy
  exact (forall2_range' [] h3).2 y hy0 (by
    have hp : 1 ≤ 2^P.dimOf m := Nat.one_le_two_pow
    omega)

/-- Positive use of three intended threshold outputs preserves every old clause. -/
theorem positive_threshold_clause {env : ℕ → Bool} {s : St} (hs : Inv env s)
    (a b c : ℤ) (A B C : Prop) [Decidable A] [Decidable B] [Decidable C]
    (ha : Holds env s a (decide A)) (hb : Holds env s b (decide B))
    (hc : Holds env s c (decide C)) (htrue : A ∨ B ∨ C) :
    Inv env (addClause [a,b,c] s) ∧ Ext s (addClause [a,b,c] s) := by
  apply step_clause hs (.cons ha (.cons hb (.cons hc .nil)))
  rcases htrue with h | h | h <;> simp [h]

theorem positive_threshold_pair {env : ℕ → Bool} {s : St} (hs : Inv env s)
    (a b : ℤ) (A B : Prop) [Decidable A] [Decidable B]
    (ha : Holds env s a (decide A)) (hb : Holds env s b (decide B)) (htrue : A ∨ B) :
    Inv env (addClause [a,b] s) ∧ Ext s (addClause [a,b] s) := by
  apply step_clause hs (.cons ha (.cons hb .nil))
  rcases htrue with h | h <;> simp [h]

end Sl3Rank.Sat.SharedCounters
#print axioms Sl3Rank.Sat.SharedCounters.directionCounter_spec
#print axioms Sl3Rank.Sat.SharedCounters.modeCounters_spec
#print axioms Sl3Rank.Sat.SharedCounters.positive_threshold_clause
