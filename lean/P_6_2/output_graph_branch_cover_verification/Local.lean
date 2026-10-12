import P_6_2.output_graph_branch_cover_verification.Domain
import P_6_2.output_graph_six_symmetry_normalization.Orbit

namespace TanukiP62.OutputGraphBranchCover
open DistinctOutputProfile OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0

structure Embedding (R : Packed → Nat) (w : Fin 256 → Nat) (F : Coeff →ₗ[F2] Packed) : Prop where
  quotient_injective : Function.Injective (quotient.comp F)
  color_bound : ∀ q : Fin 256,R (F (decodeWord q)) ≤ w q

structure Node where
  depth : Fin 8
  images : Fin 8 → Packed
  tests : Finset (Fin 256)

def Matches (n : Node) (F : Coeff →ₗ[F2] Packed) : Prop :=
  ∀ i : Fin 8,i.val<n.depth.val → n.images i=F (unit i)

/-- Selected true color inequalities enlarge the survivor set when tests are
omitted. Every surviving candidate still needs an earlier correct child. -/
structure Survives (R : Packed → Nat) (w : Fin 256 → Nat) (n : Node) (v : Packed) : Prop where
  outside : quotient v ≠ 0
  basis_color : R v ≤ w (unitWord n.depth)
  stabilizer : ∀ g : Fin 6,
    (∀ i : Fin 8,i.val<n.depth.val → action g (n.images i)=n.images i) →
      encode v ≤ encode (action g v)
  independent : ∀ (q : Fin 256) (hq : Low n.depth q),
    quotient v ≠ quotient (prefixSum n.images n.depth q)
  colors : ∀ q ∈ n.tests,∀ hq : Low n.depth q,
    R (prefixSum n.images n.depth q+v) ≤ w (nextWord n.depth q hq)

theorem next_survives (R : Packed → Nat) (w : Fin 256 → Nat) (n : Node)
    (F : Coeff →ₗ[F2] Packed) (hF : Embedding R w F)
    (hn : Normalized (fun i => F (unit i))) (hm : Matches n F) :
    Survives R w n (F (unit n.depth)) := by
  constructor
  · intro hz
    have he : (quotient.comp F) (unit n.depth)=(quotient.comp F) 0 := by
      simpa only [map_zero,LinearMap.comp_apply] using hz
    have hu := congrFun (hF.quotient_injective he) n.depth
    simp [unit] at hu
  · have h := hF.color_bound (unitWord n.depth)
    simpa only [decode_unit] using h
  · intro g hg
    apply hn n.depth g
    intro i hi
    have hiv : i.val<n.depth.val := hi
    change action g (F (unit i))=F (unit i)
    rw [← hm i hiv]
    exact hg i hiv
  · intro q hq he
    rw [partial_linear F n.images n.depth q hq hm] at he
    have hu : unit n.depth=decodeWord q := hF.quotient_injective he
    have hb := congrFun hu n.depth
    rw [low_zero n.depth q hq n.depth le_rfl] at hb
    simpa [unit] using hb
  · intro q _ hq
    rw [partial_linear F n.images n.depth q hq hm,add_comm,← map_add,← decode_next n.depth q hq]
    exact hF.color_bound (nextWord n.depth q hq)

/-- Exact next depth, earlier prefix, and candidate image are the only edge
bindings used by the contradiction. Extra or duplicate edges are harmless. -/
structure ChildBinding (n m : Node) (v : Packed) : Prop where
  next_depth : m.depth.val=n.depth.val+1
  old_prefix : ∀ i : Fin 8,i.val<n.depth.val → m.images i=n.images i
  next_image : m.images n.depth=v

theorem child_matches (n m : Node) (v : Packed) (h : ChildBinding n m v)
    (F : Coeff →ₗ[F2] Packed) (hm : Matches n F) (hv : v=F (unit n.depth)) : Matches m F := by
  intro i hi
  by_cases ho : i.val<n.depth.val
  · rw [h.old_prefix i ho]
    exact hm i ho
  · have he : i=n.depth := Fin.ext (by have := h.next_depth;omega)
    subst i
    exact h.next_image.trans hv

#print axioms next_survives
#print axioms child_matches
end
end TanukiP62.OutputGraphBranchCover
