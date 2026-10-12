import P_6_2.output_graph_branch_cover_verification.Case0024Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0024

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 485878

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,6,5,4,7,5,6,3,6,4,5,6,7,5,4,4,5,5,4,5,8,4,5,3,6,4,5,6,7,5,4,4,5,5,4,5,8,4,5,4,7,7,8,7,8,8,7,3,4,6,5,4,7,5,6,3,4,6,5,6,5,7,4,6,5,9,6,7,8,8,7,6,7,7,6,9,8,8,5,7,6,8,5,8,9,7,6,6,7,7,6,9,8,8,5,7,6,8,5,8,9,7,6,7,8,10,9,10,9,11,8,6,5,9,6,7,8,8,7,3,6,4,5,4,5,7,6,6,7,7,6,5,8,8,9,6,9,5,6,7,8,8,7,7,8,6,5,6,9,7,8,6,9,5,6,7,8,8,7,7,8,6,5,6,9,7,8,7,10,8,9,8,9,11,10,6,7,7,6,5,8,8,9,4,5,5,4,5,4,8,5,7,6,8,5,6,7,9,8,7,8,6,5,8,7,9,6,8,7,7,4,7,8,8,7,7,8,6,5,8,7,9,6,8,7,7,4,7,8,8,7,8,9,9,8,9,8,12,9,7,6,8,5,6,7,9,8]
def originalPoints : Array Nat := #[0,1,2,3,5,4,7,6,17,16,19,18,20,21,22,23,26,27,24,25,31,30,29,28,11,10,9,8,14,15,12,13,34,35,32,33,39,38,37,36,51,50,49,48,54,55,52,53,56,57,58,59,61,60,63,62,41,40,43,42,44,45,46,47,64,65,66,67,69,68,71,70,81,80,83,82,84,85,86,87,90,91,88,89,95,94,93,92,75,74,73,72,78,79,76,77,98,99,96,97,103,102,101,100,115,114,113,112,118,119,116,117,120,121,122,123,125,124,127,126,105,104,107,106,108,109,110,111,128,129,130,131,133,132,135,134,145,144,147,146,148,149,150,151,154,155,152,153,159,158,157,156,139,138,137,136,142,143,140,141,162,163,160,161,167,166,165,164,179,178,177,176,182,183,180,181,184,185,186,187,189,188,191,190,169,168,171,170,172,173,174,175,192,193,194,195,197,196,199,198,209,208,211,210,212,213,214,215,218,219,216,217,223,222,221,220,203,202,201,200,206,207,204,205,226,227,224,225,231,230,229,228,243,242,241,240,246,247,244,245,248,249,250,251,253,252,255,254,233,232,235,234,236,237,238,239]
def profileRows : Array Nat := #[93,174,55,1,2,4,56,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0024
