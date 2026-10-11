import P_6_3.same_color_support_rank_15.SameColorSupportData
import P_6_3.compact_support_averaging_lower_bound.Transport
import P_6_3.compact_support_averaging_lower_bound.CompactSupportData

namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def pairKey (i j : Fin 364) : Nat := min i.val j.val * 364 + max i.val j.val
def pairLeft (z : SameColorSupportData.PairWitness) : Fin 364 :=
  ⟨(z.key / 364) % 364, Nat.mod_lt _ (by decide)⟩
def pairRight (z : SameColorSupportData.PairWitness) : Fin 364 :=
  ⟨z.key % 364, Nat.mod_lt _ (by decide)⟩

theorem pair_key_endpoints (i j : Fin 364) (z : SameColorSupportData.PairWitness)
    (hkey : z.key = pairKey i j) :
    (pairLeft z = i ∧ pairRight z = j) ∨ (pairLeft z = j ∧ pairRight z = i) := by
  have hi := i.isLt
  have hj := j.isLt
  by_cases hij : i.val ≤ j.val
  · left
    have hk : z.key = i.val * 364 + j.val := by
      simpa only [pairKey,min_eq_left hij,max_eq_right hij] using hkey
    constructor
    · apply Fin.ext
      change (z.key / 364) % 364 = i.val
      rw [hk]
      omega
    · apply Fin.ext
      change z.key % 364 = j.val
      rw [hk]
      omega
  · right
    have hji : j.val ≤ i.val := by omega
    have hk : z.key = j.val * 364 + i.val := by
      simpa only [pairKey,min_eq_right hji,max_eq_left hji] using hkey
    constructor
    · apply Fin.ext
      change (z.key / 364) % 364 = j.val
      rw [hk]
      omega
    · apply Fin.ext
      change z.key % 364 = i.val
      rw [hk]
      omega

def pairInput (z : SameColorSupportData.PairWitness) : Matrix (Fin 6) (Fin 6) F3 :=
  Matrix.of (CompactSupportData.transports z.transport).input
def pairImage (z : SameColorSupportData.PairWitness) : Fin 4 → VecIn :=
  fun a => (pairInput z).mulVec ((SameColorSupportData.seeds z.seed).basis a)

def PairRecordValid (z : SameColorSupportData.PairWitness) : Prop :=
  13 ≤ (SameColorSupportData.seeds z.seed).lower ∧
    (∀ a : Fin 4, linearEval (SameColorSupportData.projective (pairLeft z)) (pairImage z a) = 0) ∧
    (∀ a : Fin 4, linearEval (SameColorSupportData.projective (pairRight z)) (pairImage z a) = 0)

def SameColorPairKeyCoverage : Prop := ∀ i j : Fin 364, i ≠ j →
  SameColorSupportData.colors i = SameColorSupportData.colors j →
  SameColorSupportData.colors i < 4 →
    ∃ p : Fin 16218, (SameColorSupportData.pairs p).key = pairKey i j

/-- Every requested pair directly identifies a bounded original record.
No runtime binary lookup enters this support implication. -/
theorem all_same_color_pair_support
    (hrecord : ∀ p : Fin 16218, PairRecordValid (SameColorSupportData.pairs p))
    (hcoverage : SameColorPairKeyCoverage)
    (hseed : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      ∀ a : Fin 492, (SameColorSupportData.seeds a).lower ≤ count u (SameColorSupportData.seeds a).basis)
    (ht : ∀ g : Fin 48, ProductTransport (Matrix.of (CompactSupportData.transports g).input)
      (Matrix.of (CompactSupportData.transports g).output))
    (hi : ∀ g : Fin 48, Matrix.of (CompactSupportData.transports g).outputInverse *
      Matrix.of (CompactSupportData.transports g).output = 1)
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ i j : Fin 364, i ≠ j → SameColorSupportData.colors i = SameColorSupportData.colors j →
      SameColorSupportData.colors i < 4 → ∃ e : Fin 4 → VecIn,
        13 ≤ count u e ∧
          (∀ a, linearEval (SameColorSupportData.projective i) (e a) = 0) ∧
          (∀ a, linearEval (SameColorSupportData.projective j) (e a) = 0) := by
  intro i j hij hc hci
  obtain ⟨p,hkey⟩ := hcoverage i j hij hc hci
  let z := SameColorSupportData.pairs p
  have hv : PairRecordValid z := hrecord p
  have hb : 13 ≤ count u (pairImage z) := by
    apply hv.1.trans
    exact transport_lower (pairInput z)
      (Matrix.of (CompactSupportData.transports z.transport).output)
      (Matrix.of (CompactSupportData.transports z.transport).outputInverse)
      (ht z.transport) (hi z.transport) (SameColorSupportData.seeds z.seed).basis
      (SameColorSupportData.seeds z.seed).lower
      (fun u' v' w' he' => hseed u' v' w' he' z.seed) u v w he
  refine ⟨pairImage z,hb,?_,?_⟩
  · rcases pair_key_endpoints i j z hkey with ⟨hl,hr⟩ | ⟨hl,hr⟩
    · intro a
      rw [← hl]
      exact hv.2.1 a
    · intro a
      rw [← hr]
      exact hv.2.2 a
  · rcases pair_key_endpoints i j z hkey with ⟨hl,hr⟩ | ⟨hl,hr⟩
    · intro a
      rw [← hr]
      exact hv.2.2 a
    · intro a
      rw [← hl]
      exact hv.2.1 a

#print axioms pair_key_endpoints
#print axioms all_same_color_pair_support
end
end TanukiP63.Support
