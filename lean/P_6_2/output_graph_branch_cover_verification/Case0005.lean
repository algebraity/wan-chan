import P_6_2.output_graph_branch_cover_verification.Case0005Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0005

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 219006

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,4,7,6,5,5,6,3,4,6,5,4,7,5,6,4,3,5,6,5,6,4,7,3,6,4,5,4,5,7,6,4,5,3,6,5,4,6,7,4,5,5,4,3,6,6,7,7,6,6,7,6,7,7,10,3,6,6,7,4,5,5,4,4,5,5,8,5,4,4,5,4,5,7,6,3,6,4,5,7,6,8,9,6,7,5,8,4,7,5,6,3,4,6,5,7,8,6,9,6,5,7,8,7,8,8,7,4,7,7,8,8,7,7,8,5,6,6,9,3,4,4,7,6,5,5,6,4,7,7,8,7,8,8,7,6,5,7,8,7,8,6,9,5,6,8,7,6,9,7,8,6,7,5,8,7,6,8,9,5,8,6,7,6,7,9,8,7,6,6,7,6,7,7,10,8,9,9,8,7,10,10,11,6,7,7,10,7,6,6,7,5,8,8,9,6,7,7,6,7,6,8,9,6,7,5,8,8,9,11,10,7,10,8,9,7,8,6,9,6,5,7,8,8,11,9,10,7,8,10,9,10,9,9,10,7,8,8,11,9,10,10,9,6,9,9,10]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,68,69,70,71,64,65,66,67,76,77,78,79,72,73,74,75,84,85,86,87,80,81,82,83,92,93,94,95,88,89,90,91,100,101,102,103,96,97,98,99,108,109,110,111,104,105,106,107,116,117,118,119,112,113,114,115,124,125,126,127,120,121,122,123,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,196,197,198,199,192,193,194,195,204,205,206,207,200,201,202,203,212,213,214,215,208,209,210,211,220,221,222,223,216,217,218,219,228,229,230,231,224,225,226,227,236,237,238,239,232,233,234,235,244,245,246,247,240,241,242,243,252,253,254,255,248,249,250,251]
def profileRows : Array Nat := #[139,85,1,102,2,4,120,8,16,32,64,128,128]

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

end TanukiP62.OutputGraphBranchCover.Case0005
