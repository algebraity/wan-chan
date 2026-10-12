import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part043
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part042
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1376_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1376=true := by decide +kernel
theorem rawFrame01Block1376_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1376=true := adjacent_block_sound 1 (by decide) rawFrame01Block1376 rawFrame01Block1376_adjacent_checked
theorem rawFrame01Block1376_size_checked : (rawFrame01Block1376.size==256)=true := by decide +kernel
theorem rawFrame01Block1376_boundary_checked : decide (rawFrame01Block1375[rawFrame01Block1375.size-1]!.singletonWord < rawFrame01Block1376[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1376_checked

theorem rawFrame01Block1377_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1377=true := by decide +kernel
theorem rawFrame01Block1377_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1377=true := adjacent_block_sound 1 (by decide) rawFrame01Block1377 rawFrame01Block1377_adjacent_checked
theorem rawFrame01Block1377_size_checked : (rawFrame01Block1377.size==256)=true := by decide +kernel
theorem rawFrame01Block1377_boundary_checked : decide (rawFrame01Block1376[rawFrame01Block1376.size-1]!.singletonWord < rawFrame01Block1377[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1377_checked

theorem rawFrame01Block1378_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1378=true := by decide +kernel
theorem rawFrame01Block1378_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1378=true := adjacent_block_sound 1 (by decide) rawFrame01Block1378 rawFrame01Block1378_adjacent_checked
theorem rawFrame01Block1378_size_checked : (rawFrame01Block1378.size==256)=true := by decide +kernel
theorem rawFrame01Block1378_boundary_checked : decide (rawFrame01Block1377[rawFrame01Block1377.size-1]!.singletonWord < rawFrame01Block1378[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1378_checked

theorem rawFrame01Block1379_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1379=true := by decide +kernel
theorem rawFrame01Block1379_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1379=true := adjacent_block_sound 1 (by decide) rawFrame01Block1379 rawFrame01Block1379_adjacent_checked
theorem rawFrame01Block1379_size_checked : (rawFrame01Block1379.size==256)=true := by decide +kernel
theorem rawFrame01Block1379_boundary_checked : decide (rawFrame01Block1378[rawFrame01Block1378.size-1]!.singletonWord < rawFrame01Block1379[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1379_checked

theorem rawFrame01Block1380_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1380=true := by decide +kernel
theorem rawFrame01Block1380_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1380=true := adjacent_block_sound 1 (by decide) rawFrame01Block1380 rawFrame01Block1380_adjacent_checked
theorem rawFrame01Block1380_size_checked : (rawFrame01Block1380.size==256)=true := by decide +kernel
theorem rawFrame01Block1380_boundary_checked : decide (rawFrame01Block1379[rawFrame01Block1379.size-1]!.singletonWord < rawFrame01Block1380[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1380_checked

theorem rawFrame01Block1381_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1381=true := by decide +kernel
theorem rawFrame01Block1381_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1381=true := adjacent_block_sound 1 (by decide) rawFrame01Block1381 rawFrame01Block1381_adjacent_checked
theorem rawFrame01Block1381_size_checked : (rawFrame01Block1381.size==256)=true := by decide +kernel
theorem rawFrame01Block1381_boundary_checked : decide (rawFrame01Block1380[rawFrame01Block1380.size-1]!.singletonWord < rawFrame01Block1381[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1381_checked

theorem rawFrame01Block1382_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1382=true := by decide +kernel
theorem rawFrame01Block1382_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1382=true := adjacent_block_sound 1 (by decide) rawFrame01Block1382 rawFrame01Block1382_adjacent_checked
theorem rawFrame01Block1382_size_checked : (rawFrame01Block1382.size==256)=true := by decide +kernel
theorem rawFrame01Block1382_boundary_checked : decide (rawFrame01Block1381[rawFrame01Block1381.size-1]!.singletonWord < rawFrame01Block1382[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1382_checked

theorem rawFrame01Block1383_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1383=true := by decide +kernel
theorem rawFrame01Block1383_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1383=true := adjacent_block_sound 1 (by decide) rawFrame01Block1383 rawFrame01Block1383_adjacent_checked
theorem rawFrame01Block1383_size_checked : (rawFrame01Block1383.size==256)=true := by decide +kernel
theorem rawFrame01Block1383_boundary_checked : decide (rawFrame01Block1382[rawFrame01Block1382.size-1]!.singletonWord < rawFrame01Block1383[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1383_checked

theorem rawFrame01Block1384_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1384=true := by decide +kernel
theorem rawFrame01Block1384_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1384=true := adjacent_block_sound 1 (by decide) rawFrame01Block1384 rawFrame01Block1384_adjacent_checked
theorem rawFrame01Block1384_size_checked : (rawFrame01Block1384.size==256)=true := by decide +kernel
theorem rawFrame01Block1384_boundary_checked : decide (rawFrame01Block1383[rawFrame01Block1383.size-1]!.singletonWord < rawFrame01Block1384[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1384_checked

theorem rawFrame01Block1385_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1385=true := by decide +kernel
theorem rawFrame01Block1385_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1385=true := adjacent_block_sound 1 (by decide) rawFrame01Block1385 rawFrame01Block1385_adjacent_checked
theorem rawFrame01Block1385_size_checked : (rawFrame01Block1385.size==256)=true := by decide +kernel
theorem rawFrame01Block1385_boundary_checked : decide (rawFrame01Block1384[rawFrame01Block1384.size-1]!.singletonWord < rawFrame01Block1385[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1385_checked

theorem rawFrame01Block1386_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1386=true := by decide +kernel
theorem rawFrame01Block1386_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1386=true := adjacent_block_sound 1 (by decide) rawFrame01Block1386 rawFrame01Block1386_adjacent_checked
theorem rawFrame01Block1386_size_checked : (rawFrame01Block1386.size==256)=true := by decide +kernel
theorem rawFrame01Block1386_boundary_checked : decide (rawFrame01Block1385[rawFrame01Block1385.size-1]!.singletonWord < rawFrame01Block1386[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1386_checked

theorem rawFrame01Block1387_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1387=true := by decide +kernel
theorem rawFrame01Block1387_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1387=true := adjacent_block_sound 1 (by decide) rawFrame01Block1387 rawFrame01Block1387_adjacent_checked
theorem rawFrame01Block1387_size_checked : (rawFrame01Block1387.size==256)=true := by decide +kernel
theorem rawFrame01Block1387_boundary_checked : decide (rawFrame01Block1386[rawFrame01Block1386.size-1]!.singletonWord < rawFrame01Block1387[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1387_checked

theorem rawFrame01Block1388_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1388=true := by decide +kernel
theorem rawFrame01Block1388_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1388=true := adjacent_block_sound 1 (by decide) rawFrame01Block1388 rawFrame01Block1388_adjacent_checked
theorem rawFrame01Block1388_size_checked : (rawFrame01Block1388.size==256)=true := by decide +kernel
theorem rawFrame01Block1388_boundary_checked : decide (rawFrame01Block1387[rawFrame01Block1387.size-1]!.singletonWord < rawFrame01Block1388[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1388_checked

theorem rawFrame01Block1389_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1389=true := by decide +kernel
theorem rawFrame01Block1389_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1389=true := adjacent_block_sound 1 (by decide) rawFrame01Block1389 rawFrame01Block1389_adjacent_checked
theorem rawFrame01Block1389_size_checked : (rawFrame01Block1389.size==256)=true := by decide +kernel
theorem rawFrame01Block1389_boundary_checked : decide (rawFrame01Block1388[rawFrame01Block1388.size-1]!.singletonWord < rawFrame01Block1389[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1389_checked

theorem rawFrame01Block1390_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1390=true := by decide +kernel
theorem rawFrame01Block1390_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1390=true := adjacent_block_sound 1 (by decide) rawFrame01Block1390 rawFrame01Block1390_adjacent_checked
theorem rawFrame01Block1390_size_checked : (rawFrame01Block1390.size==256)=true := by decide +kernel
theorem rawFrame01Block1390_boundary_checked : decide (rawFrame01Block1389[rawFrame01Block1389.size-1]!.singletonWord < rawFrame01Block1390[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1390_checked

theorem rawFrame01Block1391_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1391=true := by decide +kernel
theorem rawFrame01Block1391_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1391=true := adjacent_block_sound 1 (by decide) rawFrame01Block1391 rawFrame01Block1391_adjacent_checked
theorem rawFrame01Block1391_size_checked : (rawFrame01Block1391.size==256)=true := by decide +kernel
theorem rawFrame01Block1391_boundary_checked : decide (rawFrame01Block1390[rawFrame01Block1390.size-1]!.singletonWord < rawFrame01Block1391[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1391_checked

theorem rawFrame01Block1392_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1392=true := by decide +kernel
theorem rawFrame01Block1392_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1392=true := adjacent_block_sound 1 (by decide) rawFrame01Block1392 rawFrame01Block1392_adjacent_checked
theorem rawFrame01Block1392_size_checked : (rawFrame01Block1392.size==256)=true := by decide +kernel
theorem rawFrame01Block1392_boundary_checked : decide (rawFrame01Block1391[rawFrame01Block1391.size-1]!.singletonWord < rawFrame01Block1392[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1392_checked

theorem rawFrame01Block1393_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1393=true := by decide +kernel
theorem rawFrame01Block1393_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1393=true := adjacent_block_sound 1 (by decide) rawFrame01Block1393 rawFrame01Block1393_adjacent_checked
theorem rawFrame01Block1393_size_checked : (rawFrame01Block1393.size==256)=true := by decide +kernel
theorem rawFrame01Block1393_boundary_checked : decide (rawFrame01Block1392[rawFrame01Block1392.size-1]!.singletonWord < rawFrame01Block1393[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1393_checked

theorem rawFrame01Block1394_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1394=true := by decide +kernel
theorem rawFrame01Block1394_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1394=true := adjacent_block_sound 1 (by decide) rawFrame01Block1394 rawFrame01Block1394_adjacent_checked
theorem rawFrame01Block1394_size_checked : (rawFrame01Block1394.size==256)=true := by decide +kernel
theorem rawFrame01Block1394_boundary_checked : decide (rawFrame01Block1393[rawFrame01Block1393.size-1]!.singletonWord < rawFrame01Block1394[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1394_checked

theorem rawFrame01Block1395_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1395=true := by decide +kernel
theorem rawFrame01Block1395_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1395=true := adjacent_block_sound 1 (by decide) rawFrame01Block1395 rawFrame01Block1395_adjacent_checked
theorem rawFrame01Block1395_size_checked : (rawFrame01Block1395.size==256)=true := by decide +kernel
theorem rawFrame01Block1395_boundary_checked : decide (rawFrame01Block1394[rawFrame01Block1394.size-1]!.singletonWord < rawFrame01Block1395[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1395_checked

theorem rawFrame01Block1396_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1396=true := by decide +kernel
theorem rawFrame01Block1396_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1396=true := adjacent_block_sound 1 (by decide) rawFrame01Block1396 rawFrame01Block1396_adjacent_checked
theorem rawFrame01Block1396_size_checked : (rawFrame01Block1396.size==256)=true := by decide +kernel
theorem rawFrame01Block1396_boundary_checked : decide (rawFrame01Block1395[rawFrame01Block1395.size-1]!.singletonWord < rawFrame01Block1396[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1396_checked

theorem rawFrame01Block1397_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1397=true := by decide +kernel
theorem rawFrame01Block1397_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1397=true := adjacent_block_sound 1 (by decide) rawFrame01Block1397 rawFrame01Block1397_adjacent_checked
theorem rawFrame01Block1397_size_checked : (rawFrame01Block1397.size==256)=true := by decide +kernel
theorem rawFrame01Block1397_boundary_checked : decide (rawFrame01Block1396[rawFrame01Block1396.size-1]!.singletonWord < rawFrame01Block1397[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1397_checked

theorem rawFrame01Block1398_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1398=true := by decide +kernel
theorem rawFrame01Block1398_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1398=true := adjacent_block_sound 1 (by decide) rawFrame01Block1398 rawFrame01Block1398_adjacent_checked
theorem rawFrame01Block1398_size_checked : (rawFrame01Block1398.size==256)=true := by decide +kernel
theorem rawFrame01Block1398_boundary_checked : decide (rawFrame01Block1397[rawFrame01Block1397.size-1]!.singletonWord < rawFrame01Block1398[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1398_checked

theorem rawFrame01Block1399_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1399=true := by decide +kernel
theorem rawFrame01Block1399_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1399=true := adjacent_block_sound 1 (by decide) rawFrame01Block1399 rawFrame01Block1399_adjacent_checked
theorem rawFrame01Block1399_size_checked : (rawFrame01Block1399.size==256)=true := by decide +kernel
theorem rawFrame01Block1399_boundary_checked : decide (rawFrame01Block1398[rawFrame01Block1398.size-1]!.singletonWord < rawFrame01Block1399[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1399_checked

theorem rawFrame01Block1400_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1400=true := by decide +kernel
theorem rawFrame01Block1400_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1400=true := adjacent_block_sound 1 (by decide) rawFrame01Block1400 rawFrame01Block1400_adjacent_checked
theorem rawFrame01Block1400_size_checked : (rawFrame01Block1400.size==256)=true := by decide +kernel
theorem rawFrame01Block1400_boundary_checked : decide (rawFrame01Block1399[rawFrame01Block1399.size-1]!.singletonWord < rawFrame01Block1400[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1400_checked

theorem rawFrame01Block1401_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1401=true := by decide +kernel
theorem rawFrame01Block1401_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1401=true := adjacent_block_sound 1 (by decide) rawFrame01Block1401 rawFrame01Block1401_adjacent_checked
theorem rawFrame01Block1401_size_checked : (rawFrame01Block1401.size==256)=true := by decide +kernel
theorem rawFrame01Block1401_boundary_checked : decide (rawFrame01Block1400[rawFrame01Block1400.size-1]!.singletonWord < rawFrame01Block1401[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1401_checked

theorem rawFrame01Block1402_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1402=true := by decide +kernel
theorem rawFrame01Block1402_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1402=true := adjacent_block_sound 1 (by decide) rawFrame01Block1402 rawFrame01Block1402_adjacent_checked
theorem rawFrame01Block1402_size_checked : (rawFrame01Block1402.size==256)=true := by decide +kernel
theorem rawFrame01Block1402_boundary_checked : decide (rawFrame01Block1401[rawFrame01Block1401.size-1]!.singletonWord < rawFrame01Block1402[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1402_checked

theorem rawFrame01Block1403_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1403=true := by decide +kernel
theorem rawFrame01Block1403_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1403=true := adjacent_block_sound 1 (by decide) rawFrame01Block1403 rawFrame01Block1403_adjacent_checked
theorem rawFrame01Block1403_size_checked : (rawFrame01Block1403.size==256)=true := by decide +kernel
theorem rawFrame01Block1403_boundary_checked : decide (rawFrame01Block1402[rawFrame01Block1402.size-1]!.singletonWord < rawFrame01Block1403[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1403_checked

theorem rawFrame01Block1404_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1404=true := by decide +kernel
theorem rawFrame01Block1404_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1404=true := adjacent_block_sound 1 (by decide) rawFrame01Block1404 rawFrame01Block1404_adjacent_checked
theorem rawFrame01Block1404_size_checked : (rawFrame01Block1404.size==256)=true := by decide +kernel
theorem rawFrame01Block1404_boundary_checked : decide (rawFrame01Block1403[rawFrame01Block1403.size-1]!.singletonWord < rawFrame01Block1404[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1404_checked

theorem rawFrame01Block1405_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1405=true := by decide +kernel
theorem rawFrame01Block1405_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1405=true := adjacent_block_sound 1 (by decide) rawFrame01Block1405 rawFrame01Block1405_adjacent_checked
theorem rawFrame01Block1405_size_checked : (rawFrame01Block1405.size==256)=true := by decide +kernel
theorem rawFrame01Block1405_boundary_checked : decide (rawFrame01Block1404[rawFrame01Block1404.size-1]!.singletonWord < rawFrame01Block1405[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1405_checked

theorem rawFrame01Block1406_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1406=true := by decide +kernel
theorem rawFrame01Block1406_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1406=true := adjacent_block_sound 1 (by decide) rawFrame01Block1406 rawFrame01Block1406_adjacent_checked
theorem rawFrame01Block1406_size_checked : (rawFrame01Block1406.size==256)=true := by decide +kernel
theorem rawFrame01Block1406_boundary_checked : decide (rawFrame01Block1405[rawFrame01Block1405.size-1]!.singletonWord < rawFrame01Block1406[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1406_checked

theorem rawFrame01Block1407_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1407=true := by decide +kernel
theorem rawFrame01Block1407_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1407=true := adjacent_block_sound 1 (by decide) rawFrame01Block1407 rawFrame01Block1407_adjacent_checked
theorem rawFrame01Block1407_size_checked : (rawFrame01Block1407.size==256)=true := by decide +kernel
theorem rawFrame01Block1407_boundary_checked : decide (rawFrame01Block1406[rawFrame01Block1406.size-1]!.singletonWord < rawFrame01Block1407[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1407_checked

end TanukiP62.RawSyndromeCover.CertificateData
