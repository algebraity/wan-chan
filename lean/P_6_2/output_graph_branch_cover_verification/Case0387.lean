import P_6_2.output_graph_branch_cover_verification.Case0387Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0387

def nodeCount : Nat := 12
def rootIndex : Nat := 11
def caseKey : Nat := 4298981692

def weights : Array Nat := #[0,2,3,3,3,3,4,6,3,5,4,4,6,6,5,7,3,5,4,4,6,6,5,7,4,6,3,3,7,7,4,6,3,5,6,6,4,4,5,7,4,6,5,5,5,5,4,6,4,6,5,5,5,5,4,6,7,9,6,6,8,8,5,7,3,5,6,6,4,4,5,7,4,6,5,5,5,5,4,6,4,6,5,5,5,5,4,6,7,9,6,6,8,8,5,7,4,6,7,7,3,3,4,6,7,9,8,8,6,6,5,7,7,9,8,8,6,6,5,7,8,10,7,7,7,7,4,6,4,6,5,5,5,5,4,6,5,7,8,8,6,6,7,9,7,9,6,6,8,8,5,7,6,8,7,7,7,7,6,8,5,7,6,6,8,8,7,9,4,6,7,7,7,7,8,10,6,8,5,5,9,9,6,8,7,9,8,8,10,10,9,11,7,9,8,8,6,6,5,7,6,8,9,9,5,5,6,8,8,10,7,7,7,7,4,6,9,11,10,10,8,8,7,9,6,8,7,7,7,7,6,8,7,9,10,10,8,8,9,11,9,11,8,8,10,10,7,9,8,10,9,9,9,9,8,10]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,16,17,18,19,20,21,22,23,34,35,32,33,38,39,36,37,50,51,48,49,54,55,52,53,64,65,66,67,68,69,70,71,80,81,82,83,84,85,86,87,98,99,96,97,102,103,100,101,114,115,112,113,118,119,116,117,132,133,134,135,128,129,130,131,148,149,150,151,144,145,146,147,166,167,164,165,162,163,160,161,182,183,180,181,178,179,176,177,196,197,198,199,192,193,194,195,212,213,214,215,208,209,210,211,230,231,228,229,226,227,224,225,246,247,244,245,242,243,240,241,8,9,10,11,12,13,14,15,24,25,26,27,28,29,30,31,42,43,40,41,46,47,44,45,58,59,56,57,62,63,60,61,72,73,74,75,76,77,78,79,88,89,90,91,92,93,94,95,106,107,104,105,110,111,108,109,122,123,120,121,126,127,124,125,140,141,142,143,136,137,138,139,156,157,158,159,152,153,154,155,174,175,172,173,170,171,168,169,190,191,188,189,186,187,184,185,204,205,206,207,200,201,202,203,220,221,222,223,216,217,218,219,238,239,236,237,234,235,232,233,254,255,252,253,250,251,248,249]
def profileRows : Array Nat := #[167,1,58,2,204,4,8,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0387
