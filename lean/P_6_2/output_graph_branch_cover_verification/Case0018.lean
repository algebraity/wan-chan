import P_6_2.output_graph_branch_cover_verification.Case0018Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0018

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 472566

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,6,4,5,4,5,7,6,3,4,4,7,6,5,5,6,4,5,3,6,5,4,6,7,3,4,6,5,4,7,5,6,4,5,5,4,3,6,6,7,4,3,5,6,5,6,4,7,7,6,6,7,6,7,7,10,3,4,6,5,6,5,7,4,6,7,7,6,7,6,10,7,6,5,7,8,9,6,8,7,7,6,6,7,8,5,9,8,6,5,9,6,7,8,8,7,7,6,8,5,6,7,9,8,7,4,8,7,8,7,7,8,10,7,9,8,9,8,10,11,3,6,4,5,4,5,7,6,4,7,7,8,7,8,8,7,6,7,5,8,7,6,8,9,5,6,6,9,8,7,7,8,6,7,7,6,5,8,8,9,5,6,8,7,6,9,7,8,7,6,6,7,6,7,7,10,8,7,9,10,9,10,8,11,4,5,5,4,5,4,8,5,5,6,8,7,8,7,9,6,7,6,6,7,8,5,9,8,6,5,7,8,9,6,8,7,7,6,8,5,6,7,9,8,6,5,9,6,7,8,8,7,8,5,7,6,7,6,8,9,9,6,10,9,10,9,9,10]
def originalPoints : Array Nat := #[0,1,2,3,5,4,7,6,8,9,10,11,13,12,15,14,16,17,18,19,21,20,23,22,24,25,26,27,29,28,31,30,33,32,35,34,36,37,38,39,41,40,43,42,44,45,46,47,49,48,51,50,52,53,54,55,57,56,59,58,60,61,62,63,64,65,66,67,69,68,71,70,72,73,74,75,77,76,79,78,80,81,82,83,85,84,87,86,88,89,90,91,93,92,95,94,97,96,99,98,100,101,102,103,105,104,107,106,108,109,110,111,113,112,115,114,116,117,118,119,121,120,123,122,124,125,126,127,128,129,130,131,133,132,135,134,136,137,138,139,141,140,143,142,144,145,146,147,149,148,151,150,152,153,154,155,157,156,159,158,161,160,163,162,164,165,166,167,169,168,171,170,172,173,174,175,177,176,179,178,180,181,182,183,185,184,187,186,188,189,190,191,192,193,194,195,197,196,199,198,200,201,202,203,205,204,207,206,208,209,210,211,213,212,215,214,216,217,218,219,221,220,223,222,225,224,227,226,228,229,230,231,233,232,235,234,236,237,238,239,241,240,243,242,244,245,246,247,249,248,251,250,252,253,254,255]
def profileRows : Array Nat := #[101,142,55,1,2,4,56,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0018
