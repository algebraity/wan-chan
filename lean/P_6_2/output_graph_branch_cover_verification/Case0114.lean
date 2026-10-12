import P_6_2.output_graph_branch_cover_verification.Case0114Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0114

def nodeCount : Nat := 12
def rootIndex : Nat := 11
def caseKey : Nat := 4295055292

def weights : Array Nat := #[0,2,3,3,3,3,4,6,3,5,4,4,4,4,3,5,3,3,4,6,4,6,7,7,6,6,5,7,5,7,6,6,3,5,4,4,6,6,5,7,6,8,5,5,7,7,4,6,4,4,3,5,5,7,6,6,7,7,4,6,6,8,5,5,3,5,6,6,4,4,5,7,4,6,5,5,7,7,6,8,4,4,5,7,3,5,6,6,5,5,4,6,6,8,7,7,4,6,5,5,5,5,4,6,5,7,4,4,8,8,5,7,7,7,6,8,6,8,7,7,8,8,5,7,9,11,8,8,3,5,6,6,6,6,7,9,4,6,5,5,5,5,4,6,4,4,5,7,5,7,8,8,5,5,4,6,4,6,5,5,6,8,7,7,9,9,8,10,7,9,6,6,8,8,5,7,5,5,4,6,6,8,7,7,6,6,3,5,5,7,4,4,6,8,9,9,7,7,8,10,5,7,6,6,8,8,7,9,5,5,6,8,4,6,7,7,4,4,3,5,5,7,6,6,7,9,8,8,8,8,7,9,6,8,5,5,9,9,6,8,8,8,7,9,7,9,8,8,7,7,4,6,8,10,7,7]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,10,11,8,9,14,15,12,13,16,17,18,19,20,21,22,23,26,27,24,25,30,31,28,29,32,33,34,35,36,37,38,39,42,43,40,41,46,47,44,45,48,49,50,51,52,53,54,55,58,59,56,57,62,63,60,61,64,65,66,67,68,69,70,71,74,75,72,73,78,79,76,77,80,81,82,83,84,85,86,87,90,91,88,89,94,95,92,93,96,97,98,99,100,101,102,103,106,107,104,105,110,111,108,109,112,113,114,115,116,117,118,119,122,123,120,121,126,127,124,125,152,153,154,155,156,157,158,159,146,147,144,145,150,151,148,149,136,137,138,139,140,141,142,143,130,131,128,129,134,135,132,133,184,185,186,187,188,189,190,191,178,179,176,177,182,183,180,181,168,169,170,171,172,173,174,175,162,163,160,161,166,167,164,165,216,217,218,219,220,221,222,223,210,211,208,209,214,215,212,213,200,201,202,203,204,205,206,207,194,195,192,193,198,199,196,197,248,249,250,251,252,253,254,255,242,243,240,241,246,247,244,245,232,233,234,235,236,237,238,239,226,227,224,225,230,231,228,229]
def profileRows : Array Nat := #[31,1,170,2,204,4,8,240,16,32,64,128,0]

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

end TanukiP62.OutputGraphBranchCover.Case0114
