import sl3_F_2.triangle_free_min6_residual18.Coordinates
import Sl3Rank.Bits

namespace Sl3Rank.TriangleFreeResidual.Canonical
open Finset Matrix Bits
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000

def data : List (List ℕ × List ℕ × List ℕ) := [([9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31],[15, 51, 85, 150, 771, 1285, 2310],[23, 2, 4, 0, 9, 0, 0, 0, 25, 0, 0, 0]),([7, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31],[60, 90, 150, 281, 533, 1043, 2079],[25, 21, 19, 14, 16, 0, 0, 0, 0, 0, 0, 0])]

def parity (k : Fin 2) : Matrix (Fin 5) (Fin 12) F2 :=
  fun i j => bitF ((data.getD k.val ([],[],[])).1.getD j.val 0) i.val

def generator (k : Fin 2) : Matrix (Fin 12) (Fin 7) F2 :=
  fun i j => bitF ((data.getD k.val ([],[],[])).2.1.getD j.val 0) i.val

def rightInverse (k : Fin 2) : Matrix (Fin 12) (Fin 5) F2 :=
  fun i j => bitF ((data.getD k.val ([],[],[])).2.2.getD i.val 0) j.val

theorem parity_generator_zero : ∀ k : Fin 2,parity k*generator k=0 := by decide +kernel

theorem parity_section_one : ∀ k : Fin 2,parity k*rightInverse k=1 := by decide +kernel

theorem generator_kernel : ∀ (k : Fin 2) (u : Fin 7 → F2),generator k*ᵥu=0 → u=0 := by decide +kernel

end Sl3Rank.TriangleFreeResidual.Canonical
#print axioms Sl3Rank.TriangleFreeResidual.Canonical.generator_kernel
