import sl3_F_2.multiset_floor_chain.CheckChunks
import sl3_F_2.multiset_floor_chain.UGCheck00
import sl3_F_2.multiset_floor_chain.UGCheck01
import sl3_F_2.multiset_floor_chain.UGCheck02
import sl3_F_2.multiset_floor_chain.UGCheck03
import sl3_F_2.multiset_floor_chain.UGCheck04
import sl3_F_2.multiset_floor_chain.UGCheck05
import sl3_F_2.multiset_floor_chain.UGCheck06
import sl3_F_2.multiset_floor_chain.UGCheck07
import sl3_F_2.multiset_floor_chain.UGCheck08
import sl3_F_2.multiset_floor_chain.UGCheck09
import sl3_F_2.multiset_floor_chain.UGCheck10
import sl3_F_2.multiset_floor_chain.UGCheck11
import sl3_F_2.multiset_floor_chain.UGCheck12
import sl3_F_2.multiset_floor_chain.UGCheck13
import sl3_F_2.multiset_floor_chain.UGCheck14
import sl3_F_2.multiset_floor_chain.UGCheck15
import sl3_F_2.multiset_floor_chain.UGCheck16
import sl3_F_2.multiset_floor_chain.UGCheck17
import sl3_F_2.multiset_floor_chain.UGCheck18
import sl3_F_2.multiset_floor_chain.UGCheck19
import sl3_F_2.multiset_floor_chain.UGCheck20
import sl3_F_2.multiset_floor_chain.UGCheck21
import sl3_F_2.multiset_floor_chain.UGCheck22
import sl3_F_2.multiset_floor_chain.UGCheck23
import sl3_F_2.multiset_floor_chain.UGCheck24
import sl3_F_2.multiset_floor_chain.UGCheck25
import sl3_F_2.multiset_floor_chain.UGCheck26
import sl3_F_2.multiset_floor_chain.UGCheck27
import sl3_F_2.multiset_floor_chain.UGCheck28
import sl3_F_2.multiset_floor_chain.UGCheck29
import sl3_F_2.multiset_floor_chain.UGCheck30
import sl3_F_2.multiset_floor_chain.UGCheck31
import sl3_F_2.multiset_floor_chain.UGCheck32
import sl3_F_2.multiset_floor_chain.UGCheck33
import sl3_F_2.multiset_floor_chain.UGCheck34
import sl3_F_2.multiset_floor_chain.UGCheck35
import sl3_F_2.multiset_floor_chain.UGCheck36
import sl3_F_2.multiset_floor_chain.UGCheck37
import sl3_F_2.multiset_floor_chain.UGCheck38
import sl3_F_2.multiset_floor_chain.UGCheck39
import sl3_F_2.multiset_floor_chain.UGCheck40
import sl3_F_2.multiset_floor_chain.UGCheck41
import sl3_F_2.multiset_floor_chain.UGCheck42
import sl3_F_2.multiset_floor_chain.UCheck00
import sl3_F_2.multiset_floor_chain.UCheck01
import sl3_F_2.multiset_floor_chain.UCheck02
import sl3_F_2.multiset_floor_chain.UCheck03
import sl3_F_2.multiset_floor_chain.UCheck04
import sl3_F_2.multiset_floor_chain.UCheck05
import sl3_F_2.multiset_floor_chain.UCheck06
import sl3_F_2.multiset_floor_chain.UCheck07
import sl3_F_2.multiset_floor_chain.UCheck08
import sl3_F_2.multiset_floor_chain.UCheck09
import sl3_F_2.multiset_floor_chain.UCheck10
import sl3_F_2.multiset_floor_chain.UCheck11
import sl3_F_2.multiset_floor_chain.UCheck12
import sl3_F_2.multiset_floor_chain.UCheck13
import sl3_F_2.multiset_floor_chain.UCheck14
import sl3_F_2.multiset_floor_chain.UCheck15
import sl3_F_2.multiset_floor_chain.UCheck16
import sl3_F_2.multiset_floor_chain.UCheck17
import sl3_F_2.multiset_floor_chain.UCheck18
import sl3_F_2.multiset_floor_chain.UCheck19
import sl3_F_2.multiset_floor_chain.UCheck20
import sl3_F_2.multiset_floor_chain.UCheck21
import sl3_F_2.multiset_floor_chain.UCheck22
import sl3_F_2.multiset_floor_chain.UCheck23
import sl3_F_2.multiset_floor_chain.UCheck24
import sl3_F_2.multiset_floor_chain.UCheck25
import sl3_F_2.multiset_floor_chain.UCheck26
import sl3_F_2.multiset_floor_chain.UCheck27
import sl3_F_2.multiset_floor_chain.UCheck28
import sl3_F_2.multiset_floor_chain.UCheck29
import sl3_F_2.multiset_floor_chain.UCheck30

namespace Sl3Rank.Sl3
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000
theorem chainUGeometries_checked : chainUGeometries.all uGeometryOK = true := by
  apply list_all_of_chunks chainUGeometries uGeometryOK 50 43 (by decide +kernel)
  intro i hi
  interval_cases i
  · exact chainUGeometries_checked_0
  · exact chainUGeometries_checked_1
  · exact chainUGeometries_checked_2
  · exact chainUGeometries_checked_3
  · exact chainUGeometries_checked_4
  · exact chainUGeometries_checked_5
  · exact chainUGeometries_checked_6
  · exact chainUGeometries_checked_7
  · exact chainUGeometries_checked_8
  · exact chainUGeometries_checked_9
  · exact chainUGeometries_checked_10
  · exact chainUGeometries_checked_11
  · exact chainUGeometries_checked_12
  · exact chainUGeometries_checked_13
  · exact chainUGeometries_checked_14
  · exact chainUGeometries_checked_15
  · exact chainUGeometries_checked_16
  · exact chainUGeometries_checked_17
  · exact chainUGeometries_checked_18
  · exact chainUGeometries_checked_19
  · exact chainUGeometries_checked_20
  · exact chainUGeometries_checked_21
  · exact chainUGeometries_checked_22
  · exact chainUGeometries_checked_23
  · exact chainUGeometries_checked_24
  · exact chainUGeometries_checked_25
  · exact chainUGeometries_checked_26
  · exact chainUGeometries_checked_27
  · exact chainUGeometries_checked_28
  · exact chainUGeometries_checked_29
  · exact chainUGeometries_checked_30
  · exact chainUGeometries_checked_31
  · exact chainUGeometries_checked_32
  · exact chainUGeometries_checked_33
  · exact chainUGeometries_checked_34
  · exact chainUGeometries_checked_35
  · exact chainUGeometries_checked_36
  · exact chainUGeometries_checked_37
  · exact chainUGeometries_checked_38
  · exact chainUGeometries_checked_39
  · exact chainUGeometries_checked_40
  · exact chainUGeometries_checked_41
  · exact chainUGeometries_checked_42
theorem uCoverCertificates_checked : uCoverCertificates.all uCoverCertOK = true := by
  apply list_all_of_chunks uCoverCertificates uCoverCertOK 100 31 (by decide +kernel)
  intro i hi
  interval_cases i
  · exact uCoverCertificates_checked_0
  · exact uCoverCertificates_checked_1
  · exact uCoverCertificates_checked_2
  · exact uCoverCertificates_checked_3
  · exact uCoverCertificates_checked_4
  · exact uCoverCertificates_checked_5
  · exact uCoverCertificates_checked_6
  · exact uCoverCertificates_checked_7
  · exact uCoverCertificates_checked_8
  · exact uCoverCertificates_checked_9
  · exact uCoverCertificates_checked_10
  · exact uCoverCertificates_checked_11
  · exact uCoverCertificates_checked_12
  · exact uCoverCertificates_checked_13
  · exact uCoverCertificates_checked_14
  · exact uCoverCertificates_checked_15
  · exact uCoverCertificates_checked_16
  · exact uCoverCertificates_checked_17
  · exact uCoverCertificates_checked_18
  · exact uCoverCertificates_checked_19
  · exact uCoverCertificates_checked_20
  · exact uCoverCertificates_checked_21
  · exact uCoverCertificates_checked_22
  · exact uCoverCertificates_checked_23
  · exact uCoverCertificates_checked_24
  · exact uCoverCertificates_checked_25
  · exact uCoverCertificates_checked_26
  · exact uCoverCertificates_checked_27
  · exact uCoverCertificates_checked_28
  · exact uCoverCertificates_checked_29
  · exact uCoverCertificates_checked_30
end Sl3Rank.Sl3
