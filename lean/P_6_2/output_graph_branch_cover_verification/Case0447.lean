import P_6_2.output_graph_branch_cover_verification.Case0447Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0447

def nodeCount : Nat := 587
def rootIndex : Nat := 586
def caseKey : Nat := 4313131476

def weights : Array Nat := #[0,2,3,5,3,3,4,4,3,5,4,6,4,4,7,7,3,5,4,6,6,6,5,5,6,8,5,7,7,7,8,8,3,5,4,6,6,6,5,5,6,8,5,7,7,7,8,8,4,6,3,5,7,7,4,4,7,9,4,6,8,8,7,7,3,5,6,8,6,6,7,7,6,8,7,9,7,7,10,10,4,6,5,7,7,7,6,6,7,9,6,8,8,8,9,9,4,6,5,7,7,7,6,6,7,9,6,8,8,8,9,9,7,9,6,8,10,10,7,7,10,12,7,9,11,11,10,10,4,4,5,5,5,7,4,6,5,5,4,4,4,6,5,7,5,5,8,8,6,8,7,9,6,6,7,7,5,7,8,10,7,7,6,6,8,10,5,7,8,8,5,5,7,9,6,8,6,6,7,7,7,9,6,8,7,7,6,6,6,8,7,9,5,5,6,6,6,8,5,7,6,6,5,5,5,7,6,8,4,4,7,7,5,7,6,8,5,5,6,6,4,6,7,9,6,6,5,5,7,9,4,6,7,7,4,4,6,8,5,7,7,7,8,8,8,10,7,9,8,8,7,7,7,9,8,10]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,26,27,24,25,28,29,30,31,32,33,34,35,38,39,36,37,58,59,56,57,60,61,62,63,64,65,66,67,70,71,68,69,90,91,88,89,92,93,94,95,96,97,98,99,102,103,100,101,122,123,120,121,124,125,126,127,128,129,130,131,134,135,132,133,154,155,152,153,156,157,158,159,160,161,162,163,166,167,164,165,186,187,184,185,188,189,190,191,192,193,194,195,198,199,196,197,218,219,216,217,220,221,222,223,224,225,226,227,230,231,228,229,250,251,248,249,252,253,254,255,8,9,10,11,14,15,12,13,18,19,16,17,20,21,22,23,40,41,42,43,46,47,44,45,50,51,48,49,52,53,54,55,72,73,74,75,78,79,76,77,82,83,80,81,84,85,86,87,104,105,106,107,110,111,108,109,114,115,112,113,116,117,118,119,136,137,138,139,142,143,140,141,146,147,144,145,148,149,150,151,168,169,170,171,174,175,172,173,178,179,176,177,180,181,182,183,200,201,202,203,206,207,204,205,210,211,208,209,212,213,214,215,232,233,234,235,238,239,236,237,242,243,240,241,244,245,246,247]
def profileRows : Array Nat := #[29,1,46,86,2,4,152,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 10 then (if b < 5 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else (if b < 4 then rowBlock00003 else rowBlock00004))) else (if b < 7 then (if b < 6 then rowBlock00005 else rowBlock00006) else (if b < 8 then rowBlock00007 else (if b < 9 then rowBlock00008 else rowBlock00009)))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0447
