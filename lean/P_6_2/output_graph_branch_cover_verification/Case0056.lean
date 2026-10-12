import P_6_2.output_graph_branch_cover_verification.Case0056Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0056

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 1535766

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,6,5,4,7,5,6,3,6,4,5,6,7,5,4,4,5,5,4,5,8,4,5,3,4,6,5,6,5,7,4,6,5,9,6,7,8,8,7,6,7,7,6,9,8,8,5,7,6,8,5,8,9,7,6,3,6,4,5,4,5,7,6,6,7,7,6,5,8,8,9,6,9,5,6,7,8,8,7,7,8,6,5,6,9,7,8,4,5,5,4,5,4,8,5,7,6,8,5,6,7,9,8,7,8,6,5,8,7,9,6,8,7,7,4,7,8,8,7,3,6,6,7,6,7,7,6,4,5,7,6,5,8,6,7,4,7,5,6,7,8,6,5,7,8,8,7,8,11,7,8,4,5,7,6,7,6,8,5,5,4,8,5,6,7,7,6,5,6,6,5,8,7,7,4,8,7,9,6,9,10,8,7,4,7,5,6,5,6,8,7,5,6,6,5,4,7,7,8,5,8,4,5,6,7,7,6,8,9,7,6,7,10,8,9,7,8,8,7,8,7,11,8,8,7,9,6,7,8,10,9,8,9,7,6,9,8,10,7,11,10,10,7,10,11,11,10]
def originalPoints : Array Nat := #[0,1,2,3,5,4,7,6,9,8,11,10,12,13,14,15,18,19,16,17,23,22,21,20,27,26,25,24,30,31,28,29,32,33,34,35,37,36,39,38,41,40,43,42,44,45,46,47,50,51,48,49,55,54,53,52,59,58,57,56,62,63,60,61,64,65,66,67,69,68,71,70,73,72,75,74,76,77,78,79,82,83,80,81,87,86,85,84,91,90,89,88,94,95,92,93,96,97,98,99,101,100,103,102,105,104,107,106,108,109,110,111,114,115,112,113,119,118,117,116,123,122,121,120,126,127,124,125,128,129,130,131,133,132,135,134,137,136,139,138,140,141,142,143,146,147,144,145,151,150,149,148,155,154,153,152,158,159,156,157,160,161,162,163,165,164,167,166,169,168,171,170,172,173,174,175,178,179,176,177,183,182,181,180,187,186,185,184,190,191,188,189,192,193,194,195,197,196,199,198,201,200,203,202,204,205,206,207,210,211,208,209,215,214,213,212,219,218,217,216,222,223,220,221,224,225,226,227,229,228,231,230,233,232,235,234,236,237,238,239,242,243,240,241,247,246,245,244,251,250,249,248,254,255,252,253]
def profileRows : Array Nat := #[45,86,152,31,1,2,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0056
