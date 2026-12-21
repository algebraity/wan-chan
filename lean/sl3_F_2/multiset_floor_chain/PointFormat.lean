import sl3_F_2.multiset_floor_chain.PointCNF
import sl3_F_2.multiset_floor_chain.SpanChecks

namespace Sl3Rank.Sl3
open Matrix Bits

structure PointCover where
  mask : ℕ
  floor : ℕ
  y : ℕ
  a : ℕ
  b : ℕ
  c : ℕ

structure PointProjection where
  step : ℕ
  x : ℕ
  y : ℕ
  slots : ℕ
  extraction : List ℕ
  embedding : List ℕ
  covers : List PointCover

def PointProjection.M (p : PointProjection) : Matrix (Fin 6) (Fin 8) F2 :=
  ofRows 8 (fun i => p.extraction.getD i 0)
def PointProjection.N (p : PointProjection) : Matrix (Fin 8) (Fin 6) F2 :=
  ofRows 6 (fun i => p.embedding.getD i 0)
def PointProjection.constraints (p : PointProjection) : List (ℕ × ℕ) :=
  p.covers.map (fun c => (c.mask,c.floor))

def pointProjectionOK (p : PointProjection) : Bool :=
  decide (∀ i : Fin 8, ∃ q : Fin 4,
    ((p.N*p.M)-(1 : Matrix (Fin 8) (Fin 8) F2)) i =
      bitF q 0 • vec 8 p.x + bitF q 1 • vec 8 p.y) &&
  p.covers.all (fun c => decide (0 < c.mask ∧ c.mask < 64) &&
    decide (∃ q : Fin 4, p.Mᵀ *ᵥ vec 6 c.mask - vec 8 c.y =
      bitF q 0 • vec 8 p.x + bitF q 1 • vec 8 p.y) &&
    spanEqOK [c.a,c.b,c.c] [p.x,p.y,c.y])

end Sl3Rank.Sl3
