import P_6_2.output_graph_branch_cover_verification.Case0372Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0372

def nodeCount : Nat := 132
def rootIndex : Nat := 131
def caseKey : Nat := 4297676692

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,7,7,3,5,4,4,6,8,5,5,6,8,5,5,7,9,8,8,3,5,6,6,4,6,5,5,4,6,5,5,3,5,6,6,4,6,5,5,5,7,4,4,5,7,4,4,4,6,5,5,4,4,5,7,5,5,4,6,7,7,6,8,6,6,7,9,7,7,6,8,8,8,5,7,10,10,7,9,9,9,8,10,7,7,8,10,6,6,5,7,8,8,7,9,5,5,6,8,8,8,7,9,7,7,4,6,9,9,6,8,6,6,5,7,4,4,5,7,7,7,6,8,5,5,4,6,6,6,7,9,7,7,6,8,10,10,7,9,8,8,5,7,9,9,8,10,5,5,6,8,6,6,5,7,8,8,7,9,7,7,8,10,6,6,5,7,7,7,4,6,9,9,6,8,8,8,7,9,4,6,7,7,5,7,6,6,5,7,6,6,4,6,7,7,7,9,8,8,8,10,7,7,8,10,7,7,7,9,8,8,5,7,8,8,4,6,5,5,8,10,9,9,5,7,8,8,6,8,7,7,5,7,4,4,9,11,8,8,6,8,7,7]
def originalPoints : Array Nat := #[0,1,4,5,8,9,12,13,16,17,20,21,24,25,28,29,38,39,34,35,46,47,42,43,54,55,50,51,62,63,58,59,40,41,44,45,32,33,36,37,56,57,60,61,48,49,52,53,14,15,10,11,6,7,2,3,30,31,26,27,22,23,18,19,64,65,68,69,72,73,76,77,80,81,84,85,88,89,92,93,102,103,98,99,110,111,106,107,118,119,114,115,126,127,122,123,104,105,108,109,96,97,100,101,120,121,124,125,112,113,116,117,78,79,74,75,70,71,66,67,94,95,90,91,86,87,82,83,128,129,132,133,136,137,140,141,144,145,148,149,152,153,156,157,166,167,162,163,174,175,170,171,182,183,178,179,190,191,186,187,168,169,172,173,160,161,164,165,184,185,188,189,176,177,180,181,142,143,138,139,134,135,130,131,158,159,154,155,150,151,146,147,192,193,196,197,200,201,204,205,208,209,212,213,216,217,220,221,230,231,226,227,238,239,234,235,246,247,242,243,254,255,250,251,232,233,236,237,224,225,228,229,248,249,252,253,240,241,244,245,206,207,202,203,198,199,194,195,222,223,218,219,214,215,210,211]
def profileRows : Array Nat := #[199,1,106,178,2,60,4,8,16,32,192,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0372
