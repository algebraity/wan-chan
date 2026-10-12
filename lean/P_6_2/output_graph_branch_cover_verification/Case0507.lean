import P_6_2.output_graph_branch_cover_verification.Case0507Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0507

def nodeCount : Nat := 40
def rootIndex : Nat := 39
def caseKey : Nat := 4313532820

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,6,8,5,5,3,5,6,6,4,6,5,5,4,6,5,5,5,7,4,4,3,5,4,4,6,8,5,5,4,6,7,7,7,9,8,8,6,8,7,7,7,9,6,6,5,7,8,8,6,8,7,7,3,5,6,6,4,6,5,5,6,8,7,7,7,9,6,6,4,6,7,7,7,9,8,8,5,7,6,6,8,10,7,7,4,6,5,5,5,7,4,4,5,7,8,8,6,8,7,7,5,7,6,6,8,10,7,7,4,6,7,7,7,9,8,8,4,6,7,7,5,7,6,6,5,7,6,6,6,8,5,5,7,9,10,10,6,8,7,7,6,8,7,7,5,7,4,4,5,7,6,6,6,8,5,5,4,6,7,7,5,7,6,6,8,10,9,9,7,9,6,6,5,7,8,8,4,6,5,5,7,9,10,10,6,8,7,7,8,10,9,9,7,9,6,6,8,10,11,11,9,11,10,10,7,9,8,8,8,10,7,7,6,8,7,7,5,7,4,4,5,7,8,8,4,6,5,5,7,9,8,8,8,10,7,7,4,6,7,7,5,7,6,6]
def originalPoints : Array Nat := #[0,1,16,17,48,49,32,33,64,65,80,81,112,113,96,97,98,99,114,115,82,83,66,67,34,35,50,51,18,19,2,3,128,129,144,145,176,177,160,161,192,193,208,209,240,241,224,225,226,227,242,243,210,211,194,195,162,163,178,179,146,147,130,131,164,165,180,181,148,149,132,133,228,229,244,245,212,213,196,197,198,199,214,215,246,247,230,231,134,135,150,151,182,183,166,167,36,37,52,53,20,21,4,5,100,101,116,117,84,85,68,69,70,71,86,87,118,119,102,103,6,7,22,23,54,55,38,39,8,9,24,25,56,57,40,41,72,73,88,89,120,121,104,105,106,107,122,123,90,91,74,75,42,43,58,59,26,27,10,11,136,137,152,153,184,185,168,169,200,201,216,217,248,249,232,233,234,235,250,251,218,219,202,203,170,171,186,187,154,155,138,139,172,173,188,189,156,157,140,141,236,237,252,253,220,221,204,205,206,207,222,223,254,255,238,239,142,143,158,159,190,191,174,175,44,45,60,61,28,29,12,13,108,109,124,125,92,93,76,77,78,79,94,95,126,127,110,111,14,15,30,31,62,63,46,47]
def profileRows : Array Nat := #[55,1,46,74,2,140,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0507
