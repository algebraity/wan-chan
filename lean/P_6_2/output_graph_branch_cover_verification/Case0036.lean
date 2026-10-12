import P_6_2.output_graph_branch_cover_verification.Case0036Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0036

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 996766

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,6,4,5,4,5,5,4,3,6,4,5,4,5,5,4,6,9,5,6,5,6,4,3,3,4,6,5,6,5,9,6,6,7,7,6,7,6,8,5,6,7,7,6,7,6,8,5,9,10,8,7,8,7,7,4,3,4,6,5,4,7,7,8,6,7,7,6,5,8,6,7,6,7,7,6,5,8,6,7,9,10,8,7,6,9,5,6,4,3,7,4,5,6,8,7,7,6,8,5,6,7,7,6,7,6,8,5,6,7,7,6,10,9,9,6,7,8,6,5,3,4,4,7,6,5,7,8,6,7,5,8,7,6,6,7,6,7,5,8,7,6,6,7,9,10,6,9,8,7,5,6,4,3,5,6,7,4,8,7,7,6,6,7,8,5,7,6,7,6,6,7,8,5,7,6,10,9,7,8,9,6,6,5,4,3,5,6,5,6,6,9,7,6,6,7,6,7,5,8,7,6,6,7,6,7,5,8,10,9,7,8,7,8,4,7,7,4,8,7,8,7,9,10,10,7,9,8,9,8,8,9,10,7,9,8,9,8,8,9,13,10,10,9,10,9,7,8]
def originalPoints : Array Nat := #[0,1,3,2,4,5,7,6,8,9,11,10,12,13,15,14,22,23,21,20,18,19,17,16,30,31,29,28,26,27,25,24,32,33,35,34,36,37,39,38,40,41,43,42,44,45,47,46,54,55,53,52,50,51,49,48,62,63,61,60,58,59,57,56,64,65,67,66,68,69,71,70,72,73,75,74,76,77,79,78,86,87,85,84,82,83,81,80,94,95,93,92,90,91,89,88,96,97,99,98,100,101,103,102,104,105,107,106,108,109,111,110,118,119,117,116,114,115,113,112,126,127,125,124,122,123,121,120,129,128,130,131,133,132,134,135,137,136,138,139,141,140,142,143,151,150,148,149,147,146,144,145,159,158,156,157,155,154,152,153,161,160,162,163,165,164,166,167,169,168,170,171,173,172,174,175,183,182,180,181,179,178,176,177,191,190,188,189,187,186,184,185,193,192,194,195,197,196,198,199,201,200,202,203,205,204,206,207,215,214,212,213,211,210,208,209,223,222,220,221,219,218,216,217,225,224,226,227,229,228,230,231,233,232,234,235,237,236,238,239,247,246,244,245,243,242,240,241,255,254,252,253,251,250,248,249]
def profileRows : Array Nat := #[179,199,1,26,2,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 11 then (if b < 5 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else (if b < 4 then rowBlock00003 else rowBlock00004))) else (if b < 8 then (if b < 6 then rowBlock00005 else (if b < 7 then rowBlock00006 else rowBlock00007)) else (if b < 9 then rowBlock00008 else (if b < 10 then rowBlock00009 else rowBlock00010)))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0036
