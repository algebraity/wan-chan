import P_6_2.output_graph_branch_cover_verification.Case0104Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0104

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 18833814

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,4,7,6,5,5,6,3,6,6,7,4,5,5,4,4,5,5,8,5,4,4,5,3,4,4,7,6,5,5,6,4,7,7,8,7,8,8,7,6,7,7,10,7,6,6,7,5,8,8,9,6,7,7,6,4,5,7,6,7,6,8,5,5,4,6,7,8,5,7,6,7,8,10,9,8,7,9,6,6,5,7,8,7,4,6,5,5,4,6,7,8,5,7,6,4,5,7,6,7,6,8,5,8,7,9,10,9,6,8,7,5,6,8,7,6,5,7,4,4,7,5,6,5,6,8,7,5,6,4,7,6,5,7,8,7,10,8,9,6,7,9,8,6,7,5,8,5,4,6,7,5,6,4,7,6,5,7,8,4,7,5,6,5,6,8,7,8,9,7,10,7,6,8,9,5,8,6,7,4,5,7,6,4,5,5,4,5,4,8,5,7,6,6,7,8,5,9,8,7,8,8,7,6,5,9,6,8,7,7,8,7,4,8,7,7,6,6,7,8,5,9,8,8,9,9,8,9,8,12,9,10,9,9,10,9,6,10,9,9,10,10,9,8,7,11,8]
def originalPoints : Array Nat := #[0,8,16,24,40,32,56,48,64,72,80,88,104,96,120,112,97,105,113,121,73,65,89,81,33,41,49,57,9,1,25,17,128,136,144,152,168,160,184,176,192,200,208,216,232,224,248,240,225,233,241,249,201,193,217,209,161,169,177,185,137,129,153,145,2,10,18,26,42,34,58,50,66,74,82,90,106,98,122,114,99,107,115,123,75,67,91,83,35,43,51,59,11,3,27,19,130,138,146,154,170,162,186,178,194,202,210,218,234,226,250,242,227,235,243,251,203,195,219,211,163,171,179,187,139,131,155,147,4,12,20,28,44,36,60,52,68,76,84,92,108,100,124,116,101,109,117,125,77,69,93,85,37,45,53,61,13,5,29,21,132,140,148,156,172,164,188,180,196,204,212,220,236,228,252,244,229,237,245,253,205,197,221,213,165,173,181,189,141,133,157,149,6,14,22,30,46,38,62,54,70,78,86,94,110,102,126,118,103,111,119,127,79,71,95,87,39,47,55,63,15,7,31,23,134,142,150,158,174,166,190,182,198,206,214,222,238,230,254,246,231,239,247,255,207,199,223,215,167,175,183,191,143,135,159,151]
def profileRows : Array Nat := #[43,53,71,1,134,2,4,248,8,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0104
