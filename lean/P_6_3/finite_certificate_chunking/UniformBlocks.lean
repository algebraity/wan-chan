import Mathlib.Data.List.TakeDrop
import Mathlib.Tactic

namespace TanukiP63.UniformBlocks
noncomputable section
set_option maxHeartbeats 0

/-- This indexing identity includes indices outside the flattened list. -/
theorem uniform_list_lookup {α : Type*} (rows : List (List α)) (i : Nat)
    (hw : ∀ row ∈ rows, row.length = 32) :
    rows.flatten[i]? = (rows[i / 32]?).bind (fun row => row[i % 32]?) := by
  induction rows generalizing i with
  | nil => simp
  | cons row rows ih =>
    have hlen : row.length = 32 := hw row (by simp)
    have hrest : ∀ r ∈ rows, r.length = 32 := by
      intro r hr
      exact hw r (by simp [hr])
    by_cases hi : i < 32
    · have hd : i / 32 = 0 := Nat.div_eq_of_lt hi
      have hm : i % 32 = i := Nat.mod_eq_of_lt hi
      rw [List.flatten_cons,List.getElem?_append_left (by omega),hd,hm,List.getElem?_cons_zero]
      rfl
    · have hge : row.length ≤ i := by omega
      have hd : i / 32 = (i - 32) / 32 + 1 := by omega
      have hm : i % 32 = (i - 32) % 32 := by omega
      rw [List.flatten_cons,List.getElem?_append_right hge,hlen,ih (i-32) hrest,
        hd,hm,List.getElem?_cons_succ]

def Width32 {α : Type*} (blocks : Array (Array α)) : Prop :=
  ∀ row ∈ blocks.toList, row.size = 32

theorem uniform_array_lookup {α : Type*} (blocks : Array (Array α)) (i : Nat)
    (hw : Width32 blocks) :
    (blocks.toList.flatMap Array.toList)[i]? =
      (blocks[i / 32]?).bind (fun row => row[i % 32]?) := by
  have hlist : ∀ row ∈ blocks.toList.map Array.toList, row.length = 32 := by
    intro row hr
    obtain ⟨r,hr',hrow⟩ := List.mem_map.mp hr
    rw [← hrow]
    exact hw r hr'
  have hh := uniform_list_lookup (blocks.toList.map Array.toList) i hlist
  rw [List.getElem?_map] at hh
  have hbList : blocks.toList[i/32]? = blocks[i/32]? := Array.getElem?_toList
  rw [hbList] at hh
  cases hb : blocks[i/32]? with
  | none => simpa only [List.flatMap_def,hb,Option.map_none,Option.bind_none] using hh
  | some row =>
    calc
      _ = row.toList[i%32]? := by
        simpa only [List.flatMap_def,hb,Option.map_some,Option.bind_some] using hh
      _ = row[i%32]? := Array.getElem?_toList

/-- Only the original prefix is certified. Padded entries beyondN are ignored. -/
theorem original_option_lookup {α : Type*} (old : Array α) (blocks : Array (Array α))
    (n i : Nat) (hw : Width32 blocks)
    (hflat : old.toList = (blocks.toList.flatMap Array.toList).take n) (hi : i < n) :
    old[i]? = (blocks[i/32]?).bind (fun row => row[i%32]?) := by
  calc
    old[i]? = old.toList[i]? := (Array.getElem?_toList).symm
    _ = ((blocks.toList.flatMap Array.toList).take n)[i]? :=
      congrArg (fun l : List α => l[i]?) hflat
    _ = (blocks.toList.flatMap Array.toList)[i]? := List.getElem?_take_of_lt hi
    _ = (blocks[i/32]?).bind (fun row => row[i%32]?) := uniform_array_lookup blocks i hw

/-- The bounded getter needs no default element or Inhabited instance. -/
def cached {α : Type*} {n : Nat} (blocks : Array (Array α))
    (henough : n ≤ blocks.size * 32) (hw : Width32 blocks) (i : Fin n) : α := by
  have hb : i.val / 32 < blocks.size := by have := i.isLt; omega
  have hrow : (blocks[i.val/32]).size = 32 :=
    hw (blocks[i.val/32]) (Array.getElem_mem_toList hb)
  have hc : i.val % 32 < (blocks[i.val/32]).size := by
    rw [hrow]
    exact Nat.mod_lt _ (by decide)
  exact (blocks[i.val/32])[i.val%32]

/-- Complete original-record equality follows from a structural full-record
list identity, uniform32-wide blocks and bounded original-domain coverage. -/
theorem original_get_eq_cached {α : Type*} {n : Nat}
    (old : Array α) (blocks : Array (Array α)) (hsize : old.size = n)
    (henough : n ≤ blocks.size * 32) (hw : Width32 blocks)
    (hflat : old.toList = (blocks.toList.flatMap Array.toList).take n) (i : Fin n) :
    old[i.val]'(by rw [hsize]; exact i.isLt) = cached blocks henough hw i := by
  have ho : i.val < old.size := by rw [hsize]; exact i.isLt
  have hb : i.val / 32 < blocks.size := by have := i.isLt; omega
  have hrow : (blocks[i.val/32]).size = 32 :=
    hw (blocks[i.val/32]) (Array.getElem_mem_toList hb)
  have hc : i.val % 32 < (blocks[i.val/32]).size := by
    rw [hrow]
    exact Nat.mod_lt _ (by decide)
  have hh := original_option_lookup old blocks n i.val hw hflat i.isLt
  rw [Array.getElem?_eq_getElem ho,Array.getElem?_eq_getElem hb,Option.bind_some,
    Array.getElem?_eq_getElem hc] at hh
  exact Option.some.inj hh

/-- Any predicate on the actual full record rewrites through the checked
cache equality. This applies to both natural and original field checks. -/
theorem predicate_transfer {α : Type*} {n : Nat}
    (old : Array α) (blocks : Array (Array α)) (hsize : old.size = n)
    (henough : n ≤ blocks.size * 32) (hw : Width32 blocks)
    (hflat : old.toList = (blocks.toList.flatMap Array.toList).take n)
    (predicate : α → Prop) (hcheck : ∀ i : Fin n, predicate (cached blocks henough hw i)) :
    ∀ i : Fin n, predicate (old[i.val]'(by rw [hsize]; exact i.isLt)) := by
  intro i
  rw [original_get_eq_cached old blocks hsize henough hw hflat i]
  exact hcheck i

#print axioms uniform_list_lookup
#print axioms uniform_array_lookup
#print axioms original_option_lookup
#print axioms original_get_eq_cached
#print axioms predicate_transfer
end
end TanukiP63.UniformBlocks
