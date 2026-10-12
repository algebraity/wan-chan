import P_6_2.output_graph_branch_cover_verification.Case0021Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0021

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 473590

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,4,4,7,6,5,5,6,3,6,6,7,4,5,5,4,4,5,5,8,5,4,4,5,3,4,6,5,4,7,5,6,4,3,5,6,5,6,4,7,6,7,9,8,5,8,6,7,5,4,6,7,4,5,3,6,3,4,6,5,6,5,7,4,6,5,7,8,9,6,8,7,6,7,9,8,7,6,8,5,7,6,8,9,8,5,7,6,6,5,9,6,7,8,8,7,7,4,8,7,8,7,7,8,9,8,12,9,8,9,9,8,8,5,9,8,7,6,6,7,3,6,4,5,4,5,7,6,6,7,5,8,7,6,8,9,6,9,7,8,5,6,8,7,7,8,6,9,6,5,7,8,6,7,7,6,5,8,8,9,7,6,6,7,6,7,7,10,9,10,10,9,6,9,9,10,8,7,7,8,5,6,6,9,4,5,5,4,5,4,8,5,7,6,6,7,8,5,9,8,7,8,8,7,6,5,9,6,8,7,7,8,7,4,8,7,7,6,8,5,6,7,9,8,8,5,7,6,7,6,8,9,10,9,11,8,7,8,10,9,9,6,8,7,6,5,7,8]
def originalPoints : Array Nat := #[0,1,2,3,5,4,7,6,16,17,18,19,21,20,23,22,28,29,30,31,25,24,27,26,12,13,14,15,9,8,11,10,33,32,35,34,36,37,38,39,49,48,51,50,52,53,54,55,61,60,63,62,56,57,58,59,45,44,47,46,40,41,42,43,64,65,66,67,69,68,71,70,80,81,82,83,85,84,87,86,92,93,94,95,89,88,91,90,76,77,78,79,73,72,75,74,97,96,99,98,100,101,102,103,113,112,115,114,116,117,118,119,125,124,127,126,120,121,122,123,109,108,111,110,104,105,106,107,128,129,130,131,133,132,135,134,144,145,146,147,149,148,151,150,156,157,158,159,153,152,155,154,140,141,142,143,137,136,139,138,161,160,163,162,164,165,166,167,177,176,179,178,180,181,182,183,189,188,191,190,184,185,186,187,173,172,175,174,168,169,170,171,192,193,194,195,197,196,199,198,208,209,210,211,213,212,215,214,220,221,222,223,217,216,219,218,204,205,206,207,201,200,203,202,225,224,227,226,228,229,230,231,241,240,243,242,244,245,246,247,253,252,255,254,248,249,250,251,237,236,239,238,232,233,234,235]
def profileRows : Array Nat := #[109,142,55,1,2,4,56,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0021
