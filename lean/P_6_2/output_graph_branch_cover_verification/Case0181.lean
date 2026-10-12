import P_6_2.output_graph_branch_cover_verification.Case0181Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0181

def nodeCount : Nat := 40
def rootIndex : Nat := 39
def caseKey : Nat := 4295452564

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,6,8,5,5,3,5,6,6,4,6,5,5,4,6,5,5,5,7,4,4,3,5,4,4,6,8,5,5,4,6,7,7,7,9,8,8,4,6,5,5,5,7,4,4,3,5,6,6,4,6,5,5,3,3,4,6,6,6,5,7,6,6,5,7,9,9,6,8,6,6,7,9,7,7,6,8,7,7,6,8,8,8,5,7,6,6,5,7,9,9,6,8,7,7,8,10,10,10,9,11,7,7,6,8,8,8,5,7,6,6,7,9,7,7,6,8,3,5,6,6,4,6,5,5,6,8,7,7,7,9,6,6,6,8,9,9,5,7,6,6,7,9,8,8,6,8,5,5,6,8,7,7,7,9,6,6,7,9,10,10,8,10,9,9,7,9,8,8,6,8,5,5,6,8,9,9,5,7,6,6,4,4,5,7,5,5,4,6,7,7,6,8,8,8,5,7,7,7,8,10,6,6,5,7,8,8,7,9,7,7,4,6,7,7,6,8,8,8,5,7,8,8,9,11,9,9,8,10,8,8,7,9,7,7,4,6,7,7,8,10,6,6,5,7]
def originalPoints : Array Nat := #[0,1,4,5,8,9,12,13,20,21,16,17,28,29,24,25,26,27,30,31,18,19,22,23,14,15,10,11,6,7,2,3,38,39,34,35,46,47,42,43,50,51,54,55,58,59,62,63,60,61,56,57,52,53,48,49,40,41,44,45,32,33,36,37,64,65,68,69,72,73,76,77,84,85,80,81,92,93,88,89,90,91,94,95,82,83,86,87,78,79,74,75,70,71,66,67,102,103,98,99,110,111,106,107,114,115,118,119,122,123,126,127,124,125,120,121,116,117,112,113,104,105,108,109,96,97,100,101,128,129,132,133,136,137,140,141,148,149,144,145,156,157,152,153,154,155,158,159,146,147,150,151,142,143,138,139,134,135,130,131,166,167,162,163,174,175,170,171,178,179,182,183,186,187,190,191,188,189,184,185,180,181,176,177,168,169,172,173,160,161,164,165,192,193,196,197,200,201,204,205,212,213,208,209,220,221,216,217,218,219,222,223,210,211,214,215,206,207,202,203,198,199,194,195,230,231,226,227,238,239,234,235,242,243,246,247,250,251,254,255,252,253,248,249,244,245,240,241,232,233,236,237,224,225,228,229]
def profileRows : Array Nat := #[87,1,170,50,2,60,4,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0181
