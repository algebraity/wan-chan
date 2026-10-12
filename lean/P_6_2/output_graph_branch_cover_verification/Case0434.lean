import P_6_2.output_graph_branch_cover_verification.Case0434Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0434

def nodeCount : Nat := 324
def rootIndex : Nat := 323
def caseKey : Nat := 4301875484

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,7,7,3,5,4,4,4,6,7,7,4,6,7,7,7,9,8,8,3,5,4,4,4,6,7,7,4,6,7,7,7,9,8,8,4,6,7,7,7,9,8,8,7,9,8,8,8,10,11,11,4,4,5,7,5,5,4,6,5,5,4,6,4,4,5,7,7,7,6,8,6,6,7,9,6,6,7,9,7,7,6,8,7,7,6,8,6,6,7,9,6,6,7,9,7,7,6,8,8,8,9,11,9,9,8,10,9,9,8,10,8,8,9,11,4,4,5,7,7,7,6,8,7,7,6,8,8,8,9,11,5,5,4,6,6,6,7,9,6,6,7,9,9,9,8,10,5,5,4,6,6,6,7,9,6,6,7,9,9,9,8,10,4,4,5,7,7,7,6,8,7,7,6,8,8,8,9,11,4,6,7,7,5,7,6,6,5,7,6,6,4,6,7,7,5,7,6,6,4,6,7,7,4,6,7,7,5,7,6,6,5,7,6,6,4,6,7,7,4,6,7,7,5,7,6,6,4,6,7,7,5,7,6,6,5,7,6,6,4,6,7,7]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,26,27,24,25,28,29,30,31,34,35,32,33,36,37,38,39,56,57,58,59,62,63,60,61,194,195,192,193,196,197,198,199,216,217,218,219,222,223,220,221,224,225,226,227,230,231,228,229,250,251,248,249,252,253,254,255,8,9,10,11,14,15,12,13,18,19,16,17,20,21,22,23,42,43,40,41,44,45,46,47,48,49,50,51,54,55,52,53,202,203,200,201,204,205,206,207,208,209,210,211,214,215,212,213,232,233,234,235,238,239,236,237,242,243,240,241,244,245,246,247,64,65,66,67,70,71,68,69,90,91,88,89,92,93,94,95,98,99,96,97,100,101,102,103,120,121,122,123,126,127,124,125,130,131,128,129,132,133,134,135,152,153,154,155,158,159,156,157,160,161,162,163,166,167,164,165,186,187,184,185,188,189,190,191,72,73,74,75,78,79,76,77,82,83,80,81,84,85,86,87,106,107,104,105,108,109,110,111,112,113,114,115,118,119,116,117,138,139,136,137,140,141,142,143,144,145,146,147,150,151,148,149,168,169,170,171,174,175,172,173,178,179,176,177,180,181,182,183]
def profileRows : Array Nat := #[111,1,182,2,216,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 6 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 4 then rowBlock00003 else (if b < 5 then rowBlock00004 else rowBlock00005))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0434
