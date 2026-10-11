import P_6_3.compact_support_averaging_lower_bound.Transport
import P_6_3.compact_support_averaging_lower_bound.Averaging

namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

/-- Explicit inclusion of a transported source list transfers its support
bound to the target list. This needs no span equality or orbit classification. -/
theorem transported_included_lower {d m : Nat}
    (p : Matrix (Fin 6) (Fin 6) F3) (q inv : Matrix (Fin 11) (Fin 11) F3)
    (ht : ProductTransport p q) (hi : inv*q=1)
    (source : Fin m → VecIn) (target : Fin d → VecIn)
    (coefficients : Fin m → Fin d → F3)
    (hinclude : ∀ a,p.mulVec (source a)=combine target (coefficients a))
    (lower : Nat)
    (hl : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut),
      coefficientExact u v w → lower≤count u source)
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    lower≤count u target := by
  have hh := transport_lower p q inv ht hi source lower hl u v w he
  have heq : (fun a => p.mulVec (source a)) =
      (fun a => combine target (coefficients a)) := funext hinclude
  rw [heq] at hh
  exact hh.trans (combination_support_le u target coefficients)

theorem transported_included_weaker_lower {d m : Nat}
    (p : Matrix (Fin 6) (Fin 6) F3) (q inv : Matrix (Fin 11) (Fin 11) F3)
    (ht : ProductTransport p q) (hi : inv*q=1)
    (source : Fin m → VecIn) (target : Fin d → VecIn)
    (coefficients : Fin m → Fin d → F3)
    (hinclude : ∀ a,p.mulVec (source a)=combine target (coefficients a))
    (sourceLower targetLower : Nat) (hle : targetLower≤sourceLower)
    (hl : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut),
      coefficientExact u v w → sourceLower≤count u source)
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    targetLower≤count u target :=
  hle.trans (transported_included_lower p q inv ht hi source target coefficients hinclude sourceLower hl u v w he)

#print axioms transported_included_lower
#print axioms transported_included_weaker_lower
end
end TanukiP63.Support
