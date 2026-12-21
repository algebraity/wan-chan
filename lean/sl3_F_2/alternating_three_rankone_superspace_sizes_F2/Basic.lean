import sl3_F_2.alternating_three_rankone_superspaces_F2.Basic
namespace Sl3Rank.AltThree.Superspaces
open Bits
def admissibleSize (p : SpaceRec) : Bool := decide (p.points.length≤8 ∨ p.points.length=9 ∨ p.points.length=12 ∨ rankRows 9 p.points<6)
end Sl3Rank.AltThree.Superspaces
