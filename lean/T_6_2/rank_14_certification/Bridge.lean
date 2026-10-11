import T_6_2.ker_a2_exclusion_packet.Exclusions
import T_6_2.rank_14_upper_bound.Witness

namespace TanukiT62.RankFourteenCertification
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0

/-- This proposition is the mathematical conclusion supplied by the separately
verified exact strengthened-CNF refutation and the reviewed encoding/packet bridge.
It is an explicit theorem hypothesis here, not an axiom or an admitted Lean proof. -/
def NoThirteen : Prop := ¬ ∃ a b c : Fin 13 → Fin 64,
  coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s))

theorem no_vector_thirteen (hn : NoThirteen) (u v w : Fin 13 → Vec)
    (he : coefficientExact u v w) : False := by
  apply hn
  refine ⟨(fun s => chooseMask (u s)),(fun s => chooseMask (v s)),
    (fun s => chooseMask (w s)),?_⟩
  simpa only [chooseMask_correct] using he

/-- The explicit external NoThirteen hypothesis plus the independently closed
analytic lower13 theorem yields the lower14 conclusion for every ordinary formula. -/
theorem ordinary_length_at_least_fourteen (hn : NoThirteen) {r : Nat}
    (u v w : Fin r → Vec) (he : coefficientExact u v w) : 14 ≤ r := by
  have hl := KerA2Exclusions.ordinary_length_at_least_thirteen u v w he
  by_contra h
  have hr : r = 13 := by omega
  subst r
  exact no_vector_thirteen hn u v w he

/-- Exact rank14 as an explicit14-term formula and absence of every shorter
ordinary formula. The NoThirteen argument remains visible in the theorem type. -/
theorem exact_ordinary_fourteen (hn : NoThirteen) :
    (∃ u v w : Fin 14 → Vec, coefficientExact u v w) ∧
      ∀ (r : Nat) (u v w : Fin r → Vec), coefficientExact u v w → 14 ≤ r :=
  ⟨Upper14.ordinary_rank_at_most_fourteen,
    fun _ u v w he => ordinary_length_at_least_fourteen hn u v w he⟩

#print axioms no_vector_thirteen
#print axioms ordinary_length_at_least_fourteen
#print axioms exact_ordinary_fourteen
end
end TanukiT62.RankFourteenCertification
