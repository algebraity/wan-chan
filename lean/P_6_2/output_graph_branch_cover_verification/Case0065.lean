import P_6_2.output_graph_branch_cover_verification.Case0065Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0065

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 1776598

def weights : Array Nat := #[0,3,3,4,3,6,4,5,3,4,6,5,4,5,5,4,3,4,6,5,4,5,5,4,6,5,9,6,5,4,6,3,3,6,4,5,4,7,7,8,6,7,7,6,5,6,8,7,6,7,7,6,5,6,8,7,9,8,10,7,6,5,9,6,3,4,6,5,6,7,7,6,4,7,7,8,5,8,6,7,6,5,9,6,7,6,8,5,7,8,10,9,6,7,7,6,4,5,5,4,5,6,8,7,5,8,6,7,4,7,7,8,7,6,8,5,6,5,9,6,8,9,9,8,5,6,8,7,3,4,6,5,6,7,7,6,6,5,9,6,7,6,8,5,4,7,7,8,5,8,6,7,7,8,10,9,6,7,7,6,4,5,5,4,5,6,8,7,7,6,8,5,6,5,9,6,5,8,6,7,4,7,7,8,8,9,9,8,5,6,8,7,6,5,9,6,9,8,10,7,7,8,10,9,8,9,9,8,7,8,10,9,8,9,9,8,8,11,11,12,7,10,8,9,5,4,6,3,6,5,9,6,6,7,7,6,5,6,8,7,6,7,7,6,5,6,8,7,7,10,8,9,4,7,7,8]
def originalPoints : Array Nat := #[0,1,3,2,4,5,7,6,12,13,15,14,8,9,11,10,16,17,19,18,20,21,23,22,28,29,31,30,24,25,27,26,32,33,35,34,36,37,39,38,44,45,47,46,40,41,43,42,48,49,51,50,52,53,55,54,60,61,63,62,56,57,59,58,96,97,99,98,100,101,103,102,108,109,111,110,104,105,107,106,112,113,115,114,116,117,119,118,124,125,127,126,120,121,123,122,64,65,67,66,68,69,71,70,76,77,79,78,72,73,75,74,80,81,83,82,84,85,87,86,92,93,95,94,88,89,91,90,128,129,131,130,132,133,135,134,140,141,143,142,136,137,139,138,144,145,147,146,148,149,151,150,156,157,159,158,152,153,155,154,160,161,163,162,164,165,167,166,172,173,175,174,168,169,171,170,176,177,179,178,180,181,183,182,188,189,191,190,184,185,187,186,224,225,227,226,228,229,231,230,236,237,239,238,232,233,235,234,240,241,243,242,244,245,247,246,252,253,255,254,248,249,251,250,192,193,195,194,196,197,199,198,204,205,207,206,200,201,203,202,208,209,211,210,212,213,215,214,220,221,223,222,216,217,219,218]
def profileRows : Array Nat := #[110,75,147,1,2,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0065
