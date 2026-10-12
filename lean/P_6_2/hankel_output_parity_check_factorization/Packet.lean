import P_6_2.hankel_output_parity_check_factorization.Actual

open scoped BigOperators
namespace TanukiP62.HankelOutputParity
open Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

abbrev KernelProducts := Fin 5 → Fin 8 → Fin 13 → Bool
abbrev KernelStates := Fin 5 → Fin 8 → List Bool

def middleProducts (t : Fin 13 → Bool) : List Bool :=
  List.ofFn (fun s : Fin 11 => t ⟨s.val+1,by omega⟩)

theorem thirteen_fold_value (t : Fin 13 → Bool) :
    value ((middleProducts t ++ [t 12]).foldl Bool.xor (t 0))=∑ s : Fin 13, value (t s) := by
  rw [fold_is_sum]
  simp only [middleProducts,List.map_append,List.sum_append,List.map_cons,List.map_nil,
    List.sum_cons,List.sum_nil,List.map_ofFn,List.sum_ofFn,add_zero]
  rw [Fin.sum_univ_castSucc (fun s : Fin 13 => value (t s)),
    Fin.sum_univ_succ (fun s : Fin 12 => value (t s.castSucc))]
  exact (add_assoc _ _ _).symm

theorem thirteen_parity_iff (t : Fin 13 → Bool) :
    (middleProducts t ++ [t 12]).foldl Bool.xor (t 0)=false ↔
      (∑ s : Fin 13, value (t s))=0 := by
  constructor
  · intro h
    rw [← thirteen_fold_value t,h]
    rfl
  · intro h
    apply value_injective
    rw [thirteen_fold_value t,h]
    rfl

structure KernelPacket (Z : HankelTail.CoordinateBits) (w : OutputBits)
    (products : KernelProducts) (states : KernelStates) : Prop where
  product_gates : ∀ d j s,
    AndCNF (Z d s) (w (InputContraction.tail s) (OutputProfile.coordinate j)) (products d j s)=true
  lengths : ∀ d j, (states d j).length=11
  chains : ∀ d j, Parity.Chain (products d j 0) (middleProducts (products d j)) (states d j)
  final : ∀ d j, Parity.FinalCNF (Parity.lastState (products d j 0) (states d j)) (products d j 12) false=true

def StrictPacket (selectors : HankelColumnBasis.Selectors) : Prop :=
  ∀ d : Fin 4, ∀ s : Fin 13,
    Clause2 (!(selectors d.castSucc s)) (!(selectors d.succ s))=true

structure Packet (Z : HankelTail.CoordinateBits) (w : OutputBits)
    (products : KernelProducts) (states : KernelStates) (selectors : HankelColumnBasis.Selectors) : Prop where
  kernel : KernelPacket Z w products states
  strict : StrictPacket selectors

theorem kernel_packet_sound (Z : HankelTail.CoordinateBits) (w : OutputBits)
    (products : KernelProducts) (states : KernelStates) (hp : KernelPacket Z w products states) :
    HankelTail.fieldCoordinates Z*actualX w=0 := by
  ext d j
  have hf := (Parity.parity_chain_exact _ _ false (middleProducts (products d j))).mp
    ⟨states d j,hp.chains d j,hp.final d j⟩
  have hs := (thirteen_parity_iff (products d j)).mp hf
  have hv : ∀ s, value (products d j s)=
      value (Z d s)*value (w (InputContraction.tail s) (OutputProfile.coordinate j)) := by
    intro s
    rw [(and_cnf_exact _ _ _).mp (hp.product_gates d j s),and_is_multiplication]
  change (∑ s : Fin 13, value (Z d s)*
    value (w (InputContraction.tail s) (OutputProfile.coordinate j)))=0
  simpa only [hv] using hs

theorem kernel_packet_extension (Z : HankelTail.CoordinateBits) (w : OutputBits)
    (hz : HankelTail.fieldCoordinates Z*actualX w=0) :
    ∃ products states, KernelPacket Z w products states := by
  let products : KernelProducts := fun d j s =>
    Z d s && w (InputContraction.tail s) (OutputProfile.coordinate j)
  have he : ∀ d j, ∃ st, Parity.Chain (products d j 0) (middleProducts (products d j)) st ∧
      Parity.FinalCNF (Parity.lastState (products d j 0) st) (products d j 12) false=true := by
    intro d j
    apply (Parity.parity_chain_exact _ _ false _).mpr
    apply (thirteen_parity_iff _).mpr
    have hs := congrFun (congrFun hz d) j
    change (∑ s : Fin 13, value (Z d s)*
      value (w (InputContraction.tail s) (OutputProfile.coordinate j)))=0 at hs
    simpa only [products,and_is_multiplication] using hs
  let states : KernelStates := fun d j => Classical.choose (he d j)
  have hstates := fun d j => Classical.choose_spec (he d j)
  refine ⟨products,states,?_,?_,?_,?_⟩
  · intro d j s
    exact (and_cnf_exact _ _ _).mpr rfl
  · intro d j
    simpa only [states,middleProducts,List.length_ofFn] using Parity.chain_length _ _ _ (hstates d j).1
  · exact fun d j => (hstates d j).1
  · exact fun d j => (hstates d j).2

theorem strict_packet_extension (indices : Fin 5 → Fin 13) (hi : StrictMono indices) :
    StrictPacket (fun d s => decide (s=indices d)) := by
  intro d s
  apply (HankelColumnBasis.negative_pair_exact _ _).mpr
  intro h
  have h0 : s=indices d.castSucc := of_decide_eq_true h.1
  have h1 : s=indices d.succ := of_decide_eq_true h.2
  exact (ne_of_lt (hi (show d.castSucc<d.succ from Fin.castSucc_lt_succ))) (h0.symm.trans h1)

theorem packet_counts : 5*8*13=520 ∧ 5*8*11=440 ∧ 520+440=960 ∧
    520*3+440*4+5*8*2=3400 ∧ 3400+4*13=3452 ∧
    520*7+440*12+5*8*4=9080 ∧ 9080+4*13*2=9184 := by decide

#print axioms thirteen_fold_value
#print axioms thirteen_parity_iff
#print axioms kernel_packet_sound
#print axioms kernel_packet_extension
#print axioms strict_packet_extension
#print axioms packet_counts
end
end TanukiP62.HankelOutputParity
