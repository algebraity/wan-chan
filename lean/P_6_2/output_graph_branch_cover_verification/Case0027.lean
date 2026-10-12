import P_6_2.output_graph_branch_cover_verification.Case0027Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0027

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 620406

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,6,4,5,4,5,5,4,3,4,4,7,4,3,5,6,4,5,3,6,7,6,6,7,3,4,6,5,4,3,7,4,4,5,5,4,7,6,8,5,4,3,5,6,7,4,8,7,7,6,6,7,8,5,7,6,3,6,4,5,4,5,5,4,4,7,3,4,7,8,6,5,4,5,3,6,7,6,6,7,7,8,4,7,8,7,5,6,4,5,5,4,7,6,8,5,7,8,6,5,8,7,7,4,7,6,6,7,8,5,7,6,8,7,5,6,11,8,8,7,4,5,5,4,5,8,6,7,5,6,8,7,4,7,7,8,7,6,6,7,6,7,5,8,6,5,7,8,7,8,8,11,7,6,8,5,6,7,7,6,6,5,9,6,7,8,10,9,8,5,7,6,9,8,8,9,9,6,10,9,8,7,9,10,7,8,6,5,6,9,5,6,6,7,7,6,7,10,8,9,8,7,5,6,9,10,6,9,9,8,8,9,8,9,7,10,8,7,7,4,9,10,8,7,9,8,10,7,8,9,9,8,11,8,8,7,10,9,7,8,10,7,9,8,11,10,10,11]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,33,32,35,34,37,36,39,38,41,40,43,42,45,44,47,46,49,48,51,50,53,52,55,54,57,56,59,58,61,60,63,62,66,67,64,65,70,71,68,69,74,75,72,73,78,79,76,77,82,83,80,81,86,87,84,85,90,91,88,89,94,95,92,93,99,98,97,96,103,102,101,100,107,106,105,104,111,110,109,108,115,114,113,112,119,118,117,116,123,122,121,120,127,126,125,124,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,161,160,163,162,165,164,167,166,169,168,171,170,173,172,175,174,177,176,179,178,181,180,183,182,185,184,187,186,189,188,191,190,194,195,192,193,198,199,196,197,202,203,200,201,206,207,204,205,210,211,208,209,214,215,212,213,218,219,216,217,222,223,220,221,227,226,225,224,231,230,229,228,235,234,233,232,239,238,237,236,243,242,241,240,247,246,245,244,251,250,249,248,255,254,253,252]
def profileRows : Array Nat := #[165,202,115,1,2,124,4,8,16,32,64,128,128]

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

end TanukiP62.OutputGraphBranchCover.Case0027
