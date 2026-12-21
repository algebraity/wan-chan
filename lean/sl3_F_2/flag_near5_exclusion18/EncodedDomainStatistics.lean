import sl3_F_2.flag_near5_exclusion18.CachedDomainCapacities
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Fast
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits Sl3.FlagFour.Finite.Leaves
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def projectionLiveCode {m : ℕ} (rows : Fin m → ℕ) (b : ℕ) : Bool :=
 (List.finRange m).any (fun i => dotBool 7 (rows i) b)

theorem projectionLiveCode_zero {m : ℕ} (rows : Fin m → ℕ) (b : ℕ) :
 projectionLiveCode rows b=false ↔ ofRows 7 rows*ᵥ vec 7 b=0 := by
 simp only [projectionLiveCode,List.any_eq_false]
 constructor
 · intro h
   funext i
   exact (dotBool_zero 7 (rows i) b).1 (by simpa using h i (List.mem_finRange i))
 · intro h i hi
   have hh := (dotBool_zero 7 (rows i) b).2 (congrFun h i)
   simp only [hh,Bool.false_eq_true,not_false_eq_true]

theorem projectionLiveCode_true {m : ℕ} (rows : Fin m → ℕ) (b : ℕ) :
 projectionLiveCode rows b=true ↔ ofRows 7 rows*ᵥ vec 7 b≠0 := by
 rw [ne_eq,← projectionLiveCode_zero]
 cases projectionLiveCode rows b <;> decide

theorem dotCode_eq_decide (b q : ℕ) :
 dotBool 7 b q=decide (vec 7 b ⬝ᵥ vec 7 q=1) := by
 apply Bool.eq_iff_iff.2
 simp only [decide_eq_true_eq]
 exact dotBool_one 7 b q

theorem projectionCode_eq_decide {m : ℕ} (rows : Fin m → ℕ) (b : ℕ) :
 projectionLiveCode rows b=decide (ofRows 7 rows*ᵥ vec 7 b≠0) := by
 apply Bool.eq_iff_iff.2
 simp only [decide_eq_true_eq]
 exact projectionLiveCode_true rows b

def pointDomainCode (B : List ℕ) (q : ℕ) : Bool := B.any (fun b => dotBool 7 b q)
def projectionDomainCode {m : ℕ} (B : List ℕ) (rows : Fin m → ℕ) : Bool :=
 B.any (projectionLiveCode rows)

/-- The Boolean test retains the full 128-vector domain implication. -/
def LinearDomain7.goodCode (d : LinearDomain7) : Prop :=
 ∀ v : Fin 128,d.equations.all (fun z => !(dotBool 7 z v.val))=true →
   reduce (echelon 7 d.basisMasks) v.val=0

instance (d : LinearDomain7) : Decidable d.goodCode := by
 unfold LinearDomain7.goodCode
 infer_instance

theorem LinearDomain7.good_of_goodCode (d : LinearDomain7) (hd : d.goodCode) :
 d.good := by
 intro v hv
 apply hd v
 apply List.all_eq_true.2
 intro z hz
 have h := (dotBool_zero 7 z v.val).2 (hv z hz)
 simp only [h,Bool.not_false]

theorem pointDomainCode_eq (B : List ℕ) (q : ℕ) :
 pointDomainCode B q=B.any (fun b => decide (vec 7 b ⬝ᵥ vec 7 q=1)) := by
 simp only [pointDomainCode,dotCode_eq_decide]

theorem projectionDomainCode_eq {m : ℕ} (B : List ℕ) (rows : Fin m → ℕ) :
 projectionDomainCode B rows=B.any (fun b => decide (ofRows 7 rows*ᵥ vec 7 b≠0)) := by
 unfold projectionDomainCode
 apply congrArg (fun f : ℕ → Bool => B.any f)
 funext b
 exact projectionCode_eq_decide rows b
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.pointDomainCode_eq
#print axioms Sl3Rank.BinaryMinor.projectionDomainCode_eq
