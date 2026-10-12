import P_6_2.output_graph_branch_cover_verification.Case0182Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0182

def nodeCount : Nat := 324
def rootIndex : Nat := 323
def caseKey : Nat := 4295453084

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,7,7,3,5,4,4,4,6,7,7,4,6,7,7,7,9,8,8,3,3,4,6,6,6,5,7,6,6,5,7,7,7,8,10,6,6,5,7,7,7,8,10,7,7,8,10,10,10,9,11,3,5,4,4,6,8,5,5,6,8,5,5,7,9,8,8,6,8,5,5,7,9,8,8,7,9,8,8,10,12,9,9,4,4,3,5,7,7,4,6,7,7,4,6,8,8,7,9,7,7,4,6,8,8,7,9,8,8,7,9,11,11,8,10,4,4,5,7,5,5,4,6,5,5,4,6,4,4,5,7,5,5,4,6,4,4,5,7,4,4,5,7,5,5,4,6,5,7,8,8,6,8,7,7,6,8,7,7,5,7,8,8,6,8,7,7,5,7,8,8,5,7,8,8,6,8,7,7,7,7,6,8,8,8,5,7,8,8,5,7,7,7,6,8,8,8,5,7,7,7,6,8,7,7,6,8,8,8,5,7,6,8,7,7,7,9,6,6,7,9,6,6,6,8,7,7,7,9,6,6,6,8,7,7,6,8,7,7,7,9,6,6]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,10,11,8,9,12,13,14,15,50,51,48,49,52,53,54,55,56,57,58,59,62,63,60,61,64,65,66,67,70,71,68,69,74,75,72,73,76,77,78,79,114,115,112,113,116,117,118,119,120,121,122,123,126,127,124,125,128,129,130,131,134,135,132,133,138,139,136,137,140,141,142,143,178,179,176,177,180,181,182,183,184,185,186,187,190,191,188,189,192,193,194,195,198,199,196,197,202,203,200,201,204,205,206,207,242,243,240,241,244,245,246,247,248,249,250,251,254,255,252,253,16,17,18,19,22,23,20,21,26,27,24,25,28,29,30,31,34,35,32,33,36,37,38,39,40,41,42,43,46,47,44,45,80,81,82,83,86,87,84,85,90,91,88,89,92,93,94,95,98,99,96,97,100,101,102,103,104,105,106,107,110,111,108,109,144,145,146,147,150,151,148,149,154,155,152,153,156,157,158,159,162,163,160,161,164,165,166,167,168,169,170,171,174,175,172,173,208,209,210,211,214,215,212,213,218,219,216,217,220,221,222,223,226,227,224,225,228,229,230,231,232,233,234,235,238,239,236,237]
def profileRows : Array Nat := #[95,1,174,2,52,4,56,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0182
