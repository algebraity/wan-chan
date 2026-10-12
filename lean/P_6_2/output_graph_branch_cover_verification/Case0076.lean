import P_6_2.output_graph_branch_cover_verification.Case0076Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0076

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 2046262

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,6,5,6,5,7,4,3,6,6,7,6,7,7,6,4,5,7,6,7,6,8,5,3,6,6,7,6,7,7,6,4,5,7,6,7,6,8,5,4,7,7,8,7,8,8,7,3,4,6,5,6,5,7,4,3,4,4,7,6,5,5,6,4,3,5,6,7,4,6,5,4,5,5,8,7,6,6,7,7,6,8,9,10,7,9,8,6,7,7,10,9,8,8,9,5,4,6,7,8,5,7,6,5,6,6,9,8,7,7,8,6,5,7,8,9,6,8,7,4,5,5,4,5,4,8,5,5,8,6,7,6,7,9,8,5,6,6,5,6,5,9,6,4,7,5,6,5,6,8,7,5,6,6,5,6,5,9,6,4,7,5,6,5,6,8,7,8,9,9,8,9,8,12,9,5,8,6,7,6,7,9,8,7,6,6,7,8,5,9,8,6,7,5,8,7,6,8,9,6,5,5,6,7,4,8,7,7,8,6,9,8,7,9,10,8,7,7,8,9,6,10,9,5,6,4,7,6,5,7,8,9,8,8,9,10,7,11,10,8,9,7,10,9,8,10,11]
def originalPoints : Array Nat := #[0,1,4,5,9,8,13,12,16,17,20,21,25,24,29,28,32,33,36,37,41,40,45,44,48,49,52,53,57,56,61,60,80,81,84,85,89,88,93,92,64,65,68,69,73,72,77,76,112,113,116,117,121,120,125,124,96,97,100,101,105,104,109,108,128,129,132,133,137,136,141,140,144,145,148,149,153,152,157,156,160,161,164,165,169,168,173,172,176,177,180,181,185,184,189,188,208,209,212,213,217,216,221,220,192,193,196,197,201,200,205,204,240,241,244,245,249,248,253,252,224,225,228,229,233,232,237,236,2,3,6,7,11,10,15,14,18,19,22,23,27,26,31,30,34,35,38,39,43,42,47,46,50,51,54,55,59,58,63,62,82,83,86,87,91,90,95,94,66,67,70,71,75,74,79,78,114,115,118,119,123,122,127,126,98,99,102,103,107,106,111,110,130,131,134,135,139,138,143,142,146,147,150,151,155,154,159,158,162,163,166,167,171,170,175,174,178,179,182,183,187,186,191,190,210,211,214,215,219,218,223,222,194,195,198,199,203,202,207,206,242,243,246,247,251,250,255,254,226,227,230,231,235,234,239,238]
def profileRows : Array Nat := #[91,98,141,1,14,2,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0076
