import P_6_2.output_graph_branch_cover_verification.Case0548Part000
import P_6_2.output_graph_branch_cover_verification.Case0548Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0548

def nodeCount : Nat := 2369
def rootIndex : Nat := 2368
def caseKey : Nat := 4318663956

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,4,6,4,6,7,9,4,4,5,5,5,5,4,4,7,7,6,6,6,6,7,7,4,4,5,5,7,7,6,6,5,5,4,4,6,6,7,7,6,8,5,7,7,9,4,6,7,9,4,6,6,8,5,7,4,4,7,7,5,5,6,6,5,5,6,6,4,4,7,7,4,6,5,7,7,9,6,8,5,7,4,6,6,8,7,9,4,6,5,7,5,7,4,6,7,9,6,8,6,8,7,9,6,6,5,5,9,9,6,6,9,9,6,6,10,10,9,9,4,6,5,7,5,7,4,6,5,7,4,6,4,6,5,7,6,6,5,5,9,9,6,6,7,7,4,4,8,8,7,7,4,4,7,7,5,5,6,6,7,7,8,8,6,6,9,9,4,6,5,7,7,9,6,8,7,9,6,8,8,10,9,11,4,4,5,5,7,7,6,6,7,7,6,6,8,8,9,9,6,8,5,7,7,9,4,6,9,11,6,8,8,10,7,9,4,6,7,9,7,9,8,10,5,7,6,8,6,8,9,11,8,8,9,9,9,9,8,8,9,9,8,8,8,8,9,9]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,128,129,130,131,132,133,134,135,10,11,8,9,14,15,12,13,138,139,136,137,142,143,140,141,16,17,18,19,20,21,22,23,144,145,146,147,148,149,150,151,26,27,24,25,30,31,28,29,154,155,152,153,158,159,156,157,32,33,34,35,36,37,38,39,160,161,162,163,164,165,166,167,42,43,40,41,46,47,44,45,170,171,168,169,174,175,172,173,48,49,50,51,52,53,54,55,176,177,178,179,180,181,182,183,58,59,56,57,62,63,60,61,186,187,184,185,190,191,188,189,64,65,66,67,68,69,70,71,192,193,194,195,196,197,198,199,74,75,72,73,78,79,76,77,202,203,200,201,206,207,204,205,80,81,82,83,84,85,86,87,208,209,210,211,212,213,214,215,90,91,88,89,94,95,92,93,218,219,216,217,222,223,220,221,96,97,98,99,100,101,102,103,224,225,226,227,228,229,230,231,106,107,104,105,110,111,108,109,234,235,232,233,238,239,236,237,112,113,114,115,116,117,118,119,240,241,242,243,244,245,246,247,122,123,120,121,126,127,124,125,250,251,248,249,254,255,252,253]
def profileRows : Array Nat := #[57,1,90,108,142,2,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0548
