import P_6_2.output_graph_branch_cover_verification.Case1197Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case1197

def nodeCount : Nat := 357
def rootIndex : Nat := 356
def caseKey : Nat := 8894104464

def weights : Array Nat := #[0,2,2,4,3,3,5,5,3,5,5,7,4,4,6,6,3,5,5,7,4,4,6,6,4,6,6,8,7,7,9,9,3,5,5,7,4,4,6,6,4,6,6,8,7,7,9,9,4,6,6,8,7,7,9,9,7,9,9,11,8,8,10,10,4,4,4,4,5,7,5,7,5,5,5,5,4,6,4,6,7,7,7,7,6,8,6,8,6,6,6,6,7,9,7,9,7,7,7,7,6,8,6,8,6,6,6,6,7,9,7,9,8,8,8,8,9,11,9,11,9,9,9,9,8,10,8,10,4,4,6,6,5,7,7,9,7,7,9,9,6,8,8,10,5,5,7,7,4,6,6,8,6,6,8,8,7,9,9,11,5,5,7,7,4,6,6,8,6,6,8,8,7,9,9,11,4,4,6,6,5,7,7,9,7,7,9,9,6,8,8,10,4,6,4,6,7,7,7,7,5,7,5,7,6,6,6,6,5,7,5,7,6,6,6,6,4,6,4,6,7,7,7,7,5,7,5,7,6,6,6,6,4,6,4,6,7,7,7,7,4,6,4,6,7,7,7,7,5,7,5,7,6,6,6,6]
def originalPoints : Array Nat := #[0,1,2,3,8,9,10,11,28,29,30,31,20,21,22,23,72,73,74,75,64,65,66,67,84,85,86,87,92,93,94,95,168,169,170,171,160,161,162,163,180,181,182,183,188,189,190,191,224,225,226,227,232,233,234,235,252,253,254,255,244,245,246,247,4,5,6,7,12,13,14,15,24,25,26,27,16,17,18,19,76,77,78,79,68,69,70,71,80,81,82,83,88,89,90,91,172,173,174,175,164,165,166,167,176,177,178,179,184,185,186,187,228,229,230,231,236,237,238,239,248,249,250,251,240,241,242,243,32,33,34,35,40,41,42,43,60,61,62,63,52,53,54,55,104,105,106,107,96,97,98,99,116,117,118,119,124,125,126,127,136,137,138,139,128,129,130,131,148,149,150,151,156,157,158,159,192,193,194,195,200,201,202,203,220,221,222,223,212,213,214,215,36,37,38,39,44,45,46,47,56,57,58,59,48,49,50,51,108,109,110,111,100,101,102,103,112,113,114,115,120,121,122,123,140,141,142,143,132,133,134,135,144,145,146,147,152,153,154,155,196,197,198,199,204,205,206,207,216,217,218,219,208,209,210,211]
def profileRows : Array Nat := #[109,1,22,2,180,4,216,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case1197
