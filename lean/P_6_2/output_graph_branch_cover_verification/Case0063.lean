import P_6_2.output_graph_branch_cover_verification.Case0063Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0063

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 1664886

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,6,4,5,4,5,5,4,3,4,6,5,4,3,7,4,4,5,5,4,7,6,8,5,3,6,4,5,4,5,5,4,4,7,3,4,7,8,6,5,4,5,5,4,7,6,8,5,7,8,6,5,8,7,7,4,3,4,4,7,6,5,7,8,6,7,5,8,7,6,6,7,6,5,7,8,7,4,8,7,7,6,6,7,10,7,9,8,6,7,5,8,7,6,6,7,7,8,4,7,10,9,7,8,7,6,6,7,10,7,9,8,10,9,7,8,11,8,8,7,4,5,5,4,5,8,6,7,5,6,8,7,4,7,7,8,7,6,8,5,6,7,7,6,6,5,9,6,7,8,10,9,7,8,6,5,6,9,5,6,6,7,7,6,7,10,8,9,8,7,7,4,9,10,8,7,9,8,10,7,8,9,9,8,5,4,4,5,6,7,5,8,6,5,7,8,5,6,6,9,8,5,7,6,7,6,6,7,7,4,8,7,8,7,9,10,8,7,5,6,7,8,4,7,7,6,6,7,8,9,7,10,9,6,6,5,10,9,7,8,10,7,9,8,9,8,8,9]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,16,19,18,21,20,23,22,25,24,27,26,29,28,31,30,34,35,32,33,38,39,36,37,42,43,40,41,46,47,44,45,51,50,49,48,55,54,53,52,59,58,57,56,63,62,61,60,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,145,144,147,146,149,148,151,150,153,152,155,154,157,156,159,158,162,163,160,161,166,167,164,165,170,171,168,169,174,175,172,173,179,178,177,176,183,182,181,180,187,186,185,184,191,190,189,188,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,81,80,83,82,85,84,87,86,89,88,91,90,93,92,95,94,98,99,96,97,102,103,100,101,106,107,104,105,110,111,108,109,115,114,113,112,119,118,117,116,123,122,121,120,127,126,125,124,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,209,208,211,210,213,212,215,214,217,216,219,218,221,220,223,222,226,227,224,225,230,231,228,229,234,235,232,233,238,239,236,237,243,242,241,240,247,246,245,244,251,250,249,248,255,254,253,252]
def profileRows : Array Nat := #[85,106,179,1,2,60,4,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0063
