import P_6_2.output_graph_branch_cover_verification.Case0109Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0109

def nodeCount : Nat := 1419
def rootIndex : Nat := 1418
def caseKey : Nat := 36301206

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,4,7,4,7,7,8,4,5,5,4,5,4,4,5,5,4,4,5,4,5,5,4,4,7,7,8,5,6,6,9,5,6,6,9,4,7,7,8,4,5,5,4,7,6,6,7,7,6,6,7,8,9,9,8,4,7,5,6,7,8,6,9,5,6,4,7,6,9,7,8,4,5,7,6,5,4,6,7,7,6,8,9,6,7,9,8,4,7,5,6,5,6,4,7,7,8,6,9,6,9,7,8,4,5,7,6,7,6,8,9,5,4,6,7,6,7,9,8,4,5,7,6,7,6,8,9,5,4,6,7,6,7,9,8,6,5,7,4,7,4,6,5,9,6,8,7,8,7,9,6,4,5,7,6,5,4,6,7,7,6,8,9,6,7,9,8,6,5,7,4,9,6,8,7,7,4,6,5,8,7,9,6,4,5,5,4,7,6,6,7,7,6,6,7,8,9,9,8,6,5,9,6,7,4,8,7,7,4,8,7,6,5,9,6,8,9,9,8,9,8,8,9,9,8,8,9,8,9,9,8,6,5,9,6,9,6,10,9,9,6,10,9,10,9,13,10]
def originalPoints : Array Nat := #[0,17,18,3,20,5,6,23,24,9,10,27,12,29,30,15,1,16,19,2,21,4,7,22,25,8,11,26,13,28,31,14,32,49,50,35,52,37,38,55,56,41,42,59,44,61,62,47,33,48,51,34,53,36,39,54,57,40,43,58,45,60,63,46,64,81,82,67,84,69,70,87,88,73,74,91,76,93,94,79,65,80,83,66,85,68,71,86,89,72,75,90,77,92,95,78,96,113,114,99,116,101,102,119,120,105,106,123,108,125,126,111,97,112,115,98,117,100,103,118,121,104,107,122,109,124,127,110,128,145,146,131,148,133,134,151,152,137,138,155,140,157,158,143,129,144,147,130,149,132,135,150,153,136,139,154,141,156,159,142,160,177,178,163,180,165,166,183,184,169,170,187,172,189,190,175,161,176,179,162,181,164,167,182,185,168,171,186,173,188,191,174,192,209,210,195,212,197,198,215,216,201,202,219,204,221,222,207,193,208,211,194,213,196,199,214,217,200,203,218,205,220,223,206,224,241,242,227,244,229,230,247,248,233,234,251,236,253,254,239,225,240,243,226,245,228,231,246,249,232,235,250,237,252,255,238]
def profileRows : Array Nat := #[247,59,93,1,158,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0109
