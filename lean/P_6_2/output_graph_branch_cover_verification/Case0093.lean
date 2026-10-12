import P_6_2.output_graph_branch_cover_verification.Case0093Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0093

def nodeCount : Nat := 1419
def rootIndex : Nat := 1418
def caseKey : Nat := 6908822

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,4,7,4,7,7,8,4,5,5,4,5,4,4,5,5,4,4,5,4,5,5,4,4,5,5,4,7,6,6,7,7,6,6,7,8,9,9,8,4,7,7,8,5,6,6,9,5,6,6,9,4,7,7,8,4,5,7,6,5,4,6,7,7,6,8,9,6,7,9,8,4,7,5,6,7,8,6,9,5,6,4,7,6,9,7,8,4,7,5,6,5,6,4,7,7,8,6,9,6,9,7,8,4,5,7,6,7,6,8,9,5,4,6,7,6,7,9,8,4,7,5,6,5,6,4,7,7,8,6,9,6,9,7,8,4,5,7,6,7,6,8,9,5,4,6,7,6,7,9,8,4,5,7,6,5,4,6,7,7,6,8,9,6,7,9,8,4,7,5,6,7,8,6,9,5,6,4,7,6,9,7,8,4,5,5,4,7,6,6,7,7,6,6,7,8,9,9,8,4,7,7,8,5,6,6,9,5,6,6,9,4,7,7,8,4,7,7,8,7,8,8,11,7,8,8,11,8,11,11,12,8,9,9,8,9,8,8,9,9,8,8,9,8,9,9,8]
def originalPoints : Array Nat := #[0,2,6,4,10,8,12,14,19,17,21,23,25,27,31,29,1,3,7,5,11,9,13,15,18,16,20,22,24,26,30,28,32,34,38,36,42,40,44,46,51,49,53,55,57,59,63,61,33,35,39,37,43,41,45,47,50,48,52,54,56,58,62,60,64,66,70,68,74,72,76,78,83,81,85,87,89,91,95,93,65,67,71,69,75,73,77,79,82,80,84,86,88,90,94,92,96,98,102,100,106,104,108,110,115,113,117,119,121,123,127,125,97,99,103,101,107,105,109,111,114,112,116,118,120,122,126,124,128,130,134,132,138,136,140,142,147,145,149,151,153,155,159,157,129,131,135,133,139,137,141,143,146,144,148,150,152,154,158,156,160,162,166,164,170,168,172,174,179,177,181,183,185,187,191,189,161,163,167,165,171,169,173,175,178,176,180,182,184,186,190,188,192,194,198,196,202,200,204,206,211,209,213,215,217,219,223,221,193,195,199,197,203,201,205,207,210,208,212,214,216,218,222,220,224,226,230,228,234,232,236,238,243,241,245,247,249,251,255,253,225,227,231,229,235,233,237,239,242,240,244,246,248,250,254,252]
def profileRows : Array Nat := #[111,181,217,1,30,2,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 23 then (if b < 11 then (if b < 5 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else (if b < 4 then rowBlock00003 else rowBlock00004))) else (if b < 8 then (if b < 6 then rowBlock00005 else (if b < 7 then rowBlock00006 else rowBlock00007)) else (if b < 9 then rowBlock00008 else (if b < 10 then rowBlock00009 else rowBlock00010)))) else (if b < 17 then (if b < 14 then (if b < 12 then rowBlock00011 else (if b < 13 then rowBlock00012 else rowBlock00013)) else (if b < 15 then rowBlock00014 else (if b < 16 then rowBlock00015 else rowBlock00016))) else (if b < 20 then (if b < 18 then rowBlock00017 else (if b < 19 then rowBlock00018 else rowBlock00019)) else (if b < 21 then rowBlock00020 else (if b < 22 then rowBlock00021 else rowBlock00022))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0093
