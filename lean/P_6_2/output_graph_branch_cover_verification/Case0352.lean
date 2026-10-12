import P_6_2.output_graph_branch_cover_verification.Case0352Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0352

def nodeCount : Nat := 40
def rootIndex : Nat := 39
def caseKey : Nat := 4296890676

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,6,8,5,5,3,5,6,6,4,6,5,5,4,6,5,5,5,7,4,4,3,5,6,6,6,8,7,7,6,8,7,7,9,11,8,8,4,6,7,7,5,7,6,6,5,7,6,6,6,8,5,5,3,3,4,6,6,6,5,7,6,6,5,7,9,9,6,8,6,6,7,9,7,7,6,8,7,7,6,8,8,8,5,7,4,4,5,7,7,7,6,8,7,7,6,8,10,10,7,9,5,5,6,8,6,6,5,7,6,6,5,7,7,7,4,6,3,5,4,4,4,6,7,7,6,8,5,5,7,9,8,8,6,8,7,7,5,7,8,8,7,9,6,6,6,8,7,7,4,6,5,5,5,7,8,8,7,9,6,6,8,10,9,9,5,7,6,6,4,6,7,7,6,8,5,5,5,7,6,6,6,6,5,7,7,7,8,10,9,9,6,8,10,10,9,11,9,9,8,10,8,8,9,11,10,10,7,9,9,9,8,10,5,5,4,6,6,6,7,9,8,8,5,7,9,9,8,10,6,6,5,7,5,5,6,8,7,7,4,6,6,6,5,7]
def originalPoints : Array Nat := #[0,1,2,3,8,9,10,11,22,23,20,21,30,31,28,29,24,25,26,27,16,17,18,19,14,15,12,13,6,7,4,5,32,33,34,35,40,41,42,43,54,55,52,53,62,63,60,61,56,57,58,59,48,49,50,51,46,47,44,45,38,39,36,37,96,97,98,99,104,105,106,107,118,119,116,117,126,127,124,125,120,121,122,123,112,113,114,115,110,111,108,109,102,103,100,101,64,65,66,67,72,73,74,75,86,87,84,85,94,95,92,93,88,89,90,91,80,81,82,83,78,79,76,77,70,71,68,69,128,129,130,131,136,137,138,139,150,151,148,149,158,159,156,157,152,153,154,155,144,145,146,147,142,143,140,141,134,135,132,133,160,161,162,163,168,169,170,171,182,183,180,181,190,191,188,189,184,185,186,187,176,177,178,179,174,175,172,173,166,167,164,165,224,225,226,227,232,233,234,235,246,247,244,245,254,255,252,253,248,249,250,251,240,241,242,243,238,239,236,237,230,231,228,229,192,193,194,195,200,201,202,203,214,215,212,213,222,223,220,221,216,217,218,219,208,209,210,211,206,207,204,205,198,199,196,197]
def profileRows : Array Nat := #[71,1,116,154,2,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0352
