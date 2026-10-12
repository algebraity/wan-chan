import P_6_2.output_graph_branch_cover_verification.Case0083Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0083

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 2715542

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,6,5,4,7,5,6,3,6,4,5,6,7,5,4,4,5,5,4,5,8,4,5,3,4,6,5,4,7,5,6,4,7,7,8,7,8,8,7,4,5,5,4,5,8,4,5,3,6,4,5,6,7,5,4,4,5,5,4,5,4,8,5,7,6,8,5,6,7,9,8,7,8,6,5,8,7,9,6,8,7,7,4,7,8,8,7,7,6,8,5,6,7,9,8,8,9,9,8,9,8,12,9,8,7,7,4,7,8,8,7,7,8,6,5,8,7,9,6,4,5,7,6,7,6,8,5,5,4,8,5,6,7,7,6,7,8,8,7,10,9,9,6,6,5,7,4,7,8,6,5,7,6,10,7,8,9,9,8,6,7,9,8,9,8,10,7,8,7,9,6,9,10,8,7,5,6,6,5,8,7,7,4,4,7,5,6,5,6,8,7,5,6,6,5,4,7,7,8,7,10,6,7,8,9,9,8,6,7,5,4,5,8,6,7,7,8,8,7,6,9,9,10,6,9,7,8,7,8,10,9,8,9,7,6,7,10,8,9,5,8,4,5,6,7,7,6]
def originalPoints : Array Nat := #[0,2,4,6,10,8,14,12,18,16,22,20,24,26,28,30,21,23,17,19,31,29,27,25,7,5,3,1,13,15,9,11,35,33,39,37,41,43,45,47,49,51,53,55,59,57,63,61,54,52,50,48,60,62,56,58,36,38,32,34,46,44,42,40,64,66,68,70,74,72,78,76,82,80,86,84,88,90,92,94,85,87,81,83,95,93,91,89,71,69,67,65,77,79,73,75,99,97,103,101,105,107,109,111,113,115,117,119,123,121,127,125,118,116,114,112,124,126,120,122,100,102,96,98,110,108,106,104,128,130,132,134,138,136,142,140,146,144,150,148,152,154,156,158,149,151,145,147,159,157,155,153,135,133,131,129,141,143,137,139,163,161,167,165,169,171,173,175,177,179,181,183,187,185,191,189,182,180,178,176,188,190,184,186,164,166,160,162,174,172,170,168,192,194,196,198,202,200,206,204,210,208,214,212,216,218,220,222,213,215,209,211,223,221,219,217,199,197,195,193,205,207,201,203,227,225,231,229,233,235,237,239,241,243,245,247,251,249,255,253,246,244,242,240,252,254,248,250,228,230,224,226,238,236,234,232]
def profileRows : Array Nat := #[219,109,177,1,62,2,4,8,16,32,192,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else #[]

def getRow (i : Nat) : RawCachedBranchRow :=
  (rowBlock (i / 64)).getD (i % 64) default

def getNode (i : Nat) : RawBranchNode := (getRow i).node
def getSpanIndex (i : Nat) : Nat := (getRow i).spanIndex
def getStabilizerMask (i : Nat) : Nat := (getRow i).stabilizerMask
def getTransitionRefs (i : Nat) : Array Nat := (getRow i).transitionRefs
def getDescriptorRef (i : Nat) : Nat := (getRow i).descriptorRef
def getWeight (i : Nat) : Nat := weights.getD i 0
def getOriginalPoint (i : Nat) : Nat := originalPoints.getD i 0
def getProfileRow (i : Nat) : Nat := profileRows.getD i 0

end TanukiP62.OutputGraphBranchCover.Case0083
