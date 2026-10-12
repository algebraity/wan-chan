import P_6_2.output_graph_branch_cover_verification.Case0197Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0197

def nodeCount : Nat := 36
def rootIndex : Nat := 35
def caseKey : Nat := 4295583668

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,3,4,6,6,6,5,7,3,5,6,6,4,6,5,5,4,4,5,7,5,5,4,6,3,5,4,4,4,6,7,7,4,4,3,5,5,5,6,8,4,6,5,5,3,5,6,6,7,7,6,8,6,6,7,9,3,5,6,6,4,6,5,5,4,4,5,7,5,5,4,6,6,8,9,9,5,7,6,6,5,5,6,8,4,4,3,5,6,8,7,7,5,7,8,8,5,5,4,6,4,4,5,7,7,9,8,8,4,6,7,7,8,8,7,9,5,5,6,8,4,4,5,7,5,5,4,6,5,7,8,8,6,8,7,7,5,5,6,8,8,8,7,9,4,6,7,7,7,9,8,8,7,7,6,8,6,6,7,9,6,8,7,7,5,7,8,8,6,6,5,7,7,7,8,10,7,9,8,8,8,10,11,11,7,7,8,10,6,6,5,7,6,8,9,9,5,7,6,6,8,8,9,11,9,9,8,10,5,7,8,8,6,8,7,7,10,10,9,11,7,7,8,10,7,9,8,8,4,6,7,7,9,9,8,10,8,8,9,11,8,10,9,9,7,9,10,10]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,8,9,10,11,14,15,12,13,16,17,18,19,22,23,20,21,24,25,26,27,30,31,28,29,34,35,32,33,36,37,38,39,42,43,40,41,44,45,46,47,50,51,48,49,52,53,54,55,58,59,56,57,60,61,62,63,76,77,78,79,74,75,72,73,68,69,70,71,66,67,64,65,92,93,94,95,90,91,88,89,84,85,86,87,82,83,80,81,110,111,108,109,104,105,106,107,102,103,100,101,96,97,98,99,126,127,124,125,120,121,122,123,118,119,116,117,112,113,114,115,128,129,130,131,134,135,132,133,136,137,138,139,142,143,140,141,144,145,146,147,150,151,148,149,152,153,154,155,158,159,156,157,162,163,160,161,164,165,166,167,170,171,168,169,172,173,174,175,178,179,176,177,180,181,182,183,186,187,184,185,188,189,190,191,204,205,206,207,202,203,200,201,196,197,198,199,194,195,192,193,220,221,222,223,218,219,216,217,212,213,214,215,210,211,208,209,238,239,236,237,232,233,234,235,230,231,228,229,224,225,226,227,254,255,252,253,248,249,250,251,246,247,244,245,240,241,242,243]
def profileRows : Array Nat := #[175,1,212,102,2,4,120,8,16,32,64,128,128]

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

end TanukiP62.OutputGraphBranchCover.Case0197
