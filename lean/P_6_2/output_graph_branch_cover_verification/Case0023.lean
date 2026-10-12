import P_6_2.output_graph_branch_cover_verification.Case0023Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0023

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 485302

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,6,4,5,4,5,5,4,3,4,4,7,4,3,5,6,4,5,3,6,7,6,6,7,3,6,4,5,4,5,5,4,6,9,5,6,5,6,4,3,6,7,5,8,5,4,4,5,7,8,4,7,8,7,5,6,3,4,6,5,4,7,7,8,6,7,7,6,5,8,6,7,6,5,7,8,5,6,6,9,7,6,6,7,8,9,7,10,6,7,7,6,5,8,6,7,9,10,8,7,6,9,5,6,9,8,8,9,6,7,5,8,10,9,7,8,9,10,6,9,3,6,4,5,6,7,7,6,4,7,7,8,5,6,8,7,6,7,5,8,7,6,6,7,5,6,6,9,8,7,9,10,6,9,5,6,7,8,6,5,7,10,8,9,6,7,7,6,9,10,6,9,8,7,5,6,8,9,7,10,9,8,8,9,4,5,5,4,5,8,6,7,5,6,8,7,4,7,7,8,7,6,6,7,6,7,5,8,6,5,7,8,7,8,8,11,7,8,6,5,6,9,5,6,8,9,9,8,5,8,6,7,10,9,7,8,7,8,4,7,9,8,8,9,8,9,7,10]
def originalPoints : Array Nat := #[0,1,3,2,4,5,7,6,8,9,11,10,12,13,15,14,17,16,18,19,21,20,22,23,25,24,26,27,29,28,30,31,38,39,37,36,34,35,33,32,46,47,45,44,42,43,41,40,55,54,52,53,51,50,48,49,63,62,60,61,59,58,56,57,64,65,67,66,68,69,71,70,72,73,75,74,76,77,79,78,81,80,82,83,85,84,86,87,89,88,90,91,93,92,94,95,102,103,101,100,98,99,97,96,110,111,109,108,106,107,105,104,119,118,116,117,115,114,112,113,127,126,124,125,123,122,120,121,128,129,131,130,132,133,135,134,136,137,139,138,140,141,143,142,145,144,146,147,149,148,150,151,153,152,154,155,157,156,158,159,166,167,165,164,162,163,161,160,174,175,173,172,170,171,169,168,183,182,180,181,179,178,176,177,191,190,188,189,187,186,184,185,192,193,195,194,196,197,199,198,200,201,203,202,204,205,207,206,209,208,210,211,213,212,214,215,217,216,218,219,221,220,222,223,230,231,229,228,226,227,225,224,238,239,237,236,234,235,233,232,247,246,244,245,243,242,240,241,255,254,252,253,251,250,248,249]
def profileRows : Array Nat := #[87,170,51,1,2,60,4,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0023
