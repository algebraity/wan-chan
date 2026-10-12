import P_6_2.output_graph_branch_cover_verification.Case0066Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0066

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 1777558

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,4,7,6,5,5,6,3,6,6,7,4,5,5,4,4,5,5,8,5,4,4,5,3,4,6,5,6,5,7,4,6,5,7,8,9,6,8,7,6,7,9,8,7,6,8,5,7,6,8,9,8,5,7,6,3,6,4,5,4,5,7,6,6,7,5,8,7,6,8,9,6,9,7,8,5,6,8,7,7,8,6,9,6,5,7,8,4,5,5,4,5,4,8,5,7,6,6,7,8,5,9,8,7,8,8,7,6,5,9,6,8,7,7,8,7,4,8,7,3,6,6,7,6,7,7,6,4,5,5,8,7,6,6,7,6,9,9,10,7,8,8,7,5,6,6,9,6,5,5,6,4,5,7,6,7,6,8,5,5,4,6,7,8,5,7,6,7,8,10,9,8,7,9,6,6,5,7,8,7,4,6,5,6,9,7,8,7,8,10,9,7,8,6,9,8,7,9,10,9,12,10,11,8,9,11,10,8,9,7,10,7,6,8,9,5,6,6,5,6,5,9,6,6,5,5,6,7,4,8,7,8,9,9,8,7,6,10,7,7,6,6,7,6,3,7,6]
def originalPoints : Array Nat := #[0,2,4,6,10,8,14,12,16,18,20,22,26,24,30,28,25,27,29,31,19,17,23,21,9,11,13,15,3,1,7,5,32,34,36,38,42,40,46,44,48,50,52,54,58,56,62,60,57,59,61,63,51,49,55,53,41,43,45,47,35,33,39,37,96,98,100,102,106,104,110,108,112,114,116,118,122,120,126,124,121,123,125,127,115,113,119,117,105,107,109,111,99,97,103,101,64,66,68,70,74,72,78,76,80,82,84,86,90,88,94,92,89,91,93,95,83,81,87,85,73,75,77,79,67,65,71,69,128,130,132,134,138,136,142,140,144,146,148,150,154,152,158,156,153,155,157,159,147,145,151,149,137,139,141,143,131,129,135,133,160,162,164,166,170,168,174,172,176,178,180,182,186,184,190,188,185,187,189,191,179,177,183,181,169,171,173,175,163,161,167,165,224,226,228,230,234,232,238,236,240,242,244,246,250,248,254,252,249,251,253,255,243,241,247,245,233,235,237,239,227,225,231,229,192,194,196,198,202,200,206,204,208,210,212,214,218,216,222,220,217,219,221,223,211,209,215,213,201,203,205,207,195,193,199,197]
def profileRows : Array Nat := #[107,77,145,1,30,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0066
