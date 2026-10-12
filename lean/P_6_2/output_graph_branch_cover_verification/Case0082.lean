import P_6_2.output_graph_branch_cover_verification.Case0082Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0082

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 2703254

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,4,7,6,5,5,6,3,6,6,7,4,5,5,4,4,5,5,8,5,4,4,5,3,4,6,5,4,7,5,6,4,3,5,6,5,6,4,7,6,7,9,8,5,8,6,7,5,4,6,7,4,5,3,6,4,5,5,4,5,4,8,5,7,6,6,7,8,5,9,8,7,8,8,7,6,5,9,6,8,7,7,8,7,4,8,7,7,6,8,5,6,7,9,8,8,5,7,6,7,6,8,9,10,9,11,8,7,8,10,9,9,6,8,7,6,5,7,8,4,5,7,6,7,6,8,5,5,4,6,7,8,5,7,6,7,8,10,9,8,7,9,6,6,5,7,8,7,4,6,5,5,4,8,5,6,7,7,6,8,5,9,8,9,8,8,9,8,7,11,8,7,8,8,7,9,6,10,9,8,7,7,8,4,7,5,6,5,6,8,7,5,6,4,7,6,5,7,8,7,10,8,9,6,7,9,8,6,7,5,8,5,4,6,7,5,6,6,5,4,7,7,8,8,7,7,8,7,8,8,11,8,9,9,8,5,8,8,9,9,8,8,9,6,7,7,10]
def originalPoints : Array Nat := #[0,2,4,6,10,8,14,12,16,18,20,22,26,24,30,28,25,27,29,31,19,17,23,21,9,11,13,15,3,1,7,5,34,32,38,36,40,42,44,46,50,48,54,52,56,58,60,62,59,57,63,61,49,51,53,55,43,41,47,45,33,35,37,39,64,66,68,70,74,72,78,76,80,82,84,86,90,88,94,92,89,91,93,95,83,81,87,85,73,75,77,79,67,65,71,69,98,96,102,100,104,106,108,110,114,112,118,116,120,122,124,126,123,121,127,125,113,115,117,119,107,105,111,109,97,99,101,103,128,130,132,134,138,136,142,140,144,146,148,150,154,152,158,156,153,155,157,159,147,145,151,149,137,139,141,143,131,129,135,133,162,160,166,164,168,170,172,174,178,176,182,180,184,186,188,190,187,185,191,189,177,179,181,183,171,169,175,173,161,163,165,167,192,194,196,198,202,200,206,204,208,210,212,214,218,216,222,220,217,219,221,223,211,209,215,213,201,203,205,207,195,193,199,197,226,224,230,228,232,234,236,238,242,240,246,244,248,250,252,254,251,249,255,253,241,243,245,247,235,233,239,237,225,227,229,231]
def profileRows : Array Nat := #[235,77,177,1,62,2,4,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0082
