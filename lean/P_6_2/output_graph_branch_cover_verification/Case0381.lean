import P_6_2.output_graph_branch_cover_verification.Case0381Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0381

def nodeCount : Nat := 136
def rootIndex : Nat := 135
def caseKey : Nat := 4297939228

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,6,6,4,6,5,5,3,5,4,4,6,8,5,5,4,6,5,5,5,7,4,4,3,5,4,4,6,8,5,5,6,8,7,7,7,9,6,6,4,6,7,7,7,9,8,8,5,7,8,8,6,8,7,7,3,5,4,4,4,6,7,7,6,8,7,7,5,7,8,8,6,8,5,5,7,9,8,8,7,9,6,6,6,8,7,7,4,6,3,3,5,7,6,6,7,9,6,6,6,8,7,7,5,7,6,6,6,8,9,9,6,8,7,7,5,7,8,8,4,4,5,7,7,7,6,8,5,5,6,8,6,6,5,7,7,7,6,8,10,10,7,9,6,6,5,7,7,7,4,6,5,5,4,6,8,8,5,7,6,6,5,7,7,7,4,6,6,6,7,9,9,9,8,10,5,5,6,8,6,6,5,7,5,5,4,6,6,6,7,9,6,6,5,7,5,5,6,8,8,8,5,7,9,9,8,10,7,7,4,6,6,6,5,7,8,8,5,7,9,9,8,10,9,9,6,8,8,8,7,9,9,9,8,10,10,10,11,13,8,8,7,9,7,7,8,10]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,8,9,10,11,14,15,12,13,24,25,26,27,30,31,28,29,16,17,18,19,22,23,20,21,32,33,34,35,38,39,36,37,40,41,42,43,46,47,44,45,56,57,58,59,62,63,60,61,48,49,50,51,54,55,52,53,66,67,64,65,68,69,70,71,74,75,72,73,76,77,78,79,90,91,88,89,92,93,94,95,82,83,80,81,84,85,86,87,98,99,96,97,100,101,102,103,106,107,104,105,108,109,110,111,122,123,120,121,124,125,126,127,114,115,112,113,116,117,118,119,128,129,130,131,134,135,132,133,136,137,138,139,142,143,140,141,152,153,154,155,158,159,156,157,144,145,146,147,150,151,148,149,160,161,162,163,166,167,164,165,168,169,170,171,174,175,172,173,184,185,186,187,190,191,188,189,176,177,178,179,182,183,180,181,194,195,192,193,196,197,198,199,202,203,200,201,204,205,206,207,218,219,216,217,220,221,222,223,210,211,208,209,212,213,214,215,226,227,224,225,228,229,230,231,234,235,232,233,236,237,238,239,250,251,248,249,252,253,254,255,242,243,240,241,244,245,246,247]
def profileRows : Array Nat := #[199,1,118,2,152,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0381
