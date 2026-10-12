import P_6_2.output_graph_branch_cover_verification.Case0028Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0028

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 621526

def weights : Array Nat := #[0,3,3,4,3,6,4,5,3,4,6,5,4,5,5,4,3,4,6,5,4,5,5,4,6,5,9,6,5,4,6,3,3,4,6,5,4,5,5,4,4,3,7,4,7,6,8,5,4,7,7,8,3,6,4,5,5,6,8,7,6,7,7,6,3,4,4,7,4,5,3,6,6,5,7,8,5,4,4,5,4,3,5,6,7,6,6,7,7,4,8,7,8,5,7,6,6,5,7,8,5,4,4,5,7,4,8,7,8,5,7,6,5,6,6,9,6,7,5,8,6,5,7,8,9,8,8,9,4,5,5,4,5,6,8,7,5,8,6,7,4,7,7,8,7,6,8,5,6,5,9,6,8,9,9,8,5,6,8,7,7,6,8,5,6,5,9,6,6,7,7,6,7,8,10,9,8,9,9,8,5,6,8,7,7,10,8,9,6,9,9,10,7,6,6,7,6,5,7,8,8,9,7,10,5,6,6,9,8,5,7,6,9,6,10,9,9,8,8,9,8,7,9,10,10,7,9,8,7,4,8,7,9,8,8,9,8,7,9,10,9,8,8,9,8,7,9,10,8,9,7,10,9,10,10,13]
def originalPoints : Array Nat := #[0,1,3,2,4,5,7,6,12,13,15,14,8,9,11,10,16,17,19,18,20,21,23,22,28,29,31,30,24,25,27,26,36,37,39,38,32,33,35,34,40,41,43,42,44,45,47,46,52,53,55,54,48,49,51,50,56,57,59,58,60,61,63,62,65,64,66,67,69,68,70,71,77,76,78,79,73,72,74,75,81,80,82,83,85,84,86,87,93,92,94,95,89,88,90,91,101,100,102,103,97,96,98,99,105,104,106,107,109,108,110,111,117,116,118,119,113,112,114,115,121,120,122,123,125,124,126,127,128,129,131,130,132,133,135,134,140,141,143,142,136,137,139,138,144,145,147,146,148,149,151,150,156,157,159,158,152,153,155,154,164,165,167,166,160,161,163,162,168,169,171,170,172,173,175,174,180,181,183,182,176,177,179,178,184,185,187,186,188,189,191,190,193,192,194,195,197,196,198,199,205,204,206,207,201,200,202,203,209,208,210,211,213,212,214,215,221,220,222,223,217,216,218,219,229,228,230,231,225,224,226,227,233,232,234,235,237,236,238,239,245,244,246,247,241,240,242,243,249,248,250,251,253,252,254,255]
def profileRows : Array Nat := #[174,203,115,1,2,124,4,8,16,32,64,128,128]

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

end TanukiP62.OutputGraphBranchCover.Case0028
