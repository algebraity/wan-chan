import P_6_2.output_graph_branch_cover_verification.Case0279Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0279

def nodeCount : Nat := 207
def rootIndex : Nat := 206
def caseKey : Nat := 4296482196

def weights : Array Nat := #[0,2,3,5,3,3,4,4,3,5,4,6,6,6,5,5,3,5,6,8,4,4,5,5,4,6,5,7,5,5,4,4,3,3,6,6,4,6,5,7,6,6,7,7,7,9,6,8,6,6,9,9,5,7,6,8,7,7,8,8,6,8,5,7,3,5,4,6,6,6,5,5,6,8,5,7,9,9,6,6,6,8,7,9,7,7,6,6,7,9,6,8,8,8,5,5,4,4,5,5,5,7,4,6,7,7,6,6,8,10,5,7,7,7,8,8,6,8,5,7,8,8,7,7,7,9,4,6,3,5,6,8,6,6,7,7,4,6,5,7,7,7,6,6,6,8,9,11,7,7,8,8,5,7,6,8,6,6,5,5,4,4,7,7,5,7,6,8,5,5,6,6,6,8,5,7,7,7,10,10,6,8,7,9,6,6,7,7,5,7,4,6,4,6,5,7,7,7,6,6,5,7,4,6,8,8,5,5,7,9,8,10,8,8,7,7,6,8,5,7,7,7,4,4,7,7,8,8,8,10,7,9,8,8,7,7,9,11,6,8,10,10,11,11,9,11,8,10,9,9,8,8,8,10,5,7]
def originalPoints : Array Nat := #[0,1,4,5,12,13,8,9,16,17,20,21,28,29,24,25,26,27,30,31,22,23,18,19,10,11,14,15,6,7,2,3,32,33,36,37,44,45,40,41,48,49,52,53,60,61,56,57,58,59,62,63,54,55,50,51,42,43,46,47,38,39,34,35,64,65,68,69,76,77,72,73,80,81,84,85,92,93,88,89,90,91,94,95,86,87,82,83,74,75,78,79,70,71,66,67,96,97,100,101,108,109,104,105,112,113,116,117,124,125,120,121,122,123,126,127,118,119,114,115,106,107,110,111,102,103,98,99,128,129,132,133,140,141,136,137,144,145,148,149,156,157,152,153,154,155,158,159,150,151,146,147,138,139,142,143,134,135,130,131,160,161,164,165,172,173,168,169,176,177,180,181,188,189,184,185,186,187,190,191,182,183,178,179,170,171,174,175,166,167,162,163,192,193,196,197,204,205,200,201,208,209,212,213,220,221,216,217,218,219,222,223,214,215,210,211,202,203,206,207,198,199,194,195,224,225,228,229,236,237,232,233,240,241,244,245,252,253,248,249,250,251,254,255,246,247,242,243,234,235,238,239,230,231,226,227]
def profileRows : Array Nat := #[43,1,78,146,2,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0279
