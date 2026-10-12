import P_6_2.output_graph_branch_cover_verification.Case0492Part000
import P_6_2.output_graph_branch_cover_verification.Case0492Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0492

def nodeCount : Nat := 3609
def rootIndex : Nat := 3608
def caseKey : Nat := 4313409940

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,4,6,6,8,5,7,3,5,6,8,4,6,5,7,4,6,5,7,5,7,4,6,4,4,5,5,5,5,4,4,7,7,6,6,8,8,5,5,7,7,8,8,6,6,5,5,8,8,7,7,7,7,4,4,4,4,5,5,7,7,6,6,5,5,4,4,8,8,5,5,7,7,8,8,8,8,7,7,6,6,5,5,7,7,4,4,4,6,7,9,5,7,6,8,5,7,6,8,6,8,5,7,7,9,10,12,6,8,7,9,6,8,7,9,5,7,4,6,4,6,5,7,7,9,6,8,5,7,4,6,8,10,5,7,7,9,8,10,8,10,7,9,6,8,5,7,7,9,4,6,4,4,7,7,5,5,6,6,5,5,6,6,6,6,5,5,7,7,10,10,6,6,7,7,6,6,7,7,5,5,4,4,4,4,7,7,7,7,8,8,7,7,8,8,10,10,9,9,7,7,10,10,8,8,9,9,8,8,9,9,9,9,8,8,4,6,5,7,5,7,4,6,7,9,6,8,8,10,5,7,7,9,8,10,6,8,5,7,8,10,7,9,7,9,4,6]
def originalPoints : Array Nat := #[0,1,64,65,98,99,34,35,128,129,192,193,226,227,162,163,164,165,228,229,198,199,134,135,36,37,100,101,70,71,6,7,2,3,66,67,96,97,32,33,130,131,194,195,224,225,160,161,166,167,230,231,196,197,132,133,38,39,102,103,68,69,4,5,8,9,72,73,106,107,42,43,136,137,200,201,234,235,170,171,172,173,236,237,206,207,142,143,44,45,108,109,78,79,14,15,10,11,74,75,104,105,40,41,138,139,202,203,232,233,168,169,174,175,238,239,204,205,140,141,46,47,110,111,76,77,12,13,16,17,80,81,114,115,50,51,144,145,208,209,242,243,178,179,180,181,244,245,214,215,150,151,52,53,116,117,86,87,22,23,18,19,82,83,112,113,48,49,146,147,210,211,240,241,176,177,182,183,246,247,212,213,148,149,54,55,118,119,84,85,20,21,24,25,88,89,122,123,58,59,152,153,216,217,250,251,186,187,188,189,252,253,222,223,158,159,60,61,124,125,94,95,30,31,26,27,90,91,120,121,56,57,154,155,218,219,248,249,184,185,190,191,254,255,220,221,156,157,62,63,126,127,92,93,28,29]
def profileRows : Array Nat := #[47,1,54,90,2,156,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 57 then (if b < 28 then (if b < 14 then (if b < 7 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 5 then (if b < 4 then rowBlock00003 else rowBlock00004) else (if b < 6 then rowBlock00005 else rowBlock00006))) else (if b < 10 then (if b < 8 then rowBlock00007 else (if b < 9 then rowBlock00008 else rowBlock00009)) else (if b < 12 then (if b < 11 then rowBlock00010 else rowBlock00011) else (if b < 13 then rowBlock00012 else rowBlock00013)))) else (if b < 21 then (if b < 17 then (if b < 15 then rowBlock00014 else (if b < 16 then rowBlock00015 else rowBlock00016)) else (if b < 19 then (if b < 18 then rowBlock00017 else rowBlock00018) else (if b < 20 then rowBlock00019 else rowBlock00020))) else (if b < 24 then (if b < 22 then rowBlock00021 else (if b < 23 then rowBlock00022 else rowBlock00023)) else (if b < 26 then (if b < 25 then rowBlock00024 else rowBlock00025) else (if b < 27 then rowBlock00026 else rowBlock00027))))) else (if b < 42 then (if b < 35 then (if b < 31 then (if b < 29 then rowBlock00028 else (if b < 30 then rowBlock00029 else rowBlock00030)) else (if b < 33 then (if b < 32 then rowBlock00031 else rowBlock00032) else (if b < 34 then rowBlock00033 else rowBlock00034))) else (if b < 38 then (if b < 36 then rowBlock00035 else (if b < 37 then rowBlock00036 else rowBlock00037)) else (if b < 40 then (if b < 39 then rowBlock00038 else rowBlock00039) else (if b < 41 then rowBlock00040 else rowBlock00041)))) else (if b < 49 then (if b < 45 then (if b < 43 then rowBlock00042 else (if b < 44 then rowBlock00043 else rowBlock00044)) else (if b < 47 then (if b < 46 then rowBlock00045 else rowBlock00046) else (if b < 48 then rowBlock00047 else rowBlock00048))) else (if b < 53 then (if b < 51 then (if b < 50 then rowBlock00049 else rowBlock00050) else (if b < 52 then rowBlock00051 else rowBlock00052)) else (if b < 55 then (if b < 54 then rowBlock00053 else rowBlock00054) else (if b < 56 then rowBlock00055 else rowBlock00056)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0492
