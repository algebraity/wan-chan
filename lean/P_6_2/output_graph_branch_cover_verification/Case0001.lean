import P_6_2.output_graph_branch_cover_verification.Case0001Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0001

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 200702

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,4,3,4,3,7,4,3,4,4,7,6,5,5,6,6,5,5,6,7,4,8,7,3,4,6,5,4,7,5,6,6,5,7,4,5,6,8,7,4,3,5,6,5,6,4,7,7,4,6,5,6,5,7,8,3,4,6,5,6,5,7,4,4,7,5,6,5,6,8,7,4,3,5,6,7,4,6,5,5,6,4,7,6,5,7,8,4,3,7,4,5,6,6,5,5,6,6,5,4,7,7,8,7,4,8,7,8,7,7,8,8,7,7,8,7,8,8,11,3,4,4,7,6,5,5,6,6,5,5,6,7,4,8,7,4,7,7,8,7,8,8,7,7,8,8,7,8,7,11,8,6,5,7,8,7,8,6,9,9,6,8,7,8,7,9,10,5,6,8,7,6,9,7,8,8,7,9,6,7,8,10,9,6,5,7,8,9,6,8,7,7,8,6,9,8,7,9,10,5,6,8,7,8,7,9,6,6,9,7,8,7,8,10,9,7,4,8,7,8,7,7,8,8,7,7,8,7,8,8,11,8,7,11,8,9,10,10,9,9,10,10,9,8,11,11,12]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,9,8,11,10,13,12,15,14,16,17,18,19,20,21,22,23,25,24,27,26,29,28,31,30,32,33,34,35,36,37,38,39,41,40,43,42,45,44,47,46,48,49,50,51,52,53,54,55,57,56,59,58,61,60,63,62,65,64,67,66,69,68,71,70,72,73,74,75,76,77,78,79,81,80,83,82,85,84,87,86,88,89,90,91,92,93,94,95,97,96,99,98,101,100,103,102,104,105,106,107,108,109,110,111,113,112,115,114,117,116,119,118,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,137,136,139,138,141,140,143,142,144,145,146,147,148,149,150,151,153,152,155,154,157,156,159,158,160,161,162,163,164,165,166,167,169,168,171,170,173,172,175,174,176,177,178,179,180,181,182,183,185,184,187,186,189,188,191,190,193,192,195,194,197,196,199,198,200,201,202,203,204,205,206,207,209,208,211,210,213,212,215,214,216,217,218,219,220,221,222,223,225,224,227,226,229,228,231,230,232,233,234,235,236,237,238,239,241,240,243,242,245,244,247,246,248,249,250,251,252,253,254,255]
def profileRows : Array Nat := #[219,109,1,14,2,4,8,112,16,32,64,128,128]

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

end TanukiP62.OutputGraphBranchCover.Case0001
