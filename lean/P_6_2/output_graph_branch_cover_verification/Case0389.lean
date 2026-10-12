import P_6_2.output_graph_branch_cover_verification.Case0389Part000
import P_6_2.output_graph_branch_cover_verification.Case0389Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0389

def nodeCount : Nat := 3625
def rootIndex : Nat := 3624
def caseKey : Nat := 4298987796

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,6,8,4,6,5,7,3,3,6,6,6,6,7,7,4,4,7,7,5,5,6,6,3,5,4,6,6,8,5,7,4,6,5,7,5,7,4,6,6,6,7,7,9,9,8,8,5,5,6,6,6,6,5,5,3,3,6,6,6,6,7,7,6,6,9,9,7,7,8,8,4,6,7,9,7,9,8,10,5,7,8,10,6,8,7,9,4,4,5,5,7,7,6,6,5,5,6,6,6,6,5,5,5,7,6,8,8,10,7,9,4,6,5,7,5,7,4,6,4,4,5,5,5,5,4,4,5,5,6,6,8,8,7,7,5,7,6,8,6,8,5,7,4,6,5,7,7,9,6,8,7,7,6,6,8,8,5,5,6,6,5,5,9,9,6,6,8,10,7,9,9,11,6,8,5,7,4,6,8,10,5,7,5,7,6,8,6,8,5,7,6,8,7,9,9,11,8,10,8,8,9,9,9,9,8,8,7,7,8,8,10,10,9,9,6,8,5,7,7,9,4,6,5,7,4,6,8,10,5,7,9,9,8,8,10,10,7,7,6,6,5,5,9,9,6,6]
def originalPoints : Array Nat := #[0,1,4,5,12,13,8,9,16,17,20,21,28,29,24,25,48,49,52,53,60,61,56,57,32,33,36,37,44,45,40,41,64,65,68,69,76,77,72,73,80,81,84,85,92,93,88,89,112,113,116,117,124,125,120,121,96,97,100,101,108,109,104,105,192,193,196,197,204,205,200,201,208,209,212,213,220,221,216,217,240,241,244,245,252,253,248,249,224,225,228,229,236,237,232,233,128,129,132,133,140,141,136,137,144,145,148,149,156,157,152,153,176,177,180,181,188,189,184,185,160,161,164,165,172,173,168,169,2,3,6,7,14,15,10,11,18,19,22,23,30,31,26,27,50,51,54,55,62,63,58,59,34,35,38,39,46,47,42,43,66,67,70,71,78,79,74,75,82,83,86,87,94,95,90,91,114,115,118,119,126,127,122,123,98,99,102,103,110,111,106,107,194,195,198,199,206,207,202,203,210,211,214,215,222,223,218,219,242,243,246,247,254,255,250,251,226,227,230,231,238,239,234,235,130,131,134,135,142,143,138,139,146,147,150,151,158,159,154,155,178,179,182,183,190,191,186,187,162,163,166,167,174,175,170,171]
def profileRows : Array Nat := #[163,1,58,204,14,2,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0389
