import P_6_2.output_graph_branch_cover_verification.Case0175Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0175

def nodeCount : Nat := 132
def rootIndex : Nat := 131
def caseKey : Nat := 4295440276

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,7,7,3,5,4,4,6,8,5,5,4,6,3,3,5,7,6,6,3,5,6,6,4,6,5,5,6,8,7,7,5,7,8,8,4,6,5,5,5,7,4,4,5,7,4,4,4,6,5,5,3,3,4,6,6,6,5,7,6,6,5,7,7,7,8,10,6,6,5,7,9,9,6,8,7,7,4,6,8,8,7,9,6,6,7,9,7,7,6,8,9,9,8,10,8,8,9,11,7,7,6,8,8,8,5,7,8,8,5,7,7,7,6,8,3,5,6,6,4,6,5,5,6,8,7,7,5,7,8,8,6,8,7,7,7,9,6,6,7,9,6,6,6,8,7,7,6,8,9,9,5,7,6,6,9,11,10,10,6,8,9,9,7,9,8,8,6,8,5,5,8,10,7,7,5,7,6,6,4,4,5,7,5,5,4,6,7,7,6,8,6,6,7,9,7,7,6,8,8,8,5,7,8,8,5,7,7,7,6,8,7,7,8,10,6,6,5,7,10,10,9,11,7,7,8,10,8,8,7,9,7,7,4,6,9,9,6,8,6,6,5,7]
def originalPoints : Array Nat := #[0,1,4,5,8,9,12,13,16,17,20,21,24,25,28,29,36,37,32,33,44,45,40,41,52,53,48,49,60,61,56,57,42,43,46,47,34,35,38,39,58,59,62,63,50,51,54,55,14,15,10,11,6,7,2,3,30,31,26,27,22,23,18,19,64,65,68,69,72,73,76,77,80,81,84,85,88,89,92,93,100,101,96,97,108,109,104,105,116,117,112,113,124,125,120,121,106,107,110,111,98,99,102,103,122,123,126,127,114,115,118,119,78,79,74,75,70,71,66,67,94,95,90,91,86,87,82,83,128,129,132,133,136,137,140,141,144,145,148,149,152,153,156,157,164,165,160,161,172,173,168,169,180,181,176,177,188,189,184,185,170,171,174,175,162,163,166,167,186,187,190,191,178,179,182,183,142,143,138,139,134,135,130,131,158,159,154,155,150,151,146,147,192,193,196,197,200,201,204,205,208,209,212,213,216,217,220,221,228,229,224,225,236,237,232,233,244,245,240,241,252,253,248,249,234,235,238,239,226,227,230,231,250,251,254,255,242,243,246,247,206,207,202,203,198,199,194,195,222,223,218,219,214,215,210,211]
def profileRows : Array Nat := #[103,1,138,50,2,60,4,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0175
