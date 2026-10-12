import P_6_2.output_graph_branch_cover_verification.Case0091Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0091

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 4155670

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,4,7,6,5,5,6,3,4,6,5,4,7,5,6,4,3,5,6,5,6,4,7,4,5,5,4,5,4,8,5,7,6,6,7,8,5,9,8,7,6,8,5,6,7,9,8,8,5,7,6,7,6,8,9,4,5,7,6,7,6,8,5,5,4,6,7,8,5,7,6,5,4,8,5,6,7,7,6,8,5,9,8,9,8,8,9,4,7,5,6,5,6,8,7,5,6,4,7,6,5,7,8,5,6,6,5,4,7,7,8,8,7,7,8,7,8,8,11,4,7,5,6,5,6,8,7,5,6,4,7,6,5,7,8,5,6,6,5,4,7,7,8,8,7,7,8,7,8,8,11,4,5,7,6,7,6,8,5,5,4,6,7,8,5,7,6,5,4,8,5,6,7,7,6,8,5,9,8,9,8,8,9,4,5,5,4,5,4,8,5,7,6,6,7,8,5,9,8,7,6,8,5,6,7,9,8,8,5,7,6,7,6,8,9,4,7,7,8,7,8,8,7,7,8,8,11,10,9,9,10,7,8,10,9,8,11,9,10,8,7,9,10,9,10,8,11]
def originalPoints : Array Nat := #[0,8,16,24,40,32,56,48,64,72,80,88,104,96,120,112,136,128,152,144,160,168,176,184,200,192,216,208,224,232,240,248,1,9,17,25,41,33,57,49,65,73,81,89,105,97,121,113,137,129,153,145,161,169,177,185,201,193,217,209,225,233,241,249,2,10,18,26,42,34,58,50,66,74,82,90,106,98,122,114,138,130,154,146,162,170,178,186,202,194,218,210,226,234,242,250,3,11,19,27,43,35,59,51,67,75,83,91,107,99,123,115,139,131,155,147,163,171,179,187,203,195,219,211,227,235,243,251,4,12,20,28,44,36,60,52,68,76,84,92,108,100,124,116,140,132,156,148,164,172,180,188,204,196,220,212,228,236,244,252,5,13,21,29,45,37,61,53,69,77,85,93,109,101,125,117,141,133,157,149,165,173,181,189,205,197,221,213,229,237,245,253,6,14,22,30,46,38,62,54,70,78,86,94,110,102,126,118,142,134,158,150,166,174,182,190,206,198,222,214,230,238,246,254,7,15,23,31,47,39,63,55,71,79,87,95,111,103,127,119,143,135,159,151,167,175,183,191,207,199,223,215,231,239,247,255]
def profileRows : Array Nat := #[171,53,198,7,1,2,4,248,8,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0091
