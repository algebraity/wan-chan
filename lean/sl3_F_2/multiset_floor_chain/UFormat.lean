import sl3_F_2.multiset_floor_chain.State
import sl3_F_2.multiset_floor_chain.Geometry3
import sl3_F_2.multiset_floor_chain.UData

namespace Sl3Rank.Sl3
open Bits Finset Matrix PC

structure UGeometry where
  a : ℕ
  b : ℕ
  c : ℕ
  witnesses : List ℕ

def uPointNums (g : UGeometry) : List ℕ :=
  [g.a,g.b,g.a ^^^ g.b,g.c,g.a ^^^ g.c,g.b ^^^ g.c,g.a ^^^ g.b ^^^ g.c]

def uPlaneNums (g : UGeometry) : List (ℕ × ℕ) :=
  [(g.a,g.b),(g.a,g.c),(g.a,g.b ^^^ g.c),(g.b,g.c),
    (g.b,g.a ^^^ g.c),(g.a ^^^ g.b,g.c),(g.a ^^^ g.b,g.a ^^^ g.c)]

def uGeometryOK (g : UGeometry) : Bool :=
  (uPointNums g).all (fun n => decide (0 < n ∧ n < 256)) &&
  (List.range 7).all (fun i =>
    let wi := g.witnesses.getD i 0
    let p := (uPlaneNums g).getD i (0,0)
    decide (wi < 70*336) && pairCase p.1 p.2
      (applyAut (autImgs.getD (wi%336) []) (chainPlaneRep (wi/336)).1)
      (applyAut (autImgs.getD (wi%336) []) (chainPlaneRep (wi/336)).2.1))

def uRowFloors (fl eff : List ℕ) (g : UGeometry) : List ℕ :=
  [chainPointFloor fl g.a,chainPointFloor fl g.b,chainPointFloor fl (g.a ^^^ g.b),
   chainPointFloor fl g.c,chainPointFloor fl (g.a ^^^ g.c),chainPointFloor fl (g.b ^^^ g.c),
   chainPointFloor fl (g.a ^^^ g.b ^^^ g.c),
   eff.getD (g.witnesses.getD 0 0 / 336) 0,eff.getD (g.witnesses.getD 1 0 / 336) 0,
   eff.getD (g.witnesses.getD 2 0 / 336) 0,eff.getD (g.witnesses.getD 3 0 / 336) 0,
   eff.getD (g.witnesses.getD 4 0 / 336) 0,eff.getD (g.witnesses.getD 5 0 / 336) 0,
   eff.getD (g.witnesses.getD 6 0 / 336) 0]

end Sl3Rank.Sl3
