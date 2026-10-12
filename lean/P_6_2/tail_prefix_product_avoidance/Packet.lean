import P_6_2.tail_prefix_product_avoidance.Sorting
import P_6_2.hankel_selected_column_coordinates.Complete

namespace TanukiP62.TailPrefixAvoidance
open Binary ThreeEvaluation BooleanField
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem actual_tail_eq (s : Fin 13) : InputContraction.tail s=tail s := by
  apply Fin.ext
  dsimp [InputContraction.tail,tail,ThreeEvaluation.tail]

def mismatchLiteral (actual expected : Bool) : Bool := if expected then !actual else actual

def exclusionClause (u v : Fin 6 → Bool) (a : Fin 3) : Bool :=
  ((List.ofFn fun i : Fin 6 => mismatchLiteral (u i) (encode (selected a i))) ++
    (List.ofFn fun i : Fin 6 => mismatchLiteral (v i) (encode (selected a i)))).any id

theorem exclusion_exact : ∀ u v : Fin 6 → Bool, ∀ a : Fin 3,
    exclusionClause u v a=true ↔
      ¬((fun i => value (u i))=selected a ∧ (fun i => value (v i))=selected a) := by
  unfold exclusionClause mismatchLiteral selected encode value
  decide +kernel

def DirectPacket (u v : InputBits) : Prop := ∀ s : Fin 13, ∀ a : Fin 3,
  exclusionClause (u (InputContraction.tail s)) (v (InputContraction.tail s)) a=true

def coordinateClause (column : Fin 5 → Bool) : Bool := (List.ofFn column).any id

theorem coordinate_clause_exact : ∀ column : Fin 5 → Bool,
    coordinateClause column=true ↔ column≠(fun _ => false) := by
  unfold coordinateClause
  decide +kernel

def CoordinatePacket (Z : HankelTail.CoordinateBits) : Prop := ∀ s : Fin 13,
  coordinateClause (fun d => Z d s)=true

structure Packet (u v : InputBits) (Z : HankelTail.CoordinateBits) : Prop where
  direct : DirectPacket u v
  coordinates : CoordinatePacket Z

theorem direct_encoded_extension (u v : Rows) (hg : ∀ s : Fin 13, Good (u (tail s)) (v (tail s))) :
    DirectPacket (fun s i => encode (u s i)) (fun s j => encode (v s j)) := by
  intro s a
  rw [actual_tail_eq s]
  apply (exclusion_exact _ _ a).mpr
  simpa only [value_encode] using hg s a

/-- A zero coordinate column would produce a zero actual quotient column. -/
theorem coordinate_packet_of_factorization (M : Matrix (Fin 25) (Fin 13) F2)
    (B : HankelTail.FactorBits) (Z : HankelTail.CoordinateBits)
    (hfac : M=HankelTail.fieldFactor B*HankelTail.fieldCoordinates Z)
    (hn : ∀ s : Fin 13, (fun r => M r s)≠0) : CoordinatePacket Z := by
  intro s
  apply (coordinate_clause_exact _).mpr
  intro hz
  apply hn s
  funext r
  change M r s=0
  have he := congrFun (congrFun hfac r) s
  rw [Matrix.mul_apply] at he
  have ht : ∀ d : Fin 5, value (Z d s)=0 := by
    intro d
    rw [congrFun hz d]
    rfl
  simpa only [HankelTail.fieldCoordinates,ht,mul_zero,Finset.sum_const_zero] using he

theorem packet_counts : 13*3=39 ∧ 39*12=468 ∧ 39+13=52 ∧ 468+13*5=533 := by decide

#print axioms exclusion_exact
#print axioms coordinate_clause_exact
#print axioms direct_encoded_extension
#print axioms coordinate_packet_of_factorization
end
end TanukiP62.TailPrefixAvoidance
