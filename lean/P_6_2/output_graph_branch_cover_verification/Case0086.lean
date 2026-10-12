import P_6_2.output_graph_branch_cover_verification.Case0086Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0086

def nodeCount : Nat := 459
def rootIndex : Nat := 458
def caseKey : Nat := 2979606

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,6,5,4,3,5,6,3,6,4,5,4,5,3,6,4,5,5,4,7,6,6,7,3,6,4,5,6,7,5,8,6,7,7,6,7,6,6,7,6,9,5,6,7,8,4,7,7,8,6,5,10,9,7,8,3,4,6,5,6,5,7,8,6,5,9,6,7,4,8,7,6,7,7,6,7,6,6,7,7,6,8,5,10,7,9,8,4,5,5,4,7,6,6,7,7,6,8,5,8,5,7,6,7,8,6,5,8,7,5,6,8,7,7,4,11,8,8,7,4,5,7,6,5,4,6,7,5,4,8,5,8,5,9,8,5,6,6,5,8,7,7,8,8,7,9,6,9,6,8,7,5,6,6,5,6,5,5,6,6,5,7,4,9,6,8,7,6,7,5,4,9,8,6,7,9,8,8,5,10,7,7,6,5,8,8,9,6,7,7,10,6,7,9,8,9,8,10,11,6,9,7,8,9,10,8,11,9,10,10,9,10,9,9,10,4,7,5,6,5,6,4,7,5,6,6,5,8,7,7,8,5,8,4,5,8,9,5,8,8,9,7,6,9,8,6,7]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,9,8,11,10,13,12,15,14,18,19,16,17,22,23,20,21,27,26,25,24,31,30,29,28,32,33,34,35,36,37,38,39,41,40,43,42,45,44,47,46,50,51,48,49,54,55,52,53,59,58,57,56,63,62,61,60,96,97,98,99,100,101,102,103,105,104,107,106,109,108,111,110,114,115,112,113,118,119,116,117,123,122,121,120,127,126,125,124,64,65,66,67,68,69,70,71,73,72,75,74,77,76,79,78,82,83,80,81,86,87,84,85,91,90,89,88,95,94,93,92,128,129,130,131,132,133,134,135,137,136,139,138,141,140,143,142,146,147,144,145,150,151,148,149,155,154,153,152,159,158,157,156,160,161,162,163,164,165,166,167,169,168,171,170,173,172,175,174,178,179,176,177,182,183,180,181,187,186,185,184,191,190,189,188,224,225,226,227,228,229,230,231,233,232,235,234,237,236,239,238,242,243,240,241,246,247,244,245,251,250,249,248,255,254,253,252,192,193,194,195,196,197,198,199,201,200,203,202,205,204,207,206,210,211,208,209,214,215,212,213,219,218,217,216,223,222,221,220]
def profileRows : Array Nat := #[201,114,156,31,1,2,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else rowBlock00007))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0086
