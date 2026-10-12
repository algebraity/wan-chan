import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part045
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part044
namespace TanukiP62.RawSyndromeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block1440_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1440=true := by decide +kernel
theorem rawFrame00Block1440_size_checked : (rawFrame00Block1440.size==256)=true := by decide +kernel
theorem rawFrame00Block1440_boundary_checked : decide (rawFrame00Block1439[rawFrame00Block1439.size-1]!.singletonWord < rawFrame00Block1440[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1440_checked

theorem rawFrame00Block1441_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1441=true := by decide +kernel
theorem rawFrame00Block1441_size_checked : (rawFrame00Block1441.size==256)=true := by decide +kernel
theorem rawFrame00Block1441_boundary_checked : decide (rawFrame00Block1440[rawFrame00Block1440.size-1]!.singletonWord < rawFrame00Block1441[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1441_checked

theorem rawFrame00Block1442_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1442=true := by decide +kernel
theorem rawFrame00Block1442_size_checked : (rawFrame00Block1442.size==256)=true := by decide +kernel
theorem rawFrame00Block1442_boundary_checked : decide (rawFrame00Block1441[rawFrame00Block1441.size-1]!.singletonWord < rawFrame00Block1442[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1442_checked

theorem rawFrame00Block1443_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1443=true := by decide +kernel
theorem rawFrame00Block1443_size_checked : (rawFrame00Block1443.size==256)=true := by decide +kernel
theorem rawFrame00Block1443_boundary_checked : decide (rawFrame00Block1442[rawFrame00Block1442.size-1]!.singletonWord < rawFrame00Block1443[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1443_checked

theorem rawFrame00Block1444_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1444=true := by decide +kernel
theorem rawFrame00Block1444_size_checked : (rawFrame00Block1444.size==256)=true := by decide +kernel
theorem rawFrame00Block1444_boundary_checked : decide (rawFrame00Block1443[rawFrame00Block1443.size-1]!.singletonWord < rawFrame00Block1444[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1444_checked

theorem rawFrame00Block1445_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1445=true := by decide +kernel
theorem rawFrame00Block1445_size_checked : (rawFrame00Block1445.size==256)=true := by decide +kernel
theorem rawFrame00Block1445_boundary_checked : decide (rawFrame00Block1444[rawFrame00Block1444.size-1]!.singletonWord < rawFrame00Block1445[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1445_checked

theorem rawFrame00Block1446_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1446=true := by decide +kernel
theorem rawFrame00Block1446_size_checked : (rawFrame00Block1446.size==256)=true := by decide +kernel
theorem rawFrame00Block1446_boundary_checked : decide (rawFrame00Block1445[rawFrame00Block1445.size-1]!.singletonWord < rawFrame00Block1446[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1446_checked

theorem rawFrame00Block1447_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1447=true := by decide +kernel
theorem rawFrame00Block1447_size_checked : (rawFrame00Block1447.size==256)=true := by decide +kernel
theorem rawFrame00Block1447_boundary_checked : decide (rawFrame00Block1446[rawFrame00Block1446.size-1]!.singletonWord < rawFrame00Block1447[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1447_checked

theorem rawFrame00Block1448_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1448=true := by decide +kernel
theorem rawFrame00Block1448_size_checked : (rawFrame00Block1448.size==256)=true := by decide +kernel
theorem rawFrame00Block1448_boundary_checked : decide (rawFrame00Block1447[rawFrame00Block1447.size-1]!.singletonWord < rawFrame00Block1448[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1448_checked

theorem rawFrame00Block1449_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1449=true := by decide +kernel
theorem rawFrame00Block1449_size_checked : (rawFrame00Block1449.size==256)=true := by decide +kernel
theorem rawFrame00Block1449_boundary_checked : decide (rawFrame00Block1448[rawFrame00Block1448.size-1]!.singletonWord < rawFrame00Block1449[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1449_checked

theorem rawFrame00Block1450_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1450=true := by decide +kernel
theorem rawFrame00Block1450_size_checked : (rawFrame00Block1450.size==256)=true := by decide +kernel
theorem rawFrame00Block1450_boundary_checked : decide (rawFrame00Block1449[rawFrame00Block1449.size-1]!.singletonWord < rawFrame00Block1450[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1450_checked

theorem rawFrame00Block1451_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1451=true := by decide +kernel
theorem rawFrame00Block1451_size_checked : (rawFrame00Block1451.size==256)=true := by decide +kernel
theorem rawFrame00Block1451_boundary_checked : decide (rawFrame00Block1450[rawFrame00Block1450.size-1]!.singletonWord < rawFrame00Block1451[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1451_checked

theorem rawFrame00Block1452_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1452=true := by decide +kernel
theorem rawFrame00Block1452_size_checked : (rawFrame00Block1452.size==256)=true := by decide +kernel
theorem rawFrame00Block1452_boundary_checked : decide (rawFrame00Block1451[rawFrame00Block1451.size-1]!.singletonWord < rawFrame00Block1452[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1452_checked

theorem rawFrame00Block1453_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1453=true := by decide +kernel
theorem rawFrame00Block1453_size_checked : (rawFrame00Block1453.size==256)=true := by decide +kernel
theorem rawFrame00Block1453_boundary_checked : decide (rawFrame00Block1452[rawFrame00Block1452.size-1]!.singletonWord < rawFrame00Block1453[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1453_checked

theorem rawFrame00Block1454_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1454=true := by decide +kernel
theorem rawFrame00Block1454_size_checked : (rawFrame00Block1454.size==256)=true := by decide +kernel
theorem rawFrame00Block1454_boundary_checked : decide (rawFrame00Block1453[rawFrame00Block1453.size-1]!.singletonWord < rawFrame00Block1454[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1454_checked

theorem rawFrame00Block1455_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1455=true := by decide +kernel
theorem rawFrame00Block1455_size_checked : (rawFrame00Block1455.size==256)=true := by decide +kernel
theorem rawFrame00Block1455_boundary_checked : decide (rawFrame00Block1454[rawFrame00Block1454.size-1]!.singletonWord < rawFrame00Block1455[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1455_checked

theorem rawFrame00Block1456_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1456=true := by decide +kernel
theorem rawFrame00Block1456_size_checked : (rawFrame00Block1456.size==256)=true := by decide +kernel
theorem rawFrame00Block1456_boundary_checked : decide (rawFrame00Block1455[rawFrame00Block1455.size-1]!.singletonWord < rawFrame00Block1456[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1456_checked

theorem rawFrame00Block1457_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1457=true := by decide +kernel
theorem rawFrame00Block1457_size_checked : (rawFrame00Block1457.size==256)=true := by decide +kernel
theorem rawFrame00Block1457_boundary_checked : decide (rawFrame00Block1456[rawFrame00Block1456.size-1]!.singletonWord < rawFrame00Block1457[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1457_checked

theorem rawFrame00Block1458_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1458=true := by decide +kernel
theorem rawFrame00Block1458_size_checked : (rawFrame00Block1458.size==256)=true := by decide +kernel
theorem rawFrame00Block1458_boundary_checked : decide (rawFrame00Block1457[rawFrame00Block1457.size-1]!.singletonWord < rawFrame00Block1458[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1458_checked

theorem rawFrame00Block1459_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1459=true := by decide +kernel
theorem rawFrame00Block1459_size_checked : (rawFrame00Block1459.size==256)=true := by decide +kernel
theorem rawFrame00Block1459_boundary_checked : decide (rawFrame00Block1458[rawFrame00Block1458.size-1]!.singletonWord < rawFrame00Block1459[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1459_checked

theorem rawFrame00Block1460_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1460=true := by decide +kernel
theorem rawFrame00Block1460_size_checked : (rawFrame00Block1460.size==256)=true := by decide +kernel
theorem rawFrame00Block1460_boundary_checked : decide (rawFrame00Block1459[rawFrame00Block1459.size-1]!.singletonWord < rawFrame00Block1460[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1460_checked

theorem rawFrame00Block1461_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1461=true := by decide +kernel
theorem rawFrame00Block1461_size_checked : (rawFrame00Block1461.size==256)=true := by decide +kernel
theorem rawFrame00Block1461_boundary_checked : decide (rawFrame00Block1460[rawFrame00Block1460.size-1]!.singletonWord < rawFrame00Block1461[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1461_checked

theorem rawFrame00Block1462_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1462=true := by decide +kernel
theorem rawFrame00Block1462_size_checked : (rawFrame00Block1462.size==256)=true := by decide +kernel
theorem rawFrame00Block1462_boundary_checked : decide (rawFrame00Block1461[rawFrame00Block1461.size-1]!.singletonWord < rawFrame00Block1462[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1462_checked

theorem rawFrame00Block1463_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1463=true := by decide +kernel
theorem rawFrame00Block1463_size_checked : (rawFrame00Block1463.size==256)=true := by decide +kernel
theorem rawFrame00Block1463_boundary_checked : decide (rawFrame00Block1462[rawFrame00Block1462.size-1]!.singletonWord < rawFrame00Block1463[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1463_checked

theorem rawFrame00Block1464_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1464=true := by decide +kernel
theorem rawFrame00Block1464_size_checked : (rawFrame00Block1464.size==256)=true := by decide +kernel
theorem rawFrame00Block1464_boundary_checked : decide (rawFrame00Block1463[rawFrame00Block1463.size-1]!.singletonWord < rawFrame00Block1464[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1464_checked

theorem rawFrame00Block1465_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1465=true := by decide +kernel
theorem rawFrame00Block1465_size_checked : (rawFrame00Block1465.size==256)=true := by decide +kernel
theorem rawFrame00Block1465_boundary_checked : decide (rawFrame00Block1464[rawFrame00Block1464.size-1]!.singletonWord < rawFrame00Block1465[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1465_checked

theorem rawFrame00Block1466_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1466=true := by decide +kernel
theorem rawFrame00Block1466_size_checked : (rawFrame00Block1466.size==256)=true := by decide +kernel
theorem rawFrame00Block1466_boundary_checked : decide (rawFrame00Block1465[rawFrame00Block1465.size-1]!.singletonWord < rawFrame00Block1466[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1466_checked

theorem rawFrame00Block1467_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1467=true := by decide +kernel
theorem rawFrame00Block1467_size_checked : (rawFrame00Block1467.size==256)=true := by decide +kernel
theorem rawFrame00Block1467_boundary_checked : decide (rawFrame00Block1466[rawFrame00Block1466.size-1]!.singletonWord < rawFrame00Block1467[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1467_checked

theorem rawFrame00Block1468_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1468=true := by decide +kernel
theorem rawFrame00Block1468_size_checked : (rawFrame00Block1468.size==256)=true := by decide +kernel
theorem rawFrame00Block1468_boundary_checked : decide (rawFrame00Block1467[rawFrame00Block1467.size-1]!.singletonWord < rawFrame00Block1468[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1468_checked

theorem rawFrame00Block1469_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1469=true := by decide +kernel
theorem rawFrame00Block1469_size_checked : (rawFrame00Block1469.size==256)=true := by decide +kernel
theorem rawFrame00Block1469_boundary_checked : decide (rawFrame00Block1468[rawFrame00Block1468.size-1]!.singletonWord < rawFrame00Block1469[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1469_checked

theorem rawFrame00Block1470_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1470=true := by decide +kernel
theorem rawFrame00Block1470_size_checked : (rawFrame00Block1470.size==256)=true := by decide +kernel
theorem rawFrame00Block1470_boundary_checked : decide (rawFrame00Block1469[rawFrame00Block1469.size-1]!.singletonWord < rawFrame00Block1470[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1470_checked

theorem rawFrame00Block1471_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1471=true := by decide +kernel
theorem rawFrame00Block1471_size_checked : (rawFrame00Block1471.size==256)=true := by decide +kernel
theorem rawFrame00Block1471_boundary_checked : decide (rawFrame00Block1470[rawFrame00Block1470.size-1]!.singletonWord < rawFrame00Block1471[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1471_checked

end TanukiP62.RawSyndromeCover.CertificateData
