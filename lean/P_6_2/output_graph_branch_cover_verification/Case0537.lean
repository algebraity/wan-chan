import P_6_2.output_graph_branch_cover_verification.Case0537Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0537

def nodeCount : Nat := 12
def rootIndex : Nat := 11
def caseKey : Nat := 4316570396

def weights : Array Nat := #[0,2,3,3,3,3,4,6,3,5,6,6,4,4,5,7,3,5,4,4,6,6,5,7,4,6,5,5,5,5,4,6,3,5,4,4,6,6,5,7,6,8,7,7,7,7,6,8,6,8,5,5,9,9,6,8,7,9,6,6,8,8,5,7,3,5,6,6,4,4,5,7,6,8,9,9,5,5,6,8,6,8,7,7,7,7,6,8,7,9,8,8,6,6,5,7,4,6,5,5,5,5,4,6,7,9,8,8,6,6,5,7,7,9,6,6,8,8,5,7,8,10,7,7,7,7,4,6,4,6,5,5,7,7,6,8,5,7,6,6,6,6,5,7,5,7,8,8,8,8,9,11,4,6,7,7,5,5,6,8,5,7,4,4,8,8,5,7,6,8,5,5,7,7,4,6,6,8,7,7,9,9,8,10,5,7,6,6,6,6,5,7,5,7,6,6,6,6,5,7,6,8,7,7,5,5,4,6,6,8,9,9,7,7,8,10,5,7,8,8,4,4,5,7,8,10,7,7,9,9,6,8,9,11,8,8,8,8,5,7,9,11,10,10,10,10,9,11,8,10,9,9,7,7,6,8]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,12,13,14,15,8,9,10,11,24,25,26,27,28,29,30,31,20,21,22,23,16,17,18,19,34,35,32,33,38,39,36,37,46,47,44,45,42,43,40,41,58,59,56,57,62,63,60,61,54,55,52,53,50,51,48,49,128,129,130,131,132,133,134,135,140,141,142,143,136,137,138,139,152,153,154,155,156,157,158,159,148,149,150,151,144,145,146,147,162,163,160,161,166,167,164,165,174,175,172,173,170,171,168,169,186,187,184,185,190,191,188,189,182,183,180,181,178,179,176,177,64,65,66,67,68,69,70,71,76,77,78,79,72,73,74,75,88,89,90,91,92,93,94,95,84,85,86,87,80,81,82,83,98,99,96,97,102,103,100,101,110,111,108,109,106,107,104,105,122,123,120,121,126,127,124,125,118,119,116,117,114,115,112,113,192,193,194,195,196,197,198,199,204,205,206,207,200,201,202,203,216,217,218,219,220,221,222,223,212,213,214,215,208,209,210,211,226,227,224,225,230,231,228,229,238,239,236,237,234,235,232,233,250,251,248,249,254,255,252,253,246,247,244,245,242,243,240,241]
def profileRows : Array Nat := #[63,1,114,2,88,156,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 1 then rowBlock00000 else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0537
