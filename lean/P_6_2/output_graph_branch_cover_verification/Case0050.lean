import P_6_2.output_graph_branch_cover_verification.Case0050Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0050

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 1522974

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,6,4,5,4,5,7,6,3,4,6,5,6,5,7,4,4,5,5,4,5,4,8,5,3,4,6,5,6,5,7,4,6,7,7,6,7,6,10,7,4,7,7,8,7,8,8,7,5,8,6,7,6,7,9,8,3,4,4,7,6,5,5,6,6,7,5,8,7,6,8,9,6,5,7,8,9,6,8,7,7,6,6,7,8,5,9,8,4,3,5,6,7,4,6,5,7,6,6,7,8,5,9,8,5,6,6,9,8,7,7,8,6,7,5,8,7,6,8,9,3,6,6,7,6,7,7,6,4,7,5,6,5,6,8,7,6,7,9,8,9,8,10,7,5,6,6,5,6,5,9,6,4,5,7,6,7,6,8,5,5,6,6,5,6,5,9,6,5,8,8,9,8,9,9,8,4,7,5,6,5,6,8,7,4,5,5,8,7,6,6,7,5,6,4,7,6,5,7,8,7,6,8,9,10,7,9,8,6,5,5,6,7,4,8,7,7,6,8,9,10,7,9,8,8,7,7,8,9,6,10,9,8,9,9,12,11,10,10,11,7,8,6,9,8,7,9,10]
def originalPoints : Array Nat := #[0,1,2,3,5,4,7,6,8,9,10,11,13,12,15,14,24,25,26,27,29,28,31,30,16,17,18,19,21,20,23,22,32,33,34,35,37,36,39,38,40,41,42,43,45,44,47,46,56,57,58,59,61,60,63,62,48,49,50,51,53,52,55,54,64,65,66,67,69,68,71,70,72,73,74,75,77,76,79,78,88,89,90,91,93,92,95,94,80,81,82,83,85,84,87,86,96,97,98,99,101,100,103,102,104,105,106,107,109,108,111,110,120,121,122,123,125,124,127,126,112,113,114,115,117,116,119,118,128,129,130,131,133,132,135,134,136,137,138,139,141,140,143,142,152,153,154,155,157,156,159,158,144,145,146,147,149,148,151,150,160,161,162,163,165,164,167,166,168,169,170,171,173,172,175,174,184,185,186,187,189,188,191,190,176,177,178,179,181,180,183,182,192,193,194,195,197,196,199,198,200,201,202,203,205,204,207,206,216,217,218,219,221,220,223,222,208,209,210,211,213,212,215,214,224,225,226,227,229,228,231,230,232,233,234,235,237,236,239,238,248,249,250,251,253,252,255,254,240,241,242,243,245,244,247,246]
def profileRows : Array Nat := #[53,71,1,152,30,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0050
