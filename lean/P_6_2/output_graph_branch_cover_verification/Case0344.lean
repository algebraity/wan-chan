import P_6_2.output_graph_branch_cover_verification.Case0344Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0344

def nodeCount : Nat := 136
def rootIndex : Nat := 135
def caseKey : Nat := 4296881436

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,6,6,4,6,5,5,3,3,4,6,6,6,5,7,4,4,5,7,5,5,4,6,3,5,4,4,4,6,7,7,6,8,7,7,5,7,8,8,6,6,5,7,7,7,8,10,7,7,6,8,6,6,7,9,3,5,4,4,6,8,5,5,6,8,7,7,7,9,6,6,6,6,5,7,9,9,6,8,7,7,6,8,8,8,5,7,4,6,3,3,5,7,6,6,7,9,6,6,6,8,7,7,7,7,4,6,8,8,7,9,8,8,5,7,7,7,6,8,3,5,6,6,6,8,7,7,4,6,7,7,5,7,6,6,6,6,7,9,9,9,8,10,5,5,6,8,6,6,5,7,4,6,5,5,5,7,8,8,5,7,6,6,4,6,7,7,7,7,6,8,8,8,9,11,6,6,5,7,5,5,6,8,4,6,5,5,7,9,6,6,5,7,6,6,6,8,5,5,7,7,6,8,10,10,7,9,6,6,5,7,7,7,4,6,7,9,6,6,8,10,9,9,8,10,7,7,7,9,8,8,10,10,7,9,11,11,10,12,9,9,6,8,8,8,7,9]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,24,25,26,27,28,29,30,31,16,17,18,19,20,21,22,23,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,56,57,58,59,60,61,62,63,48,49,50,51,52,53,54,55,66,67,64,65,70,71,68,69,74,75,72,73,78,79,76,77,90,91,88,89,94,95,92,93,82,83,80,81,86,87,84,85,98,99,96,97,102,103,100,101,106,107,104,105,110,111,108,109,122,123,120,121,126,127,124,125,114,115,112,113,118,119,116,117,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,152,153,154,155,156,157,158,159,144,145,146,147,148,149,150,151,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,184,185,186,187,188,189,190,191,176,177,178,179,180,181,182,183,194,195,192,193,198,199,196,197,202,203,200,201,206,207,204,205,218,219,216,217,222,223,220,221,210,211,208,209,214,215,212,213,226,227,224,225,230,231,228,229,234,235,232,233,238,239,236,237,250,251,248,249,254,255,252,253,242,243,240,241,246,247,244,245]
def profileRows : Array Nat := #[83,1,102,2,152,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0344
