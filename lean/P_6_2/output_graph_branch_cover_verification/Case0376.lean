import P_6_2.output_graph_branch_cover_verification.Case0376Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0376

def nodeCount : Nat := 207
def rootIndex : Nat := 206
def caseKey : Nat := 4297686292

def weights : Array Nat := #[0,2,3,5,3,3,4,4,3,5,4,6,6,6,5,5,3,3,6,6,4,6,5,7,4,4,5,5,5,7,4,6,3,5,4,6,4,4,7,7,4,6,3,5,5,5,6,6,6,6,7,7,5,7,8,10,5,5,4,4,4,6,5,7,4,4,5,5,5,7,4,6,7,7,6,6,8,10,5,7,5,7,6,8,8,8,7,7,6,8,5,7,9,9,6,6,7,7,6,6,6,8,7,9,8,8,5,5,7,9,6,8,8,10,7,9,9,9,10,10,7,9,4,6,8,8,7,7,4,4,7,7,5,7,6,8,5,5,6,6,6,8,5,7,5,7,8,10,8,8,9,9,4,6,5,7,7,7,6,6,5,5,6,6,4,6,7,9,8,8,7,7,7,9,8,10,6,8,7,9,7,7,10,10,7,9,6,8,8,8,9,9,4,6,5,7,7,7,6,6,5,7,4,6,8,8,5,5,7,7,8,8,8,10,7,9,6,6,5,5,7,9,4,6,5,7,4,6,6,6,7,7,8,10,5,7,9,9,8,8,8,8,7,7,7,9,8,10,9,9,6,6,8,10,7,9]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,8,9,10,11,14,15,12,13,24,25,26,27,30,31,28,29,16,17,18,19,22,23,20,21,34,35,32,33,36,37,38,39,42,43,40,41,44,45,46,47,58,59,56,57,60,61,62,63,50,51,48,49,52,53,54,55,64,65,66,67,70,71,68,69,72,73,74,75,78,79,76,77,88,89,90,91,94,95,92,93,80,81,82,83,86,87,84,85,98,99,96,97,100,101,102,103,106,107,104,105,108,109,110,111,122,123,120,121,124,125,126,127,114,115,112,113,116,117,118,119,128,129,130,131,134,135,132,133,136,137,138,139,142,143,140,141,152,153,154,155,158,159,156,157,144,145,146,147,150,151,148,149,162,163,160,161,164,165,166,167,170,171,168,169,172,173,174,175,186,187,184,185,188,189,190,191,178,179,176,177,180,181,182,183,192,193,194,195,198,199,196,197,200,201,202,203,206,207,204,205,216,217,218,219,222,223,220,221,208,209,210,211,214,215,212,213,226,227,224,225,228,229,230,231,234,235,232,233,236,237,238,239,250,251,248,249,252,253,254,255,242,243,240,241,244,245,246,247]
def profileRows : Array Nat := #[213,1,102,184,62,2,4,8,16,32,192,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0376
