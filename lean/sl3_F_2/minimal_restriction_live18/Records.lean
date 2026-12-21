import sl3_F_2.minimal_restriction_live18.Geometry

namespace Sl3Rank.Sl3.MinimalLive
open Matrix Bits Sat PC
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def flagRecords : List FlagRec := [
  ⟨1,[1,2,32,64]⟩,
  ⟨2,[1,2,8,192]⟩,
  ⟨3,[1,2,72,168]⟩,
  ⟨4,[4,8,16,64]⟩,
  ⟨8,[2,4,8,128]⟩,
  ⟨10,[2,8,69,129]⟩,
  ⟨12,[4,8,66,144]⟩,
  ⟨16,[4,16,32,192]⟩,
  ⟨20,[4,16,96,168]⟩,
  ⟨32,[1,16,32,128]⟩,
  ⟨33,[1,32,80,130]⟩,
  ⟨48,[16,32,69,132]⟩,
  ⟨69,[5,10,48,64]⟩,
  ⟨79,[7,10,66,177]⟩,
  ⟨117,[21,37,69,142]⟩,
  ⟨168,[3,20,40,128]⟩,
  ⟨171,[3,41,92,129]⟩,
  ⟨188,[20,44,79,132]⟩,
  ⟨210,[12,18,33,192]⟩,
  ⟨222,[12,22,99,167]⟩,
  ⟨243,[19,33,79,142]⟩]

theorem flagRecords_ready : flagRecords.all FlagRec.ready=true := by decide +kernel

theorem flagRecords_keys : flagRecords.map FlagRec.x=flagsL := by decide +kernel

theorem flagRecords_row_pos : ∀ p∈flagRecords,∀ y∈p.rows,0<y := by decide +kernel

end Sl3Rank.Sl3.MinimalLive
#print axioms Sl3Rank.Sl3.MinimalLive.flagRecords_ready
