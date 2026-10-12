import P_6_2.output_graph_branch_cover_verification.Case0000Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0000

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 94198

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,6,5,6,5,7,4,3,6,4,5,4,5,7,6,4,5,5,4,5,4,8,5,3,6,4,5,4,5,7,6,4,5,5,4,5,4,8,5,4,7,7,8,7,8,8,7,3,4,6,5,6,5,7,4,3,4,6,5,4,7,5,6,4,3,7,4,5,6,6,5,4,5,5,4,3,6,6,7,7,6,8,5,6,7,9,8,6,7,7,6,5,8,8,9,5,4,6,3,4,5,7,6,5,6,8,7,6,9,7,8,6,5,9,6,7,8,8,7,3,6,4,5,6,7,5,4,4,5,5,4,7,6,6,3,4,7,3,4,5,6,6,5,7,8,6,5,8,7,9,6,6,9,5,6,7,8,8,7,5,6,4,3,6,5,7,4,5,8,6,7,8,9,7,6,6,7,7,6,9,8,8,5,4,5,5,4,5,8,4,5,7,6,8,5,8,9,7,6,7,8,6,5,6,9,7,8,8,7,7,4,7,8,8,7,7,8,6,5,6,9,7,8,8,7,7,4,7,8,8,7,8,9,9,8,9,12,8,9,7,6,8,5,8,9,7,6]
def originalPoints : Array Nat := #[0,1,2,3,5,4,7,6,8,9,10,11,13,12,15,14,16,17,18,19,21,20,23,22,24,25,26,27,29,28,31,30,40,41,42,43,45,44,47,46,32,33,34,35,37,36,39,38,56,57,58,59,61,60,63,62,48,49,50,51,53,52,55,54,65,64,67,66,68,69,70,71,73,72,75,74,76,77,78,79,81,80,83,82,84,85,86,87,89,88,91,90,92,93,94,95,105,104,107,106,108,109,110,111,97,96,99,98,100,101,102,103,121,120,123,122,124,125,126,127,113,112,115,114,116,117,118,119,130,131,128,129,135,134,133,132,138,139,136,137,143,142,141,140,146,147,144,145,151,150,149,148,154,155,152,153,159,158,157,156,170,171,168,169,175,174,173,172,162,163,160,161,167,166,165,164,186,187,184,185,191,190,189,188,178,179,176,177,183,182,181,180,195,194,193,192,198,199,196,197,203,202,201,200,206,207,204,205,211,210,209,208,214,215,212,213,219,218,217,216,222,223,220,221,235,234,233,232,238,239,236,237,227,226,225,224,230,231,228,229,251,250,249,248,254,255,252,253,243,242,241,240,246,247,244,245]
def profileRows : Array Nat := #[109,182,199,1,2,4,248,8,16,32,64,128,0]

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

end TanukiP62.OutputGraphBranchCover.Case0000
