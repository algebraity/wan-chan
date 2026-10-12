import P_6_2.output_graph_branch_cover_verification.Case0362Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0362

def nodeCount : Nat := 36
def rootIndex : Nat := 35
def caseKey : Nat := 4297009556

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,3,3,3,5,4,4,4,6,7,7,6,8,5,5,5,7,6,6,3,5,6,6,6,8,7,7,4,6,5,5,5,7,4,4,4,6,5,5,5,7,8,8,5,7,4,4,4,6,5,5,4,4,5,7,5,5,4,6,5,5,4,6,8,8,5,7,7,7,6,8,6,6,7,9,8,8,5,7,9,9,8,10,7,7,8,10,8,8,7,9,6,6,5,7,9,9,6,8,8,8,7,9,7,7,8,10,7,7,4,6,8,8,7,9,4,4,5,7,7,7,6,8,7,7,6,8,8,8,5,7,5,5,4,6,6,6,7,9,8,8,5,7,7,7,6,8,7,7,8,10,10,10,9,11,8,8,7,9,9,9,6,8,6,6,5,7,7,7,8,10,7,7,4,6,6,6,5,7,4,6,7,7,5,7,6,6,5,7,6,6,8,10,7,7,5,7,6,6,4,6,7,7,6,8,5,5,7,9,8,8,7,9,10,10,8,10,9,9,6,8,7,7,9,11,8,8,6,8,7,7,5,7,8,8,5,7,4,4,6,8,7,7]
def originalPoints : Array Nat := #[0,1,16,17,32,33,48,49,80,81,64,65,112,113,96,97,128,129,144,145,160,161,176,177,208,209,192,193,240,241,224,225,194,195,210,211,226,227,242,243,146,147,130,131,178,179,162,163,66,67,82,83,98,99,114,115,18,19,2,3,50,51,34,35,4,5,20,21,36,37,52,53,84,85,68,69,116,117,100,101,132,133,148,149,164,165,180,181,212,213,196,197,244,245,228,229,198,199,214,215,230,231,246,247,150,151,134,135,182,183,166,167,70,71,86,87,102,103,118,119,22,23,6,7,54,55,38,39,8,9,24,25,40,41,56,57,88,89,72,73,120,121,104,105,136,137,152,153,168,169,184,185,216,217,200,201,248,249,232,233,202,203,218,219,234,235,250,251,154,155,138,139,186,187,170,171,74,75,90,91,106,107,122,123,26,27,10,11,58,59,42,43,12,13,28,29,44,45,60,61,92,93,76,77,124,125,108,109,140,141,156,157,172,173,188,189,220,221,204,205,252,253,236,237,206,207,222,223,238,239,254,255,158,159,142,143,190,191,174,175,78,79,94,95,110,111,126,127,30,31,14,15,62,63,46,47]
def profileRows : Array Nat := #[95,1,102,138,2,12,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0362
