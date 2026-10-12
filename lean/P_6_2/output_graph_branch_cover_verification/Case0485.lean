import P_6_2.output_graph_branch_cover_verification.Case0485Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0485

def nodeCount : Nat := 40
def rootIndex : Nat := 39
def caseKey : Nat := 4313401236

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,6,8,5,5,3,5,6,6,4,6,5,5,4,6,5,5,5,7,4,4,3,5,6,6,6,8,7,7,6,8,7,7,9,11,8,8,4,6,7,7,5,7,6,6,5,7,6,6,6,8,5,5,3,5,6,6,6,8,7,7,4,6,5,5,7,9,6,6,6,8,9,9,7,9,8,8,5,7,6,6,6,8,5,5,4,6,7,7,7,9,8,8,5,7,6,6,8,10,7,7,5,7,8,8,6,8,7,7,4,6,5,5,5,7,4,4,3,5,4,4,4,6,7,7,6,8,5,5,7,9,8,8,6,8,7,7,5,7,8,8,7,9,6,6,6,8,7,7,4,6,5,5,5,7,8,8,7,9,6,6,8,10,9,9,5,7,6,6,4,6,7,7,6,8,5,5,5,7,6,6,6,8,7,7,7,9,10,10,7,9,6,6,8,10,9,9,9,11,10,10,8,10,11,11,8,10,7,7,7,9,8,8,5,7,6,6,6,8,9,9,6,8,5,5,7,9,8,8,6,8,7,7,5,7,8,8,5,7,4,4,4,6,5,5]
def originalPoints : Array Nat := #[0,1,4,5,8,9,12,13,22,23,18,19,30,31,26,27,24,25,28,29,16,17,20,21,14,15,10,11,6,7,2,3,64,65,68,69,72,73,76,77,86,87,82,83,94,95,90,91,88,89,92,93,80,81,84,85,78,79,74,75,70,71,66,67,98,99,102,103,106,107,110,111,116,117,112,113,124,125,120,121,122,123,126,127,114,115,118,119,108,109,104,105,100,101,96,97,34,35,38,39,42,43,46,47,52,53,48,49,60,61,56,57,58,59,62,63,50,51,54,55,44,45,40,41,36,37,32,33,128,129,132,133,136,137,140,141,150,151,146,147,158,159,154,155,152,153,156,157,144,145,148,149,142,143,138,139,134,135,130,131,192,193,196,197,200,201,204,205,214,215,210,211,222,223,218,219,216,217,220,221,208,209,212,213,206,207,202,203,198,199,194,195,226,227,230,231,234,235,238,239,244,245,240,241,252,253,248,249,250,251,254,255,242,243,246,247,236,237,232,233,228,229,224,225,162,163,166,167,170,171,174,175,180,181,176,177,188,189,184,185,186,187,190,191,178,179,182,183,172,173,168,169,164,165,160,161]
def profileRows : Array Nat := #[39,1,58,82,2,156,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0485
