import P_6_2.output_graph_branch_cover_verification.Case0340Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0340

def nodeCount : Nat := 40
def rootIndex : Nat := 39
def caseKey : Nat := 4296763796

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,6,8,5,5,3,5,6,6,4,6,5,5,4,6,5,5,5,7,4,4,4,4,5,7,5,5,4,6,7,7,6,8,8,8,5,7,7,7,8,10,6,6,5,7,8,8,7,9,7,7,4,6,4,4,5,7,7,7,6,8,5,5,4,6,8,8,5,7,7,7,8,10,8,8,7,9,6,6,5,7,7,7,4,6,4,6,7,7,5,7,6,6,5,7,6,6,6,8,5,5,7,9,10,10,6,8,7,7,6,8,7,7,5,7,4,4,4,6,7,7,5,7,6,6,5,7,6,6,6,8,5,5,7,9,10,10,6,8,7,7,6,8,7,7,5,7,4,4,4,4,5,7,7,7,6,8,5,5,4,6,8,8,5,7,7,7,8,10,8,8,7,9,6,6,5,7,7,7,4,6,4,4,5,7,5,5,4,6,7,7,6,8,8,8,5,7,7,7,8,10,6,6,5,7,8,8,7,9,7,7,4,6,4,6,7,7,7,9,8,8,7,9,8,8,10,12,9,9,7,9,10,10,8,10,9,9,8,10,9,9,9,11,8,8]
def originalPoints : Array Nat := #[0,1,32,33,96,97,64,65,128,129,160,161,224,225,192,193,194,195,226,227,162,163,130,131,66,67,98,99,34,35,2,3,4,5,36,37,100,101,68,69,132,133,164,165,228,229,196,197,198,199,230,231,166,167,134,135,70,71,102,103,38,39,6,7,8,9,40,41,104,105,72,73,136,137,168,169,232,233,200,201,202,203,234,235,170,171,138,139,74,75,106,107,42,43,10,11,12,13,44,45,108,109,76,77,140,141,172,173,236,237,204,205,206,207,238,239,174,175,142,143,78,79,110,111,46,47,14,15,16,17,48,49,112,113,80,81,144,145,176,177,240,241,208,209,210,211,242,243,178,179,146,147,82,83,114,115,50,51,18,19,20,21,52,53,116,117,84,85,148,149,180,181,244,245,212,213,214,215,246,247,182,183,150,151,86,87,118,119,54,55,22,23,24,25,56,57,120,121,88,89,152,153,184,185,248,249,216,217,218,219,250,251,186,187,154,155,90,91,122,123,58,59,26,27,28,29,60,61,124,125,92,93,156,157,188,189,252,253,220,221,222,223,254,255,190,191,158,159,94,95,126,127,62,63,30,31]
def profileRows : Array Nat := #[111,1,86,154,2,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0340
