import P_6_2.output_graph_branch_cover_verification.Case0079Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0079

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 2058646

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,4,7,6,5,5,6,3,6,6,7,4,5,5,4,4,5,5,8,5,4,4,5,4,5,5,4,5,4,8,5,7,6,6,7,8,5,9,8,7,8,8,7,6,5,9,6,8,7,7,8,7,4,8,7,4,5,7,6,7,6,8,5,5,4,6,7,8,5,7,6,7,8,10,9,8,7,9,6,6,5,7,8,7,4,6,5,4,7,5,6,5,6,8,7,5,6,4,7,6,5,7,8,7,10,8,9,6,7,9,8,6,7,5,8,5,4,6,7,4,7,5,6,5,6,8,7,5,6,4,7,6,5,7,8,7,10,8,9,6,7,9,8,6,7,5,8,5,4,6,7,4,5,7,6,7,6,8,5,5,4,6,7,8,5,7,6,7,8,10,9,8,7,9,6,6,5,7,8,7,4,6,5,4,5,5,4,5,4,8,5,7,6,6,7,8,5,9,8,7,8,8,7,6,5,9,6,8,7,7,8,7,4,8,7,4,7,7,8,7,8,8,7,7,8,8,11,10,9,9,10,7,10,10,11,8,9,9,8,8,9,9,12,9,8,8,9]
def originalPoints : Array Nat := #[0,16,32,48,80,64,112,96,128,144,160,176,208,192,240,224,193,209,225,241,145,129,177,161,65,81,97,113,17,1,49,33,2,18,34,50,82,66,114,98,130,146,162,178,210,194,242,226,195,211,227,243,147,131,179,163,67,83,99,115,19,3,51,35,4,20,36,52,84,68,116,100,132,148,164,180,212,196,244,228,197,213,229,245,149,133,181,165,69,85,101,117,21,5,53,37,6,22,38,54,86,70,118,102,134,150,166,182,214,198,246,230,199,215,231,247,151,135,183,167,71,87,103,119,23,7,55,39,8,24,40,56,88,72,120,104,136,152,168,184,216,200,248,232,201,217,233,249,153,137,185,169,73,89,105,121,25,9,57,41,10,26,42,58,90,74,122,106,138,154,170,186,218,202,250,234,203,219,235,251,155,139,187,171,75,91,107,123,27,11,59,43,12,28,44,60,92,76,124,108,140,156,172,188,220,204,252,236,205,221,237,253,157,141,189,173,77,93,109,125,29,13,61,45,14,30,46,62,94,78,126,110,142,158,174,190,222,206,254,238,207,223,239,255,159,143,191,175,79,95,111,127,31,15,63,47]
def profileRows : Array Nat := #[87,107,141,1,14,2,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0079
