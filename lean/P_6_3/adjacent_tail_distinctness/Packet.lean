import P_6_3.support_classification_capacity.ClassificationSupport
import P_6_3.endpoint_plane_tail_support.Complete
import P_6_3.sorted_factor_classification.Bridge

namespace TanukiP63.AdjacentTailDistinctness
open Support SupportClassCap Ternary FactorClassCapacity
noncomputable section
set_option maxHeartbeats 0

def TailDistinct (u : Fin 14 → VecIn) : Prop :=
  ∀ s t : Fin 14, 4 ≤ s.val → 4 ≤ t.val → s ≠ t → u s ≠ u t

/-- The selected evaluation occurrence is needed only for exceptional rows.
Every support and actual annihilation statement is an explicit premise. -/
theorem tail_distinct_of_kernel_bounds {n : Nat}
    (u : Fin 14 → VecIn) (rows : Fin n → VecIn)
    (exceptional : Fin n → Prop) [DecidablePred exceptional]
    (kernels : Fin n → Fin 5 → VecIn)
    (hrows : ∀ s, ∃ i, u s = rows i)
    (hbound : ∀ i, (if exceptional i then 12 else 13) ≤ count u (kernels i))
    (hzero : ∀ i a, linearEval (rows i) (kernels i a) = 0)
    (hprefix : ∀ i, exceptional i → ∃ z : Fin 14, z.val < 4 ∧ u z = rows i) :
    TailDistinct u := by
  intro s t hs ht hst heq
  obtain ⟨i,hi⟩ := hrows s
  have hs0 : ∀ a, linearEval (u s) (kernels i a) = 0 := by
    intro a
    rw [hi]
    exact hzero i a
  have ht0 : ∀ a, linearEval (u t) (kernels i a) = 0 := by
    intro a
    rw [← heq,hi]
    exact hzero i a
  by_cases hx : exceptional i
  · obtain ⟨z,hz,hzr⟩ := hprefix i hx
    have hsz : s ≠ z := by intro he; subst z; omega
    have htz : t ≠ z := by intro he; subst z; omega
    apply no_three_inactive_twelve u (kernels i)
      (by simpa only [if_pos hx] using hbound i) s t z hst hsz htz hs0 ht0
    intro a
    rw [hzr]
    exact hzero i a
  · exact no_two_inactive_thirteen u (kernels i)
      (by simpa only [if_neg hx] using hbound i) s t hst hs0 ht0

/-- Concrete compact support data must close this conditional necessity
statement before the packet is authorized. No numerical table is decided here. -/
def Necessary : Prop :=
  ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
    (∀ s, ProjectiveNormalization.normalized (u s)) → (∀ s, u s ≠ 0) →
    (∀ a : Fin 4, u (FourEvaluation.slot a) = FourEvaluation.selected a) →
    TailDistinct u

theorem necessary_of_kernel_data {n : Nat}
    (rows : Fin n → VecIn) (exceptional : Fin n → Prop) [DecidablePred exceptional]
    (kernels : Fin n → Fin 5 → VecIn)
    (hcomplete : ∀ h : VecIn, ProjectiveNormalization.normalized h → h ≠ 0 →
      ∃ i, h = rows i)
    (hbound : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      ∀ i, (if exceptional i then 12 else 13) ≤ count u (kernels i))
    (hzero : ∀ i a, linearEval (rows i) (kernels i a) = 0)
    (hevaluation : ∀ i, exceptional i → ∃ a : Fin 4, rows i = FourEvaluation.selected a) :
    Necessary := by
  intro u v w he hn hz hselected
  apply tail_distinct_of_kernel_bounds u rows exceptional kernels
    (fun s => hcomplete (u s) (hn s) (hz s)) (hbound u v w he) hzero
  intro i hi
  obtain ⟨a,ha⟩ := hevaluation i hi
  refine ⟨FourEvaluation.slot a,?_,?_⟩
  · change a.val < 4
    exact a.isLt
  · exact (hselected a).trans ha.symm

theorem evaluation_table_rows : ∀ a : Fin 4,
    SortedFactorClassification.row (SortedFactorClassification.evaluationIndex a) =
      FourEvaluation.selected a := by
  decide +kernel

/-- This specializes the generic necessity to the actual retained compact
certificate. Its full hyperplane bounds and finite table links remain premises. -/
theorem necessary_from_compact
    (hc : SortedFactorClassification.CodeLinks)
    (hn : SortedFactorClassification.NormalizedLookup)
    (hl : SortedFactorClassification.LowerLinks)
    (he : SortedFactorClassification.EvaluationIndexRecovery)
    (hbound : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut), coefficientExact u v w →
      ∀ i : Fin 364, (CompactSupportData.cover i).lower ≤ count u (CompactSupportData.kernels6 i))
    (hzero : ∀ i : Fin 364, ∀ a : Fin 5,
      linearEval (CompactSupportData.projective6 i) (CompactSupportData.kernels6 i a) = 0) :
    Necessary := by
  apply necessary_of_kernel_data SortedFactorClassification.row
    (fun i => 4 ≤ (SortedFactorClassification.classes i).val)
    SortedFactorClassification.kernels
  · exact SortedFactorClassification.normalized_row_complete hn
  · intro u v w hex i
    have hb := SortedFactorClassification.kernel_support_transfer hl u (hbound u v w hex) i
    by_cases hx : 4 ≤ (SortedFactorClassification.classes i).val
    · have hncolor : ¬(SortedFactorClassification.classes i).val < 4 := by omega
      simpa only [ite_eq_left hx,ite_eq_right hncolor] using hb
    · have hncolor : (SortedFactorClassification.classes i).val < 4 := by omega
      simpa only [ite_eq_right hx,ite_eq_left hncolor] using hb
  · exact SortedFactorClassification.kernel_annihilation_transfer hc hzero
  · intro i hi
    let a : Fin 4 := ⟨((SortedFactorClassification.classes i).val-4)%4,Nat.mod_lt _ (by decide)⟩
    exact ⟨a,(congrArg SortedFactorClassification.row (he i hi)).trans (evaluation_table_rows a)⟩

def leftSlot (j : Fin 9) : Fin 14 := ⟨4+j.val,by omega⟩
def rightSlot (j : Fin 9) : Fin 14 := ⟨5+j.val,by omega⟩

def Clause (u : InputTrits) (j : Fin 9) (digits : Fin 6 → Fin 3) : Prop :=
  RowMismatch (u (leftSlot j)) digits ∨ RowMismatch (u (rightSlot j)) digits

def Packet (u : InputTrits) (digits : Fin 364 → Fin 6 → Fin 3) : Prop :=
  ∀ j h, Clause u j (digits h)

theorem clause_exact (u : InputTrits) (hu : ∀ s i, Domain (u s i))
    (j : Fin 9) (digits : Fin 6 → Fin 3) :
    Clause u j digits ↔
      (fun i => read (u (leftSlot j) i)) ≠ digitsRow digits ∨
      (fun i => read (u (rightSlot j) i)) ≠ digitsRow digits := by
  exact or_congr (row_mismatch_exact _ (hu (leftSlot j)) digits)
    (row_mismatch_exact _ (hu (rightSlot j)) digits)

theorem packet_of_distinct (u : InputTrits) (hu : ∀ s i, Domain (u s i))
    (hd : TailDistinct (fun s i => read (u s i)))
    (digits : Fin 364 → Fin 6 → Fin 3) : Packet u digits := by
  intro j h
  apply (clause_exact u hu j (digits h)).mpr
  by_cases hl : (fun i => read (u (leftSlot j) i)) = digitsRow (digits h)
  · right
    intro hr
    exact hd (leftSlot j) (rightSlot j) (by change 4 ≤ 4+j.val; omega)
      (by change 4 ≤ 5+j.val; omega)
      (by intro he; have hh := congrArg Fin.val he; simp only [leftSlot,rightSlot] at hh; omega)
      (hl.trans hr.symm)
  · exact Or.inl hl

/-- Same primary values suffice; no new Boolean variables or auxiliaries. -/
theorem circuit_satisfies_packet (hn : Necessary)
    (u v : InputTrits) (w : OutputTrits) (pairs : PairTrits)
    (terms : TermTrits) (states : SumStates)
    (ev od : FourEvaluation.MiddleStates)
    (hc : Circuit u v w pairs terms states)
    (hp : ProjectiveNormalization.Packet u v) (hf : FourEvaluation.Packet u v w ev od)
    (digits : Fin 364 → Fin 6 → Fin 3) : Packet u digits := by
  have hnormalized := ((ProjectiveNormalization.packet_exact u v
    hc.primary.1 hc.primary.2.1).mp hp).1
  have hnonzero : ∀ s, (fun i => read (u s i)) ≠ 0 := by
    intro s
    exact (FourEvaluation.nonzero_clause_exact _ (hc.primary.1 s)).mp (hf.first_nonzero s)
  have hselected : ∀ a : Fin 4, (fun i => read (u (FourEvaluation.slot a) i)) =
      FourEvaluation.selected a := by
    intro a
    funext i
    let d := LinearForms.scalarEquiv.symm (FourEvaluation.selected a i)
    calc
      read (u (FourEvaluation.slot a) i) = (d.val : F3) :=
        (indicator_value_exact _ (hc.primary.1 (FourEvaluation.slot a) i) d).mp
          (hf.first_selected a i)
      _ = LinearForms.scalarEquiv d := (LinearForms.scalarEquiv_apply d).symm
      _ = FourEvaluation.selected a i := LinearForms.scalarEquiv.apply_symm_apply _
  exact packet_of_distinct u hc.primary.1
    (hn _ _ _ (circuit_sound _ _ _ _ _ _ hc) hnormalized hnonzero hselected) digits

/-- All five old packets keep the identical assignment. -/
theorem joint_circuit_exists_iff (hn : Necessary)
    (digits : Fin 364 → Fin 6 → Fin 3)
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (endpointSubsets : Finset (Finset (Fin 14))) :
    (∃ ue ve we pairs terms states ev od lex, Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧
      Lex.Packet ue lex ∧ PointCardinality.Packet ue ve pointSubsets ∧
      EndpointTailSupport.Packet ue ve endpointSubsets ∧ Packet ue digits) ↔
    (∃ ue ve we pairs terms states ev od lex, Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧
      Lex.Packet ue lex ∧ PointCardinality.Packet ue ve pointSubsets ∧
      EndpointTailSupport.Packet ue ve endpointSubsets) := by
  constructor
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hp,hf,hl,hm,he,hn⟩
    exact ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hp,hf,hl,hm,he⟩
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hp,hf,hl,hm,he⟩
    exact ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hp,hf,hl,hm,he,
      circuit_satisfies_packet hn ue ve we pairs terms states ev od hc hp hf digits⟩

theorem ordinary_polynomial_bound_iff_joint (hn : Necessary)
    (digits : Fin 364 → Fin 6 → Fin 3)
    (pointSubsets : Fin 6 → Finset (Finset (Fin 14)))
    (hpoint : ∀ i positions, positions ∈ pointSubsets i → positions.card = 9)
    (endpointSubsets : Finset (Finset (Fin 14)))
    (hendpoint : ∀ positions, positions ∈ endpointSubsets → positions.card = 4) :
    (∃ r : Nat, r ≤ 14 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev od lex, Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧
      Lex.Packet ue lex ∧ PointCardinality.Packet ue ve pointSubsets ∧
      EndpointTailSupport.Packet ue ve endpointSubsets ∧ Packet ue digits) :=
  (EndpointTailSupport.ordinary_polynomial_bound_iff_joint pointSubsets hpoint
    endpointSubsets hendpoint).trans
      (joint_circuit_exists_iff hn digits pointSubsets endpointSubsets).symm

#print axioms tail_distinct_of_kernel_bounds
#print axioms necessary_of_kernel_data
#print axioms evaluation_table_rows
#print axioms necessary_from_compact
#print axioms clause_exact
#print axioms packet_of_distinct
#print axioms circuit_satisfies_packet
#print axioms joint_circuit_exists_iff
#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP63.AdjacentTailDistinctness
