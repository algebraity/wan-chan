import P_6_2.output_graph_branch_cover_verification.Case0385Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0385

def nodeCount : Nat := 516
def rootIndex : Nat := 515
def caseKey : Nat := 4297943828

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,7,7,3,5,6,6,4,6,5,5,6,8,7,7,5,7,8,8,3,3,4,6,6,6,5,7,6,6,5,7,7,7,8,10,4,4,5,7,5,5,4,6,7,7,6,8,6,6,7,9,4,6,5,5,5,7,4,4,5,7,4,4,4,6,5,5,5,7,6,6,8,10,7,7,6,8,5,5,7,9,8,8,7,7,6,8,8,8,5,7,8,8,5,7,7,7,6,8,6,6,5,7,9,9,6,8,7,7,4,6,8,8,7,9,4,4,5,7,7,7,6,8,5,5,4,6,6,6,7,9,5,5,6,8,6,6,5,7,6,6,5,7,5,5,6,8,5,7,8,8,8,10,9,9,6,8,7,7,7,9,10,10,4,6,7,7,5,7,6,6,5,7,6,6,4,6,7,7,6,6,5,7,7,7,4,6,9,9,6,8,8,8,7,9,5,5,4,6,8,8,5,7,8,8,5,7,9,9,8,10,7,9,8,8,8,10,7,7,10,12,9,9,9,11,10,10,4,6,5,5,7,9,6,6,7,9,6,6,8,10,9,9]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,10,11,8,9,12,13,14,15,32,33,34,35,38,39,36,37,42,43,40,41,44,45,46,47,96,97,98,99,102,103,100,101,106,107,104,105,108,109,110,111,64,65,66,67,70,71,68,69,74,75,72,73,76,77,78,79,16,17,18,19,22,23,20,21,26,27,24,25,28,29,30,31,48,49,50,51,54,55,52,53,58,59,56,57,60,61,62,63,112,113,114,115,118,119,116,117,122,123,120,121,124,125,126,127,80,81,82,83,86,87,84,85,90,91,88,89,92,93,94,95,128,129,130,131,134,135,132,133,138,139,136,137,140,141,142,143,160,161,162,163,166,167,164,165,170,171,168,169,172,173,174,175,224,225,226,227,230,231,228,229,234,235,232,233,236,237,238,239,192,193,194,195,198,199,196,197,202,203,200,201,204,205,206,207,144,145,146,147,150,151,148,149,154,155,152,153,156,157,158,159,176,177,178,179,182,183,180,181,186,187,184,185,188,189,190,191,240,241,242,243,246,247,244,245,250,251,248,249,252,253,254,255,208,209,210,211,214,215,212,213,218,219,216,217,220,221,222,223]
def profileRows : Array Nat := #[207,1,116,152,30,2,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0385
