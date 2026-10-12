import P_6_2.output_graph_branch_cover_verification.Case0026Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0026

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 604150

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,6,5,6,5,7,4,3,6,4,5,4,5,7,6,4,5,5,4,5,4,8,5,3,4,4,7,6,5,5,6,4,3,5,6,7,4,6,5,4,5,3,6,5,4,6,7,7,6,6,7,8,5,9,8,3,4,6,5,4,7,5,6,4,3,7,4,5,6,6,5,4,5,5,4,3,6,6,7,7,6,8,5,6,7,9,8,4,3,5,6,5,6,4,7,7,4,8,7,8,7,7,8,7,6,6,7,6,7,7,10,8,5,7,6,7,6,8,9,4,5,5,4,5,4,8,5,5,8,6,7,6,7,9,8,5,6,8,7,8,7,9,6,4,7,7,8,7,8,8,7,7,6,6,7,8,5,9,8,6,7,5,8,7,6,8,9,6,5,7,8,9,6,8,7,7,8,8,11,10,9,9,10,7,6,8,5,6,7,9,8,6,7,7,6,5,8,8,9,6,5,9,6,7,8,8,7,7,8,10,9,8,11,9,10,8,5,7,6,7,6,8,9,9,8,8,9,8,9,9,12,9,6,10,9,10,9,9,10,8,7,9,10,9,10,8,11]
def originalPoints : Array Nat := #[0,1,2,3,5,4,7,6,8,9,10,11,13,12,15,14,16,17,18,19,21,20,23,22,24,25,26,27,29,28,31,30,32,33,34,35,37,36,39,38,40,41,42,43,45,44,47,46,48,49,50,51,53,52,55,54,56,57,58,59,61,60,63,62,65,64,67,66,68,69,70,71,73,72,75,74,76,77,78,79,81,80,83,82,84,85,86,87,89,88,91,90,92,93,94,95,97,96,99,98,100,101,102,103,105,104,107,106,108,109,110,111,113,112,115,114,116,117,118,119,121,120,123,122,124,125,126,127,128,129,130,131,133,132,135,134,136,137,138,139,141,140,143,142,144,145,146,147,149,148,151,150,152,153,154,155,157,156,159,158,160,161,162,163,165,164,167,166,168,169,170,171,173,172,175,174,176,177,178,179,181,180,183,182,184,185,186,187,189,188,191,190,193,192,195,194,196,197,198,199,201,200,203,202,204,205,206,207,209,208,211,210,212,213,214,215,217,216,219,218,220,221,222,223,225,224,227,226,228,229,230,231,233,232,235,234,236,237,238,239,241,240,243,242,244,245,246,247,249,248,251,250,252,253,254,255]
def profileRows : Array Nat := #[205,150,103,1,2,4,120,8,16,32,64,128,128]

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

end TanukiP62.OutputGraphBranchCover.Case0026
