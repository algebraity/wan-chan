import P_6_2.output_profile_projection.Projection
import P_6_2.output_profile_row_sorting.Comparator
import Mathlib.Data.List.Sort
import Mathlib.Data.List.FinRange

namespace TanukiP62.OutputProfileSorting
open OutputProfile
noncomputable section
set_option maxHeartbeats 0

abbrev RowPermutation := Equiv.Perm (Fin 13)

def permuteRows (e : RowPermutation) (x : Rows) : Rows := fun s => x (e s)
def permuteStates (e : RowPermutation) (st : States) : States := fun s => st (e s)

theorem atom_permutation (e : RowPermutation) (x : Rows) (st : States)
    (s : Fin 13) (a : Fin 255) :
    atom (permuteRows e x) (permuteStates e st) s a = atom x st (e s) a := rfl

def active (x : Rows) (st : States) (a : Fin 255) : Finset (Fin 13) :=
  Finset.univ.filter (fun s => atom x st s a = true)

theorem active_permutation (e : RowPermutation) (x : Rows) (st : States) (a : Fin 255) :
    active (permuteRows e x) (permuteStates e st) a =
      (active x st a).map e.symm.toEmbedding := by
  ext s
  rw [Finset.mem_map_equiv]
  unfold active
  rw [Finset.mem_filter,Finset.mem_filter]
  simp only [Finset.mem_univ,true_and]
  rfl

theorem support_card_invariant (e : RowPermutation) (x : Rows) (st : States) (a : Fin 255) :
    (active (permuteRows e x) (permuteStates e st) a).card = (active x st a).card := by
  rw [active_permutation,Finset.card_map]

/-- Reindex every primary row together with its complete parity-state block.
The complete subset family, including every duplicate or zero row, survives. -/
theorem packet_permutation (e : RowPermutation) (x : Rows) (st : States)
    (h : OutputProfile.Packet x st) :
    OutputProfile.Packet (permuteRows e x) (permuteStates e st) := by
  obtain ⟨hd,hc⟩ := (packet_exact x st).mp h
  apply (packet_exact _ _).mpr
  constructor
  · intro s g
    exact hd (e s) g
  · intro a positions hpos
    have hmap : (positions.map e.toEmbedding).card =
        14-(OutputQuotientSupport.bound a).lower := by simpa only [Finset.card_map] using hpos
    obtain ⟨t,ht,ha⟩ := hc a (positions.map e.toEmbedding) hmap
    obtain ⟨s,hs,hst⟩ := Finset.mem_map.mp ht
    refine ⟨s,hs,?_⟩
    rw [atom_permutation]
    exact hst.symm ▸ ha

def keyLE (x : Rows) (a b : Fin 13) : Bool :=
  decide (OutputProfileComparator.unsigned (x a) ≤ OutputProfileComparator.unsigned (x b))

theorem sorted_pairwise (x : Rows) (ts : List (Fin 13)) :
    (ts.mergeSort (keyLE x)).Pairwise
      (fun a b => OutputProfileComparator.unsigned (x a) ≤ OutputProfileComparator.unsigned (x b)) := by
  have ht : ∀ a b c : Fin 13, keyLE x a b → keyLE x b c → keyLE x a c := by
    intro a b c hab hbc
    simp only [keyLE,decide_eq_true_eq] at *
    exact Nat.le_trans hab hbc
  have hh : ∀ a b : Fin 13, keyLE x a b || keyLE x b a := by
    intro a b
    simp only [keyLE,Bool.or_eq_true,decide_eq_true_eq]
    exact Nat.le_total _ _
  simpa only [keyLE,decide_eq_true_eq] using List.pairwise_mergeSort ht hh ts

theorem sorting_permutation_exists (x : Rows) :
    ∃ e : RowPermutation, ∀ i j : Fin 13, i.val < j.val →
      OutputProfileComparator.unsigned (x (e i)) ≤ OutputProfileComparator.unsigned (x (e j)) := by
  let sl := (List.finRange 13).mergeSort (keyLE x)
  have hp : sl.Perm (List.finRange 13) := List.mergeSort_perm _ _
  have hl : sl.length = 13 := by simpa using hp.length_eq
  have hn : sl.Nodup := hp.nodup_iff.mpr (List.nodup_finRange 13)
  let f : Fin 13 → Fin 13 := fun i => sl.get ⟨i.val,by rw [hl];exact i.isLt⟩
  have hf : Function.Bijective f := by
    constructor
    · intro i j hij
      have hv := congrArg Fin.val (hn.injective_get hij)
      exact Fin.ext hv
    · intro a
      have hm : a ∈ sl := hp.mem_iff.mpr (by simp)
      obtain ⟨i,hi⟩ := List.mem_iff_get.mp hm
      refine ⟨⟨i.val,by have := i.isLt; omega⟩,?_⟩
      exact hi
  let e : RowPermutation := Equiv.ofBijective f hf
  refine ⟨e,?_⟩
  intro i j hij
  exact List.pairwise_iff_getElem.mp (sorted_pairwise x (List.finRange 13)) i.val j.val
    (by change i.val<sl.length;rw [hl];exact i.isLt)
    (by change j.val<sl.length;rw [hl];exact j.isLt) hij

abbrev ComparisonStates := Fin 12 → OutputProfileComparator.Aux

def OrderPacket (x : Rows) (lex : ComparisonStates) : Prop :=
  ∀ q : Fin 12, OutputProfileComparator.constraints (x q.castSucc) (x q.succ) (lex q)

def SortedPacket (x : Rows) (st : States) (lex : ComparisonStates) : Prop :=
  OutputProfile.Packet x st ∧ OrderPacket x lex

def canonicalComparisons (x : Rows) : ComparisonStates := fun q =>
  OutputProfileComparator.canonical (x q.castSucc) (x q.succ)

theorem canonical_order_extension (x : Rows)
    (ho : ∀ i j : Fin 13, i.val < j.val →
      OutputProfileComparator.unsigned (x i) ≤ OutputProfileComparator.unsigned (x j)) :
    OrderPacket x (canonicalComparisons x) := by
  intro q
  have hc := (OutputProfileComparator.canonical_clauses_exact _ _).mpr
    (ho q.castSucc q.succ (by simp))
  simp only [canonicalComparisons,OutputProfileComparator.constraints,
    xor_cnf_exact,and_cnf_exact,OutputProfileComparator.canonical] at *
  exact ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,
    True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,hc⟩

theorem sorting_packet_extension (x : Rows)
    (ho : ∀ i j : Fin 13, i.val < j.val →
      OutputProfileComparator.unsigned (x i) ≤ OutputProfileComparator.unsigned (x j)) :
    ∃ lex, OrderPacket x lex := by
  exact ⟨canonicalComparisons x,canonical_order_extension x ho⟩

theorem profile_model_can_be_sorted (x : Rows) (st : States) (h : OutputProfile.Packet x st) :
    ∃ e : RowPermutation, ∃ lex,
      SortedPacket (permuteRows e x) (permuteStates e st) lex := by
  obtain ⟨e,ho⟩ := sorting_permutation_exists x
  obtain ⟨lex,hl⟩ := sorting_packet_extension (permuteRows e x) ho
  exact ⟨e,lex,packet_permutation e x st h,hl⟩

theorem sorted_exists_iff :
    (∃ x st lex, SortedPacket x st lex) ↔ (∃ x st, OutputProfile.Packet x st) := by
  constructor
  · rintro ⟨x,st,lex,hp,hl⟩
    exact ⟨x,st,hp⟩
  · rintro ⟨x,st,hp⟩
    obtain ⟨e,lex,h⟩ := profile_model_can_be_sorted x st hp
    exact ⟨permuteRows e x,permuteStates e st,lex,h⟩

theorem ordinary_bound_implies_sorted_profile (h : OrdinaryBound) :
    ∃ x st lex, SortedPacket x st lex := by
  exact sorted_exists_iff.mpr (ordinary_bound_implies_profile h)

theorem no_sorted_profile_implies_no_ordinary_bound
    (h : ¬ ∃ x st lex, SortedPacket x st lex) : ¬ OrdinaryBound := by
  exact fun ho => h (ordinary_bound_implies_sorted_profile ho)

#print axioms support_card_invariant
#print axioms packet_permutation
#print axioms sorting_permutation_exists
#print axioms canonical_order_extension
#print axioms sorting_packet_extension
#print axioms profile_model_can_be_sorted
#print axioms sorted_exists_iff
#print axioms ordinary_bound_implies_sorted_profile
#print axioms no_sorted_profile_implies_no_ordinary_bound
end
end TanukiP62.OutputProfileSorting
