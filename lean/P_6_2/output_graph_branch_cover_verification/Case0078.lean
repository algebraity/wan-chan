import P_6_2.output_graph_branch_cover_verification.Case0078Part000
import P_6_2.output_graph_branch_cover_verification.Case0078Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0078

def nodeCount : Nat := 2431
def rootIndex : Nat := 2430
def caseKey : Nat := 2058550

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,6,5,6,5,7,8,3,6,6,7,6,7,7,10,4,5,7,6,7,6,8,9,3,6,6,7,6,7,7,10,4,5,7,6,7,6,8,9,4,7,7,8,7,8,8,11,3,4,6,5,6,5,7,8,3,4,6,5,6,5,7,8,4,3,7,4,7,4,8,7,4,5,7,6,7,6,8,9,7,6,10,7,10,7,11,10,6,7,9,8,9,8,10,11,5,4,8,5,8,5,9,8,5,6,8,7,8,7,9,10,6,5,9,6,9,6,10,9,4,5,5,4,5,4,4,5,5,8,6,7,6,7,5,8,5,6,6,5,6,5,5,6,4,7,5,6,5,6,4,7,5,6,6,5,6,5,5,6,4,7,5,6,5,6,4,7,8,9,9,8,9,8,8,9,5,8,6,7,6,7,5,8,7,6,8,5,8,5,7,6,6,7,7,6,7,6,6,7,6,5,7,4,7,4,6,5,7,8,8,7,8,7,7,8,8,7,9,6,9,6,8,7,5,6,6,5,6,5,5,6,9,8,10,7,10,7,9,8,8,9,9,8,9,8,8,9]
def originalPoints : Array Nat := #[0,1,5,4,11,10,14,15,16,17,21,20,27,26,30,31,32,33,37,36,43,42,46,47,48,49,53,52,59,58,62,63,80,81,85,84,91,90,94,95,64,65,69,68,75,74,78,79,112,113,117,116,123,122,126,127,96,97,101,100,107,106,110,111,128,129,133,132,139,138,142,143,144,145,149,148,155,154,158,159,160,161,165,164,171,170,174,175,176,177,181,180,187,186,190,191,208,209,213,212,219,218,222,223,192,193,197,196,203,202,206,207,240,241,245,244,251,250,254,255,224,225,229,228,235,234,238,239,2,3,7,6,9,8,12,13,18,19,23,22,25,24,28,29,34,35,39,38,41,40,44,45,50,51,55,54,57,56,60,61,82,83,87,86,89,88,92,93,66,67,71,70,73,72,76,77,114,115,119,118,121,120,124,125,98,99,103,102,105,104,108,109,130,131,135,134,137,136,140,141,146,147,151,150,153,152,156,157,162,163,167,166,169,168,172,173,178,179,183,182,185,184,188,189,210,211,215,214,217,216,220,221,194,195,199,198,201,200,204,205,242,243,247,246,249,248,252,253,226,227,231,230,233,232,236,237]
def profileRows : Array Nat := #[87,106,141,1,14,2,4,8,240,16,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 38 then (if b < 19 then (if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)))) else (if b < 14 then (if b < 11 then (if b < 10 then rowBlock00009 else rowBlock00010) else (if b < 12 then rowBlock00011 else (if b < 13 then rowBlock00012 else rowBlock00013))) else (if b < 16 then (if b < 15 then rowBlock00014 else rowBlock00015) else (if b < 17 then rowBlock00016 else (if b < 18 then rowBlock00017 else rowBlock00018))))) else (if b < 28 then (if b < 23 then (if b < 21 then (if b < 20 then rowBlock00019 else rowBlock00020) else (if b < 22 then rowBlock00021 else rowBlock00022)) else (if b < 25 then (if b < 24 then rowBlock00023 else rowBlock00024) else (if b < 26 then rowBlock00025 else (if b < 27 then rowBlock00026 else rowBlock00027)))) else (if b < 33 then (if b < 30 then (if b < 29 then rowBlock00028 else rowBlock00029) else (if b < 31 then rowBlock00030 else (if b < 32 then rowBlock00031 else rowBlock00032))) else (if b < 35 then (if b < 34 then rowBlock00033 else rowBlock00034) else (if b < 36 then rowBlock00035 else (if b < 37 then rowBlock00036 else rowBlock00037)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0078
