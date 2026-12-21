import T_7_2.encoding_semantics.Masks
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.List.OfFn

open scoped BigOperators
namespace TanukiT72.PairTransformations
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure Term where
  first : Vec
  second : Vec
  output : Vec

def coefficient (t : Term) (i j k : Fin 7) : F2 := t.first i * t.second j * t.output k

def coefficientSum (ts : List Term) (i j k : Fin 7) : F2 :=
  (ts.map (fun t => coefficient t i j k)).sum

def Equivalent (ts us : List Term) : Prop :=
  ∀ i j k : Fin 7, coefficientSum ts i j k = coefficientSum us i j k

def Exact (ts : List Term) : Prop :=
  ∀ i j k : Fin 7, coefficientSum ts i j k = tensor i j k

def firstFamily (ts : List Term) (s : Fin ts.length) : Vec := (ts.get s).first
def secondFamily (ts : List Term) (s : Fin ts.length) : Vec := (ts.get s).second
def outputFamily (ts : List Term) (s : Fin ts.length) : Vec := (ts.get s).output

theorem coefficient_sum_fin (ts : List Term) (i j k : Fin 7) :
    coefficientSum ts i j k = ∑ s : Fin ts.length, coefficient (ts.get s) i j k := by
  unfold coefficientSum
  calc
    _ = (List.ofFn (fun s : Fin ts.length => coefficient (ts.get s) i j k)).sum := by
      congr 1
      exact (List.ofFn_getElem_eq_map ts (fun t => coefficient t i j k)).symm
    _ = _ := Fin.sum_ofFn _

theorem exact_iff_coefficients (ts : List Term) :
    Exact ts ↔ coefficientExact (firstFamily ts) (secondFamily ts) (outputFamily ts) := by
  simp only [Exact, coefficientExact, coefficient_sum_fin, coefficient,
    firstFamily, secondFamily, outputFamily]

theorem exact_iff_genuine_quotient (ts : List Term) :
    Exact ts ↔ ∀ a b : Vec,
      reconstructed (firstFamily ts) (secondFamily ts) (outputFamily ts) a b =
        coordinates (fromCoordinates a * fromCoordinates b) :=
  (exact_iff_coefficients ts).trans
    (genuine_quotient_iff (firstFamily ts) (secondFamily ts) (outputFamily ts)).symm

theorem equivalent_refl (ts : List Term) : Equivalent ts ts := fun _ _ _ => rfl
theorem equivalent_symm {ts us : List Term} (h : Equivalent ts us) : Equivalent us ts :=
  fun i j k => (h i j k).symm
theorem equivalent_trans {ts us vs : List Term} (h : Equivalent ts us) (g : Equivalent us vs) :
    Equivalent ts vs := fun i j k => (h i j k).trans (g i j k)

theorem exact_of_equivalent {ts us : List Term} (h : Exact ts) (he : Equivalent ts us) : Exact us :=
  fun i j k => (he i j k).symm.trans (h i j k)

theorem permutation_preserves {ts us : List Term} (h : ts.Perm us) : Equivalent ts us := by
  intro i j k
  exact (h.map (fun t => coefficient t i j k)).sum_eq

theorem replacement_preserves (front old new back : List Term) (h : Equivalent old new) :
    Equivalent (front ++ old ++ back) (front ++ new ++ back) := by
  intro i j k
  have hh := h i j k
  unfold coefficientSum at hh ⊢
  simp only [List.map_append, List.sum_append, hh]

#print axioms exact_iff_coefficients
#print axioms exact_iff_genuine_quotient
#print axioms exact_of_equivalent
#print axioms permutation_preserves
#print axioms replacement_preserves
end
end TanukiT72.PairTransformations
