import P_6_2.output_graph_branch_cover_verification.Case0007Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0007

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 219646

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,4,3,4,3,7,4,3,4,6,5,6,5,7,4,4,7,5,6,5,6,8,7,3,6,4,5,4,5,7,6,4,5,7,6,7,6,8,5,4,5,5,4,5,4,8,5,3,6,6,7,6,7,7,6,3,6,6,7,4,5,5,4,6,7,7,6,5,4,8,5,4,5,7,6,5,4,6,3,5,8,6,7,4,5,7,6,4,7,5,6,3,4,6,5,5,6,8,7,6,5,7,4,7,8,8,7,6,5,9,6,6,9,9,10,7,8,8,7,3,4,4,7,6,5,5,6,6,5,5,6,7,4,8,7,6,5,7,8,9,6,8,7,7,8,6,9,8,7,9,10,6,7,5,8,7,6,8,9,7,6,8,9,10,7,9,8,7,6,6,7,8,5,9,8,6,7,7,10,9,8,8,9,6,7,7,10,7,6,6,7,9,8,8,9,8,5,9,8,7,6,8,9,8,5,7,6,8,9,7,10,7,6,8,9,7,8,6,9,6,5,7,8,8,7,9,10,9,6,8,7,10,9,9,10,9,6,10,9,9,10,10,13,10,9,9,10]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,9,8,11,10,13,12,15,14,17,16,19,18,21,20,23,22,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,41,40,43,42,45,44,47,46,49,48,51,50,53,52,55,54,56,57,58,59,60,61,62,63,68,69,70,71,64,65,66,67,77,76,79,78,73,72,75,74,85,84,87,86,81,80,83,82,92,93,94,95,88,89,90,91,100,101,102,103,96,97,98,99,109,108,111,110,105,104,107,106,117,116,119,118,113,112,115,114,124,125,126,127,120,121,122,123,128,129,130,131,132,133,134,135,137,136,139,138,141,140,143,142,145,144,147,146,149,148,151,150,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,169,168,171,170,173,172,175,174,177,176,179,178,181,180,183,182,184,185,186,187,188,189,190,191,196,197,198,199,192,193,194,195,205,204,207,206,201,200,203,202,213,212,215,214,209,208,211,210,220,221,222,223,216,217,218,219,228,229,230,231,224,225,226,227,237,236,239,238,233,232,235,234,245,244,247,246,241,240,243,242,252,253,254,255,248,249,250,251]
def profileRows : Array Nat := #[155,93,1,110,2,4,8,112,16,32,64,128,128]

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

end TanukiP62.OutputGraphBranchCover.Case0007
