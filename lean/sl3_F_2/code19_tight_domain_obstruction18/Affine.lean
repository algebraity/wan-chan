import sl3_F_2.code19_tight_domain_obstruction18.Domains
import sl3_F_2.code19_tight_domain_obstruction18.Pairs
import sl3_F_2.code19_tight_domain_obstruction18.Certificates

namespace Sl3Rank.CodeTightDomains.Code19
open Bits Matrix Finset
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def baseTensor : Tensor3 (Fin 8) (Fin 8) (Fin 8) :=
  fun i j k => ∑ t : Fin 18,q t i*v t j*(v t k+p k)
def switchTensor (t : Fin 18) : Tensor3 (Fin 8) (Fin 8) (Fin 8) :=
  fun i j k => q t i*(p j*v t k+v t j*p k)
def affineTensor (e : Fin 18 → F2) : Tensor3 (Fin 8) (Fin 8) (Fin 8) :=
  fun i j k => baseTensor i j k+∑ t,e t*switchTensor t i j k

/-- The source rows use the two generating transpositions and repeated-input
coefficients. Coordinates are reduced modulo eight, so this definition is total. -/
def necessary (T : Tensor3 (Fin 8) (Fin 8) (Fin 8)) (n : ℕ) : F2 :=
  if n<1024 then
    let i := Fin.ofNat 8 ((n/2)/64)
    let j := Fin.ofNat 8 (((n/2)/8)%8)
    let k := Fin.ofNat 8 ((n/2)%8)
    if n%2=0 then T i j k+T j i k else T i j k+T i k j
  else T (Fin.ofNat 8 ((n-1024)/8)) (Fin.ofNat 8 ((n-1024)/8)) (Fin.ofNat 8 ((n-1024)%8))

theorem necessary_zero {T : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : T.IsSymm) (hAlt : ∀ x z,T.form x x z=0) (n : ℕ) : necessary T n=0 := by
  unfold necessary
  split_ifs with hn hm
  · dsimp only
    rw [(hS _ _ _).1,F2.add_self]
  · dsimp only
    rw [(hS _ _ _).2,F2.add_self]
  · have hh := hAlt (Pi.single (Fin.ofNat 8 ((n-1024)/8)) 1)
        (Pi.single (Fin.ofNat 8 ((n-1024)%8)) 1)
    rwa [Tensor3.form_single] at hh

theorem necessary_affine (e : Fin 18 → F2) (n : ℕ) :
    necessary (affineTensor e) n=necessary baseTensor n+
      ∑ t,e t*necessary (switchTensor t) n := by
  unfold necessary
  split_ifs <;>
    simp only [affineTensor,Finset.sum_add_distrib,Finset.mul_sum,mul_add] <;> abel

theorem epsilon_rows_semantic_checked : ∀ n∈epsilonUsed,
    vec 18 (epsilonRows.getD n 0)=(fun t => necessary (switchTensor t) n) ∧
    bitF (epsilonRhs.getD n 0) 0=necessary baseTensor n := by
  decide +kernel

theorem affine_equations (e : Fin 18 → F2)
    (hS : (affineTensor e).IsSymm) (hAlt : ∀ x z,(affineTensor e).form x x z=0) :
    ∀ n∈epsilonUsed,rowEquation e (epsilonRows.getD n 0) (epsilonRhs.getD n 0) := by
  intro n hn
  obtain ⟨hc,hr⟩ := epsilon_rows_semantic_checked n hn
  unfold rowEquation
  rw [hc,hr]
  have hh := necessary_zero hS hAlt n
  rw [necessary_affine] at hh
  have he : ∀ a b : F2,a+b=0 → b=a := by decide +kernel
  have hs := he _ _ hh
  simpa [dotProduct,mul_comm] using hs

end Sl3Rank.CodeTightDomains.Code19
#print axioms Sl3Rank.CodeTightDomains.Code19.affine_equations
