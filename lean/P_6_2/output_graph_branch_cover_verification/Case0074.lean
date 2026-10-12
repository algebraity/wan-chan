import P_6_2.output_graph_branch_cover_verification.Case0074Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0074

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 1801494

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,6,4,5,4,5,5,4,3,4,4,7,4,3,5,6,6,7,5,8,5,4,4,5,3,6,4,5,6,7,7,6,4,7,7,8,5,6,8,7,6,7,5,8,7,6,6,7,7,8,8,11,6,5,7,8,3,4,6,5,6,5,9,6,6,7,7,6,7,6,8,5,6,5,7,8,7,4,8,7,9,8,8,9,8,5,7,6,4,5,5,4,7,6,8,5,5,6,8,7,6,5,9,6,7,6,6,7,8,5,7,6,8,7,9,10,7,4,8,7,3,6,6,7,4,5,7,6,6,9,7,8,5,6,6,5,4,5,5,8,7,6,8,9,7,8,6,9,8,7,7,8,4,7,5,6,5,6,6,5,5,8,8,9,4,5,7,6,5,6,4,7,8,7,7,8,6,7,7,10,7,6,8,9,6,7,9,8,7,6,10,7,9,10,10,9,8,7,9,6,7,6,8,9,10,7,11,10,10,9,9,10,11,8,10,9,5,6,6,5,6,5,7,4,6,7,9,8,5,4,8,5,6,5,5,6,9,6,8,7,7,6,8,9,8,5,9,8]
def originalPoints : Array Nat := #[0,1,3,2,4,5,7,6,12,13,15,14,8,9,11,10,17,16,18,19,21,20,22,23,29,28,30,31,25,24,26,27,32,33,35,34,36,37,39,38,44,45,47,46,40,41,43,42,49,48,50,51,53,52,54,55,61,60,62,63,57,56,58,59,96,97,99,98,100,101,103,102,108,109,111,110,104,105,107,106,113,112,114,115,117,116,118,119,125,124,126,127,121,120,122,123,64,65,67,66,68,69,71,70,76,77,79,78,72,73,75,74,81,80,82,83,85,84,86,87,93,92,94,95,89,88,90,91,128,129,131,130,132,133,135,134,140,141,143,142,136,137,139,138,145,144,146,147,149,148,150,151,157,156,158,159,153,152,154,155,160,161,163,162,164,165,167,166,172,173,175,174,168,169,171,170,177,176,178,179,181,180,182,183,189,188,190,191,185,184,186,187,224,225,227,226,228,229,231,230,236,237,239,238,232,233,235,234,241,240,242,243,245,244,246,247,253,252,254,255,249,248,250,251,192,193,195,194,196,197,199,198,204,205,207,206,200,201,203,202,209,208,210,211,213,212,214,215,221,220,222,223,217,216,218,219]
def profileRows : Array Nat := #[106,83,156,31,1,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0074
