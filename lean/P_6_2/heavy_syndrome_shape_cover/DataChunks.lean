import P_6_2.heavy_syndrome_shape_cover.Frame00
import P_6_2.heavy_syndrome_shape_cover.Frame01
import P_6_2.heavy_syndrome_shape_cover.Frame02
import P_6_2.heavy_syndrome_shape_cover.Frame03
import P_6_2.heavy_syndrome_shape_cover.Frame04
import P_6_2.heavy_syndrome_shape_cover.Frame05
import P_6_2.heavy_syndrome_shape_cover.Frame06
import P_6_2.heavy_syndrome_shape_cover.Frame07
import P_6_2.heavy_syndrome_shape_cover.Frame08
import P_6_2.heavy_syndrome_shape_cover.Frame09

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.HeavyShapeCover.CertificateData

def heavyBlock (frame b : Nat) : Array RawHeavyShapeRecord :=
  match frame with
  | 0 => heavyFrame00Block b
  | 1 => heavyFrame01Block b
  | 2 => heavyFrame02Block b
  | 3 => heavyFrame03Block b
  | 4 => heavyFrame04Block b
  | 5 => heavyFrame05Block b
  | 6 => heavyFrame06Block b
  | 7 => heavyFrame07Block b
  | 8 => heavyFrame08Block b
  | 9 => heavyFrame09Block b
  | _ => #[]

def getHeavyRecord (frame i : Nat) : RawHeavyShapeRecord :=
  (heavyBlock frame (i / 256)).getD (i % 256) default

def frameMarked : Array Bool := #[false,false,false,false,false,false,true,true,true,true]
def frameCardinalities : Array Nat := #[0,1,2,3,4,5,1,2,3,4]
def frameLengths : Array Nat := #[1,31,465,4495,31465,169911,31,930,13485,125860]

end TanukiP62.HeavyShapeCover.CertificateData
