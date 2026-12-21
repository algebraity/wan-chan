import sl3_F_2.multiset_floor_chain.PointApplication
import sl3_F_2.multiset_floor_chain.PointData
import sl3_F_2.multiset_floor_chain.UAppData
namespace Sl3Rank.Sl3
set_option maxRecDepth 100000
def chainPointPairs_5 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 0 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_5.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_6 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 1 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_6.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_12 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 2 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_12.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_44 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 3 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_44.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_45 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 4 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_45.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_46 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 5 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_46.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_48 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 6 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_48.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_49 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 7 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_49.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_51 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 8 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_51.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_54 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 9 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_54.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_77 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 10 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_77.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_78 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 11 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_78.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_79 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 12 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_79.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_80 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 13 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_80.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_82 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 14 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_82.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_83 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 15 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_83.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_95 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 16 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_95.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_99 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 17 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,33,37,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_99.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_101 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 18 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,33,35,37,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_101.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_107 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 19 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_107.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_108 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 20 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_108.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_111 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 21 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_111.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_114 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 22 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,35,36,37,38,40,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_114.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_117 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 23 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,34,35,36,37,38,40,41,42,43,44,45,46,47,48,49,50,52,53,54,55,56,57,58,59,60,61,62].map (fun i => chainUApps_117.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_119 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 24 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,1,2,3,4,5,6,8,9,10,11,12,13,14,15,17,21,22,23,24,25,27,29,34,37,40,41,42,44,46,52,53,55,56,57,58,59,60,61,62].map (fun i => chainUApps_119.getD i ⟨0,0,false,0,0⟩))
def chainPointPairs_125 : List (PointCover × UApplication) :=
  List.zip ((chainPointProjections.getD 25 ⟨0,0,0,0,[],[],[]⟩).covers)
    ([0,4,6,8,9,10,11,12,13,14,15,16,17,19,21,22,25,27,31,34,36,39,40,42,44,45,46,47,49,50,51,52,53,55,61].map (fun i => chainUApps_125.getD i ⟨0,0,false,0,0⟩))
end Sl3Rank.Sl3
