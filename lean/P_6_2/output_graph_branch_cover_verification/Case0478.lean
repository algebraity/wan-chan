import P_6_2.output_graph_branch_cover_verification.Case0478Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0478

def nodeCount : Nat := 324
def rootIndex : Nat := 323
def caseKey : Nat := 4313270676

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,7,7,3,5,4,4,4,6,7,7,4,6,7,7,7,9,8,8,4,4,5,7,5,5,4,6,5,5,4,6,4,4,5,7,7,7,6,8,6,6,7,9,6,6,7,9,7,7,6,8,4,4,5,7,5,5,4,6,7,7,6,8,6,6,7,9,5,5,4,6,4,4,5,7,6,6,7,9,7,7,6,8,4,6,7,7,7,9,8,8,5,7,6,6,6,8,9,9,5,7,6,6,6,8,9,9,4,6,7,7,7,9,8,8,4,6,7,7,5,7,6,6,5,7,6,6,4,6,7,7,5,7,6,6,4,6,7,7,4,6,7,7,5,7,6,6,4,4,5,7,7,7,6,8,7,7,6,8,8,8,9,11,5,5,4,6,6,6,7,9,6,6,7,9,9,9,8,10,4,4,5,7,7,7,6,8,5,5,4,6,6,6,7,9,7,7,6,8,8,8,9,11,6,6,7,9,9,9,8,10,4,6,7,7,5,7,6,6,7,9,8,8,6,8,9,9,7,9,8,8,6,8,9,9,8,10,11,11,9,11,10,10]
def originalPoints : Array Nat := #[0,1,16,17,32,33,48,49,64,65,80,81,96,97,112,113,128,129,144,145,160,161,176,177,192,193,208,209,224,225,240,241,2,3,18,19,34,35,50,51,66,67,82,83,98,99,114,115,130,131,146,147,162,163,178,179,194,195,210,211,226,227,242,243,4,5,20,21,36,37,52,53,68,69,84,85,100,101,116,117,132,133,148,149,164,165,180,181,196,197,212,213,228,229,244,245,6,7,22,23,38,39,54,55,70,71,86,87,102,103,118,119,134,135,150,151,166,167,182,183,198,199,214,215,230,231,246,247,8,9,24,25,40,41,56,57,72,73,88,89,104,105,120,121,136,137,152,153,168,169,184,185,200,201,216,217,232,233,248,249,10,11,26,27,42,43,58,59,74,75,90,91,106,107,122,123,138,139,154,155,170,171,186,187,202,203,218,219,234,235,250,251,12,13,28,29,44,45,60,61,76,77,92,93,108,109,124,125,140,141,156,157,172,173,188,189,204,205,220,221,236,237,252,253,14,15,30,31,46,47,62,63,78,79,94,95,110,111,126,127,142,143,158,159,174,175,190,191,206,207,222,223,238,239,254,255]
def profileRows : Array Nat := #[23,1,46,74,2,140,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0478
