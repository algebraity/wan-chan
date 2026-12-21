import sl3_F_2.triangle_free_min6_lifts18.Parameters
import sl3_F_2.affine_cap12_query.Model

namespace Sl3Rank.Sat.TriangleFreeLifts
open Finset Matrix Sl3Rank.TriangleFreeLifts Bits
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS

def maskCount (m : ℕ) : ℕ := ((List.range 5).filter fun i => m.testBit i).length

def forbid (bits : List ℤ) (m : ℕ) : List ℤ :=
  (List.range 5).map fun i => if m.testBit i then -(bits.getD i 0) else bits.getD i 0

def forbidValues (bs : Fin 5 → Bool) (m : ℕ) : List Bool :=
  (List.finRange 5).map fun i => if m.testBit i.val then !(bs i) else bs i

def exactlyClause (bits : List ℤ) (k : ℕ) (z : ℤ) (m : ℕ) : List ℤ :=
  forbid bits m ++ [if maskCount m=k then z else -z]

def exactly (bits : List ℤ) (k key : ℕ) (s : St) : ℤ × St :=
  let q := newVar (.input key) s
  (q.1,AffineCap12.appendCs ((List.range 32).map (exactlyClause bits k q.1)) q.2)

theorem exactly_truth : ∀ (bs : Fin 5 → Bool) (k : Fin 6) (m : Fin 32),
    (forbidValues bs m.val ++
      [if maskCount m.val=k.val then decide (cntT ((List.finRange 5).map bs)=k.val)
        else !decide (cntT ((List.finRange 5).map bs)=k.val)]).any id=true := by decide +kernel

theorem forbid_truth : ∀ (bs : Fin 5 → Bool) (m : Fin 32),
    2≤cntT ((List.finRange 5).map bs) → cntT ((List.finRange 5).map bs)≤4 →
    maskCount m.val∉[2,3,4] → (forbidValues bs m.val).any id=true := by decide +kernel

theorem forbid_holds {env : ℕ → Bool} {s : St} {bits : List ℤ} {bs : Fin 5 → Bool}
    (h : List.Forall₂ (Holds env s) bits ((List.finRange 5).map bs)) (m : ℕ) :
    List.Forall₂ (Holds env s) (forbid bits m) (forbidValues bs m) := by
  have hl : bits.length=5 := by simpa using Forall₂_length h
  have hb : ∀ i : Fin 5,Holds env s (bits.getD i.val 0) (bs i) := by
    intro i
    have hg := h.get (i := i.val) (by simpa only [hl] using i.isLt) (by simpa using i.isLt)
    rw [getD_of_lt bits 0 (i := i.val) (by rw [hl]; exact i.isLt)]
    simpa [List.get_eq_getElem,List.getElem_map,List.getElem_finRange] using hg
  unfold forbid forbidValues
  rw [show List.range 5=(List.finRange 5).map Fin.val from by decide +kernel]
  rw [List.map_map]
  apply AffineCap12.forall2_maps
  intro i hi
  dsimp only [Function.comp_def]
  split_ifs
  · exact (hb i).neg
  · exact hb i

theorem forall2_append {α β : Type} {R : α → β → Prop} {a b : List α} {c d : List β}
    (h : List.Forall₂ R a c) (g : List.Forall₂ R b d) : List.Forall₂ R (a++b) (c++d) := by
  induction h with
  | nil => exact g
  | cons hi hr ih => exact .cons hi ih

theorem exactly_spec {env : ℕ → Bool} {s : St} (hs : Inv env s)
    {bits : List ℤ} {bs : Fin 5 → Bool}
    (h : List.Forall₂ (Holds env s) bits ((List.finRange 5).map bs))
    (k : Fin 6) (key : ℕ) (he : env key=decide (cntT ((List.finRange 5).map bs)=k.val)) :
    GateSpec env s (exactly bits k.val key s) (decide (cntT ((List.finRange 5).map bs)=k.val)) := by
  let q := newVar (.input key) s
  have hi := Inv.new_var hs (.input key)
  have hx := Ext.new_var (.input key) s
  have hz : Holds env q.2 q.1 (decide (cntT ((List.finRange 5).map bs)=k.val)) := by
    have hz := Holds.new_var env s (.input key)
    simpa only [evalDef,he] using hz
  obtain ⟨h1,h2⟩ := AffineCap12.appendCs_spec hi ((List.range 32).map (exactlyClause bits k.val q.1)) (by
    intro c hc
    obtain ⟨m,hm,rfl⟩ := List.mem_map.1 hc
    have hm32 := List.mem_range.1 hm
    refine ⟨forbidValues bs m ++ [if maskCount m=k.val then decide (cntT ((List.finRange 5).map bs)=k.val)
      else !decide (cntT ((List.finRange 5).map bs)=k.val)],?_,exactly_truth bs k ⟨m,hm32⟩⟩
    unfold exactlyClause
    apply forall2_append (forbid_holds (Forall₂_ext h hx) m)
    split_ifs
    · exact .cons hz .nil
    · exact .cons hz.neg .nil)
  exact ⟨h1,hx.trans h2,hz.ext h2⟩

end Sl3Rank.Sat.TriangleFreeLifts
#print axioms Sl3Rank.Sat.TriangleFreeLifts.exactly_spec
