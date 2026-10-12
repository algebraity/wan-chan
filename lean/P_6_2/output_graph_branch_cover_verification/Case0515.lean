import P_6_2.output_graph_branch_cover_verification.Case0515Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0515

def nodeCount : Nat := 12
def rootIndex : Nat := 11
def caseKey : Nat := 4313694492

def weights : Array Nat := #[0,2,3,3,3,3,4,6,3,5,4,4,6,6,5,7,3,5,4,4,6,6,5,7,4,6,3,3,7,7,4,6,3,5,6,6,6,6,7,9,4,6,5,5,7,7,6,8,4,6,5,5,7,7,6,8,7,9,6,6,10,10,7,9,3,5,6,6,6,6,7,9,4,6,5,5,7,7,6,8,4,6,5,5,7,7,6,8,7,9,6,6,10,10,7,9,4,6,7,7,7,7,8,10,7,9,8,8,10,10,9,11,7,9,8,8,10,10,9,11,8,10,7,7,11,11,8,10,4,6,5,5,5,5,4,6,5,7,8,8,6,6,7,9,7,9,6,6,8,8,5,7,6,8,7,7,7,7,6,8,5,7,6,6,6,6,5,7,4,6,7,7,5,5,6,8,6,8,5,5,7,7,4,6,7,9,8,8,8,8,7,9,5,7,6,6,6,6,5,7,4,6,7,7,5,5,6,8,6,8,5,5,7,7,4,6,7,9,8,8,8,8,7,9,4,6,5,5,5,5,4,6,5,7,8,8,6,6,7,9,7,9,6,6,8,8,5,7,6,8,7,7,7,7,6,8]
def originalPoints : Array Nat := #[0,1,2,3,12,13,14,15,16,17,18,19,28,29,30,31,34,35,32,33,46,47,44,45,50,51,48,49,62,63,60,61,64,65,66,67,76,77,78,79,80,81,82,83,92,93,94,95,98,99,96,97,110,111,108,109,114,115,112,113,126,127,124,125,128,129,130,131,140,141,142,143,144,145,146,147,156,157,158,159,162,163,160,161,174,175,172,173,178,179,176,177,190,191,188,189,192,193,194,195,204,205,206,207,208,209,210,211,220,221,222,223,226,227,224,225,238,239,236,237,242,243,240,241,254,255,252,253,4,5,6,7,8,9,10,11,20,21,22,23,24,25,26,27,38,39,36,37,42,43,40,41,54,55,52,53,58,59,56,57,68,69,70,71,72,73,74,75,84,85,86,87,88,89,90,91,102,103,100,101,106,107,104,105,118,119,116,117,122,123,120,121,132,133,134,135,136,137,138,139,148,149,150,151,152,153,154,155,166,167,164,165,170,171,168,169,182,183,180,181,186,187,184,185,196,197,198,199,200,201,202,203,212,213,214,215,216,217,218,219,230,231,228,229,234,235,232,233,246,247,244,245,250,251,248,249]
def profileRows : Array Nat := #[43,1,62,2,76,140,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0515
