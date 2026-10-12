import P_6_2.output_graph_branch_cover_verification.Case0393Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0393

def nodeCount : Nat := 12
def rootIndex : Nat := 11
def caseKey : Nat := 4299250492

def weights : Array Nat := #[0,2,3,3,3,3,4,6,3,3,4,6,4,6,7,7,3,5,4,4,6,6,5,7,4,4,3,5,5,7,6,6,3,5,6,6,4,4,5,7,4,4,5,7,3,5,6,6,4,6,5,5,5,5,4,6,7,7,6,8,6,8,7,7,3,5,6,6,4,4,5,7,6,6,7,9,5,7,8,8,4,6,5,5,5,5,4,6,5,5,4,6,4,6,5,5,6,8,9,9,5,5,6,8,7,7,8,10,4,6,7,7,5,7,6,6,4,4,3,5,8,8,7,9,5,7,6,6,4,6,5,5,5,5,4,6,7,7,6,8,6,8,7,7,7,9,6,6,8,8,5,7,8,8,5,7,7,9,6,6,5,7,6,6,8,8,7,9,6,6,5,7,7,9,8,8,6,8,5,5,9,9,6,8,9,9,6,8,10,12,9,9,7,9,8,8,6,6,5,7,10,10,9,11,7,9,8,8,8,10,7,7,7,7,4,6,9,9,6,8,6,8,5,5,8,10,9,9,9,9,8,10,9,9,8,10,8,10,9,9,7,9,6,6,8,8,5,7,10,10,7,9,9,11,8,8]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,18,19,16,17,22,23,20,21,26,27,24,25,30,31,28,29,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,50,51,48,49,54,55,52,53,58,59,56,57,62,63,60,61,84,85,86,87,80,81,82,83,92,93,94,95,88,89,90,91,70,71,68,69,66,67,64,65,78,79,76,77,74,75,72,73,116,117,118,119,112,113,114,115,124,125,126,127,120,121,122,123,102,103,100,101,98,99,96,97,110,111,108,109,106,107,104,105,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,146,147,144,145,150,151,148,149,154,155,152,153,158,159,156,157,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,178,179,176,177,182,183,180,181,186,187,184,185,190,191,188,189,212,213,214,215,208,209,210,211,220,221,222,223,216,217,218,219,198,199,196,197,194,195,192,193,206,207,204,205,202,203,200,201,244,245,246,247,240,241,242,243,252,253,254,255,248,249,250,251,230,231,228,229,226,227,224,225,238,239,236,237,234,235,232,233]
def profileRows : Array Nat := #[31,1,210,2,228,4,120,8,16,32,64,128,128]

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

end TanukiP62.OutputGraphBranchCover.Case0393
