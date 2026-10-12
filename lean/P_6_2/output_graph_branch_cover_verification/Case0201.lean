import P_6_2.output_graph_branch_cover_verification.Case0201Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0201

def nodeCount : Nat := 40
def rootIndex : Nat := 39
def caseKey : Nat := 4295955868

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,6,8,5,5,3,5,6,6,4,6,5,5,4,6,5,5,5,7,4,4,3,3,4,6,6,6,5,7,6,6,5,7,9,9,6,8,6,6,7,9,7,7,6,8,7,7,6,8,8,8,5,7,3,5,4,4,6,8,5,5,4,6,7,7,7,9,8,8,6,8,7,7,7,9,6,6,5,7,8,8,6,8,7,7,4,4,3,5,7,7,4,6,5,5,6,8,8,8,7,9,7,7,6,8,8,8,5,7,6,6,7,9,7,7,6,8,3,5,4,4,4,6,7,7,6,8,5,5,7,9,8,8,6,8,7,7,5,7,8,8,7,9,6,6,6,8,7,7,4,4,3,5,5,5,6,8,7,7,4,6,8,8,7,9,7,7,6,8,6,6,7,9,8,8,5,7,7,7,6,8,4,6,3,3,5,7,6,6,5,7,6,6,6,8,9,9,7,9,6,6,6,8,7,7,6,8,7,7,5,7,8,8,7,7,4,6,8,8,7,9,8,8,7,9,9,9,10,12,10,10,7,9,9,9,8,10,9,9,8,10,8,8,9,11]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,8,9,10,11,14,15,12,13,16,17,18,19,22,23,20,21,24,25,26,27,30,31,28,29,32,33,34,35,38,39,36,37,40,41,42,43,46,47,44,45,48,49,50,51,54,55,52,53,56,57,58,59,62,63,60,61,64,65,66,67,70,71,68,69,72,73,74,75,78,79,76,77,80,81,82,83,86,87,84,85,88,89,90,91,94,95,92,93,96,97,98,99,102,103,100,101,104,105,106,107,110,111,108,109,112,113,114,115,118,119,116,117,120,121,122,123,126,127,124,125,130,131,128,129,132,133,134,135,138,139,136,137,140,141,142,143,146,147,144,145,148,149,150,151,154,155,152,153,156,157,158,159,162,163,160,161,164,165,166,167,170,171,168,169,172,173,174,175,178,179,176,177,180,181,182,183,186,187,184,185,188,189,190,191,194,195,192,193,196,197,198,199,202,203,200,201,204,205,206,207,210,211,208,209,212,213,214,215,218,219,216,217,220,221,222,223,226,227,224,225,228,229,230,231,234,235,232,233,236,237,238,239,242,243,240,241,244,245,246,247,250,251,248,249,252,253,254,255]
def profileRows : Array Nat := #[167,1,206,2,20,4,24,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0201
