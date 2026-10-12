import P_6_2.output_graph_branch_cover_verification.Case0154Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0154

def nodeCount : Nat := 12
def rootIndex : Nat := 11
def caseKey : Nat := 4295322044

def weights : Array Nat := #[0,2,3,3,3,3,4,6,3,5,4,4,4,4,3,5,3,5,4,4,6,6,5,7,4,6,7,7,5,5,6,8,3,5,6,6,4,4,5,7,6,8,7,7,5,5,4,6,4,6,5,5,5,5,4,6,5,7,8,8,4,4,5,7,3,5,6,6,4,4,5,7,6,8,7,7,5,5,4,6,4,6,5,5,5,5,4,6,5,7,8,8,4,4,5,7,4,6,7,7,7,7,8,10,7,9,8,8,8,8,7,9,3,5,4,4,6,6,5,7,4,6,7,7,5,5,6,8,3,5,4,4,6,6,5,7,6,8,5,5,7,7,4,6,6,8,5,5,9,9,6,8,7,9,8,8,8,8,7,9,6,8,7,7,7,7,6,8,9,11,8,8,8,8,5,7,7,9,6,6,8,8,5,7,8,10,9,9,7,7,6,8,6,8,7,7,7,7,6,8,9,11,8,8,8,8,5,7,7,9,6,6,8,8,5,7,8,10,9,9,7,7,6,8,7,9,8,8,10,10,9,11,10,12,9,9,11,11,8,10,6,8,5,5,9,9,6,8,7,9,8,8,8,8,7,9]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,10,11,8,9,14,15,12,13,18,19,16,17,22,23,20,21,24,25,26,27,28,29,30,31,36,37,38,39,32,33,34,35,46,47,44,45,42,43,40,41,54,55,52,53,50,51,48,49,60,61,62,63,56,57,58,59,84,85,86,87,80,81,82,83,94,95,92,93,90,91,88,89,70,71,68,69,66,67,64,65,76,77,78,79,72,73,74,75,112,113,114,115,116,117,118,119,122,123,120,121,126,127,124,125,98,99,96,97,102,103,100,101,104,105,106,107,108,109,110,111,128,129,130,131,132,133,134,135,138,139,136,137,142,143,140,141,146,147,144,145,150,151,148,149,152,153,154,155,156,157,158,159,164,165,166,167,160,161,162,163,174,175,172,173,170,171,168,169,182,183,180,181,178,179,176,177,188,189,190,191,184,185,186,187,212,213,214,215,208,209,210,211,222,223,220,221,218,219,216,217,198,199,196,197,194,195,192,193,204,205,206,207,200,201,202,203,240,241,242,243,244,245,246,247,250,251,248,249,254,255,252,253,226,227,224,225,230,231,228,229,232,233,234,235,236,237,238,239]
def profileRows : Array Nat := #[63,1,218,2,108,4,8,112,16,32,64,128,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 1 then rowBlock00000 else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0154
