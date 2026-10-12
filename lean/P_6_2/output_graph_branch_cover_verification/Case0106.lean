import P_6_2.output_graph_branch_cover_verification.Case0106Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0106

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 19518806

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,4,3,4,3,7,4,3,6,6,7,6,7,7,6,4,5,5,4,5,4,8,5,3,4,6,5,6,5,7,4,4,7,5,6,5,6,8,7,6,7,9,8,9,8,10,7,5,8,6,7,6,7,9,8,3,6,4,5,4,5,7,6,4,5,7,6,7,6,8,5,6,9,7,8,7,8,10,9,5,6,8,7,8,7,9,6,6,7,7,6,7,6,10,7,5,8,8,9,8,9,9,8,9,10,10,9,10,9,13,10,6,9,9,10,9,10,10,9,4,5,5,8,7,6,6,7,7,6,6,7,8,5,9,8,5,6,6,9,8,7,7,8,6,5,5,6,7,4,8,7,5,4,6,7,8,5,7,6,6,7,5,8,7,6,8,9,6,5,7,8,9,6,8,7,5,6,4,7,6,5,7,8,5,6,4,7,6,5,7,8,6,5,7,8,9,6,8,7,6,7,5,8,7,6,8,9,5,4,6,7,8,5,7,6,6,5,5,6,7,4,8,7,5,6,6,9,8,7,7,8,7,6,6,7,8,5,9,8,4,5,5,8,7,6,6,7]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,9,8,11,10,13,12,15,14,24,25,26,27,28,29,30,31,17,16,19,18,21,20,23,22,97,96,99,98,101,100,103,102,104,105,106,107,108,109,110,111,121,120,123,122,125,124,127,126,112,113,114,115,116,117,118,119,128,129,130,131,132,133,134,135,137,136,139,138,141,140,143,142,152,153,154,155,156,157,158,159,145,144,147,146,149,148,151,150,225,224,227,226,229,228,231,230,232,233,234,235,236,237,238,239,249,248,251,250,253,252,255,254,240,241,242,243,244,245,246,247,32,33,34,35,36,37,38,39,41,40,43,42,45,44,47,46,56,57,58,59,60,61,62,63,49,48,51,50,53,52,55,54,65,64,67,66,69,68,71,70,72,73,74,75,76,77,78,79,89,88,91,90,93,92,95,94,80,81,82,83,84,85,86,87,160,161,162,163,164,165,166,167,169,168,171,170,173,172,175,174,184,185,186,187,188,189,190,191,177,176,179,178,181,180,183,182,193,192,195,194,197,196,199,198,200,201,202,203,204,205,206,207,217,216,219,218,221,220,223,222,208,209,210,211,212,213,214,215]
def profileRows : Array Nat := #[112,59,93,1,158,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0106
