import P_6_2.output_graph_branch_cover_verification.Case0440Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0440

def nodeCount : Nat := 12
def rootIndex : Nat := 11
def caseKey : Nat := 4301898524

def weights : Array Nat := #[0,2,3,3,3,3,4,6,3,3,4,6,4,6,7,7,3,5,4,4,6,6,5,7,6,6,5,7,7,9,8,8,3,5,4,4,6,6,5,7,6,6,5,7,7,9,8,8,4,6,7,7,7,7,8,10,7,7,8,10,8,10,11,11,4,6,5,5,5,5,4,6,5,5,4,6,4,6,5,5,7,9,6,6,8,8,5,7,8,8,5,7,7,9,6,6,7,9,6,6,8,8,5,7,8,8,5,7,7,9,6,6,8,10,9,9,9,9,8,10,9,9,8,10,8,10,9,9,4,4,5,7,5,7,8,8,5,7,8,8,8,8,9,11,5,5,4,6,6,8,7,7,6,8,7,7,9,9,8,10,5,5,4,6,6,8,7,7,6,8,7,7,9,9,8,10,4,4,5,7,5,7,8,8,5,7,8,8,8,8,9,11,6,6,5,7,5,7,6,6,5,7,6,6,6,6,5,7,7,7,4,6,6,8,5,5,6,8,5,5,7,7,4,6,7,7,4,6,6,8,5,5,6,8,5,5,7,7,4,6,6,6,5,7,5,7,6,6,5,7,6,6,6,6,5,7]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,24,25,26,27,28,29,30,31,34,35,32,33,38,39,36,37,58,59,56,57,62,63,60,61,194,195,192,193,198,199,196,197,218,219,216,217,222,223,220,221,224,225,226,227,228,229,230,231,248,249,250,251,252,253,254,255,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,42,43,40,41,46,47,44,45,50,51,48,49,54,55,52,53,202,203,200,201,206,207,204,205,210,211,208,209,214,215,212,213,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,64,65,66,67,68,69,70,71,88,89,90,91,92,93,94,95,98,99,96,97,102,103,100,101,122,123,120,121,126,127,124,125,130,131,128,129,134,135,132,133,154,155,152,153,158,159,156,157,160,161,162,163,164,165,166,167,184,185,186,187,188,189,190,191,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,106,107,104,105,110,111,108,109,114,115,112,113,118,119,116,117,138,139,136,137,142,143,140,141,146,147,144,145,150,151,148,149,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183]
def profileRows : Array Nat := #[119,1,186,2,216,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0440
