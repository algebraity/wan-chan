import P_6_2.output_graph_branch_cover_verification.Case0465Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0465

def nodeCount : Nat := 516
def rootIndex : Nat := 515
def caseKey : Nat := 4313155476

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,7,7,3,5,6,6,4,6,5,5,6,8,7,7,5,7,8,8,3,5,6,6,6,8,7,7,6,8,7,7,7,9,10,10,4,6,7,7,5,7,6,6,7,9,8,8,6,8,9,9,3,5,4,4,4,6,7,7,4,6,7,7,7,9,8,8,4,6,5,5,3,5,6,6,5,7,8,8,6,8,7,7,4,6,5,5,5,7,8,8,5,7,8,8,8,10,9,9,7,9,8,8,6,8,9,9,8,10,11,11,9,11,10,10,4,4,5,7,5,5,4,6,5,5,4,6,4,4,5,7,5,5,6,8,8,8,7,9,6,6,5,7,7,7,8,10,5,5,6,8,6,6,5,7,6,6,5,7,5,5,6,8,4,4,5,7,7,7,6,8,5,5,4,6,6,6,7,9,7,7,6,8,6,6,7,9,6,6,7,9,7,7,6,8,6,6,5,7,7,7,8,10,5,5,6,8,8,8,7,9,6,6,5,7,5,5,6,8,5,5,6,8,6,6,5,7,7,7,6,8,8,8,9,11,6,6,7,9,9,9,8,10]
def originalPoints : Array Nat := #[0,1,4,5,8,9,12,13,18,19,22,23,26,27,30,31,32,33,36,37,40,41,44,45,50,51,54,55,58,59,62,63,64,65,68,69,72,73,76,77,82,83,86,87,90,91,94,95,96,97,100,101,104,105,108,109,114,115,118,119,122,123,126,127,128,129,132,133,136,137,140,141,146,147,150,151,154,155,158,159,160,161,164,165,168,169,172,173,178,179,182,183,186,187,190,191,192,193,196,197,200,201,204,205,210,211,214,215,218,219,222,223,224,225,228,229,232,233,236,237,242,243,246,247,250,251,254,255,2,3,6,7,10,11,14,15,16,17,20,21,24,25,28,29,34,35,38,39,42,43,46,47,48,49,52,53,56,57,60,61,66,67,70,71,74,75,78,79,80,81,84,85,88,89,92,93,98,99,102,103,106,107,110,111,112,113,116,117,120,121,124,125,130,131,134,135,138,139,142,143,144,145,148,149,152,153,156,157,162,163,166,167,170,171,174,175,176,177,180,181,184,185,188,189,194,195,198,199,202,203,206,207,208,209,212,213,216,217,220,221,226,227,230,231,234,235,238,239,240,241,244,245,248,249,252,253]
def profileRows : Array Nat := #[23,1,58,82,2,156,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0465
