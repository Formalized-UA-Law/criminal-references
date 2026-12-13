import CriminalReferences.Basic

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace CriminalReferences.Generated

open CriminalReferences

/- Corpus commit `736055ecb1cecf8a1a739a04ae59545ebcbd44fd`. -/

/-- Every link of the text to an anchor of the same text. `named`: the article the words of
the link name (its code; 0 if they name none). `anchorAt`: the article the anchor stands
in. `partNamed`, `partAt`: the part the words name and the part the anchor stands in. -/
def references : List Ref := [
  { line := 495, source := 80000, kind := .article, named := 4370000, state := .inForce, anchorAt := 4370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 495, source := 80000, kind := .bareArticle, named := 4420000, state := .inForce, anchorAt := 4420000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 495, source := 80000, kind := .bareArticle, named := 4420100, state := .inForce, anchorAt := 4420100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 495, source := 80000, kind := .part, named := 0, state := .none, anchorAt := 80000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 498, source := 80000, kind := .article, named := 3680000, state := .inForce, anchorAt := 3680000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 498, source := 80000, kind := .bareArticle, named := 3680300, state := .inForce, anchorAt := 3680300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 498, source := 80000, kind := .bareArticle, named := 3680400, state := .inForce, anchorAt := 3680400, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 498, source := 80000, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 498, source := 80000, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 582, source := 130000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 597, source := 140000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 621, source := 160000, kind := .article, named := 140000, state := .inForce, anchorAt := 140000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 621, source := 160000, kind := .bareArticle, named := 150000, state := .inForce, anchorAt := 150000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 1150000, state := .inForce, anchorAt := 1150000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 1120000, state := .inForce, anchorAt := 1120000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 705, source := 220000, kind := .bareArticle, named := 3480000, state := .inForce, anchorAt := 3480000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 705, source := 220000, kind := .bareArticle, named := 3790000, state := .inForce, anchorAt := 3790000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 705, source := 220000, kind := .bareArticle, named := 4000000, state := .inForce, anchorAt := 4000000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 705, source := 220000, kind := .bareArticle, named := 4430000, state := .inForce, anchorAt := 4430000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 705, source := 220000, kind := .article, named := 1210000, state := .inForce, anchorAt := 1210000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 3450000, state := .inForce, anchorAt := 3450000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3460000, state := .inForce, anchorAt := 3460000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3500000, state := .inForce, anchorAt := 3500000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3770000, state := .inForce, anchorAt := 3770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3980000, state := .inForce, anchorAt := 3980000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 2990000, state := .inForce, anchorAt := 2990000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 1220000, state := .inForce, anchorAt := 1220000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 3450000, state := .inForce, anchorAt := 3450000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3460000, state := .inForce, anchorAt := 3460000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3500000, state := .inForce, anchorAt := 3500000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3770000, state := .inForce, anchorAt := 3770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3980000, state := .inForce, anchorAt := 3980000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 1130000, state := .inForce, anchorAt := 1130000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 2570000, state := .inForce, anchorAt := 2570000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 705, source := 220000, kind := .article, named := 2580000, state := .inForce, anchorAt := 2580000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 1470000, state := .inForce, anchorAt := 1470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3490000, state := .inForce, anchorAt := 3490000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 705, source := 220000, kind := .article, named := 1520000, state := .inForce, anchorAt := 1520000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 1530000, state := .inForce, anchorAt := 1530000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3080000, state := .inForce, anchorAt := 3080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 1860000, state := .inForce, anchorAt := 1860000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3080000, state := .inForce, anchorAt := 3080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 1870000, state := .inForce, anchorAt := 1870000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3080000, state := .inForce, anchorAt := 3080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 1890000, state := .inForce, anchorAt := 1890000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3080000, state := .inForce, anchorAt := 3080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 1940000, state := .inForce, anchorAt := 1940000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3470000, state := .inForce, anchorAt := 3470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3520000, state := .inForce, anchorAt := 3520000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .bareArticle, named := 3780000, state := .inForce, anchorAt := 3780000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .part, named := 0, state := .none, anchorAt := 3990000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 705, source := 220000, kind := .article, named := 3990000, state := .inForce, anchorAt := 3990000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 705, source := 220000, kind := .article, named := 2770000, state := .inForce, anchorAt := 2770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .article, named := 2780000, state := .inForce, anchorAt := 2780000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 705, source := 220000, kind := .other, named := 0, state := .none, anchorAt := 2890000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 705, source := 220000, kind := .other, named := 0, state := .none, anchorAt := 2890000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 705, source := 220000, kind := .article, named := 2960000, state := .inForce, anchorAt := 2960000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 780, source := 270000, kind := .article, named := 1980000, state := .inForce, anchorAt := 1980000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 780, source := 270000, kind := .bareArticle, named := 3960000, state := .inForce, anchorAt := 3960000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 810, source := 290000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 813, source := 290000, kind := .article, named := 270000, state := .inForce, anchorAt := 270000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 843, source := 310000, kind := .article, named := 170000, state := .inForce, anchorAt := 170000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 858, source := 310100, kind := .article, named := 4370000, state := .inForce, anchorAt := 4370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 858, source := 310100, kind := .bareArticle, named := 4420000, state := .inForce, anchorAt := 4420000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 858, source := 310100, kind := .bareArticle, named := 4420100, state := .inForce, anchorAt := 4420100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 861, source := 310100, kind := .part, named := 0, state := .none, anchorAt := 310100, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 861, source := 310100, kind := .article, named := 4370000, state := .inForce, anchorAt := 4370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 861, source := 310100, kind := .bareArticle, named := 4420000, state := .inForce, anchorAt := 4420000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 861, source := 310100, kind := .bareArticle, named := 4420100, state := .inForce, anchorAt := 4420100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 864, source := 310100, kind := .part, named := 0, state := .none, anchorAt := 310100, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 864, source := 310100, kind := .other, named := 0, state := .none, anchorAt := 310100, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 864, source := 310100, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 873, source := 310100, kind := .part, named := 0, state := .none, anchorAt := 310100, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 873, source := 310100, kind := .point, named := 0, state := .none, anchorAt := 310100, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 894, source := 320000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 948, source := 360000, kind := .article, named := 1180000, state := .inForce, anchorAt := 1180000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 948, source := 360000, kind := .bareArticle, named := 1240000, state := .inForce, anchorAt := 1240000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 978, source := 380000, kind := .article, named := 1180000, state := .inForce, anchorAt := 1180000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 978, source := 380000, kind := .bareArticle, named := 1240000, state := .inForce, anchorAt := 1240000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 1005, source := 400000, kind := .article, named := 390000, state := .inForce, anchorAt := 390000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 1910000, state := .inForce, anchorAt := 1910000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 3080000, state := .inForce, anchorAt := 3080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 3120000, state := .inForce, anchorAt := 3120000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 3130000, state := .inForce, anchorAt := 3130000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 3200000, state := .inForce, anchorAt := 3200000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 3570000, state := .inForce, anchorAt := 3570000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 4100000, state := .inForce, anchorAt := 4100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 2100000, state := .inForce, anchorAt := 2100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 3540000, state := .inForce, anchorAt := 3540000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 3640000, state := .inForce, anchorAt := 3640000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 3640100, state := .inForce, anchorAt := 3640100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 3650200, state := .inForce, anchorAt := 3650200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1101, source := 450000, kind := .bareArticle, named := 3680000, state := .inForce, anchorAt := 3680000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1104, source := 450000, kind := .article, named := 3660200, state := .inForce, anchorAt := 3660200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1104, source := 450000, kind := .bareArticle, named := 3660300, state := .inForce, anchorAt := 3660300, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 1152, source := 490000, kind := .part, named := 0, state := .none, anchorAt := 490000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 1164, source := 490000, kind := .part, named := 0, state := .none, anchorAt := 490000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 1164, source := 490000, kind := .other, named := 0, state := .none, anchorAt := 490000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 1170, source := 490000, kind := .article, named := 1090000, state := .inForce, anchorAt := 1090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1170, source := 490000, kind := .part, named := 0, state := .none, anchorAt := 1270000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 1170, source := 490000, kind := .article, named := 4370000, state := .inForce, anchorAt := 4370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1170, source := 490000, kind := .bareArticle, named := 4420000, state := .inForce, anchorAt := 4420000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1170, source := 490000, kind := .bareArticle, named := 4420100, state := .inForce, anchorAt := 4420100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1173, source := 490000, kind := .article, named := 1510200, state := .inForce, anchorAt := 1510200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1173, source := 490000, kind := .bareArticle, named := 3010100, state := .inForce, anchorAt := 3010100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1260, source := 520000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1263, source := 520000, kind := .article, named := 3890000, state := .inForce, anchorAt := 3890000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1263, source := 520000, kind := .bareArticle, named := 3900000, state := .inForce, anchorAt := 3900000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1275, source := 530000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1278, source := 530000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1281, source := 530000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1326, source := 540100, kind := .article, named := 2580000, state := .inForce, anchorAt := 2580000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1326, source := 540100, kind := .bareArticle, named := 2600000, state := .inForce, anchorAt := 2600000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1326, source := 540100, kind := .bareArticle, named := 2610000, state := .inForce, anchorAt := 2610000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 1341, source := 550000, kind := .article, named := 1570000, state := .inForce, anchorAt := 1570000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1347, source := 550000, kind := .article, named := 1110100, state := .inForce, anchorAt := 1110100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1347, source := 550000, kind := .bareArticle, named := 1110200, state := .inForce, anchorAt := 1110200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1350, source := 550000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1353, source := 550000, kind := .article, named := 770000, state := .inForce, anchorAt := 770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1506, source := 630000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 1518, source := 640000, kind := .part, named := 0, state := .none, anchorAt := 680000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 1533, source := 650000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1533, source := 650000, kind := .part, named := 0, state := .none, anchorAt := 530000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 1536, source := 650000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 1545, source := 650000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1545, source := 650000, kind := .article, named := 690000, state := .inForce, anchorAt := 690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1545, source := 650000, kind := .bareArticle, named := 690200, state := .inForce, anchorAt := 690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1548, source := 650000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1548, source := 650000, kind := .article, named := 700000, state := .inForce, anchorAt := 700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1548, source := 650000, kind := .bareArticle, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1596, source := 660000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1611, source := 670000, kind := .other, named := 0, state := .none, anchorAt := 280000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 1611, source := 670000, kind := .other, named := 0, state := .none, anchorAt := 280000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1650, source := 670000, kind := .part, named := 0, state := .none, anchorAt := 670000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 1650, source := 670000, kind := .point, named := 0, state := .none, anchorAt := 670000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 1650, source := 670000, kind := .point, named := 0, state := .none, anchorAt := 670000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 1650, source := 670000, kind := .point, named := 0, state := .none, anchorAt := 670000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 1650, source := 670000, kind := .point, named := 0, state := .none, anchorAt := 670000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 1650, source := 670000, kind := .point, named := 0, state := .none, anchorAt := 670000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 1650, source := 670000, kind := .point, named := 0, state := .none, anchorAt := 670000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 1656, source := 670000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1665, source := 680000, kind := .article, named := 650000, state := .inForce, anchorAt := 650000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1674, source := 680000, kind := .bareArticle, named := 1100000, state := .inForce, anchorAt := 1100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1674, source := 680000, kind := .bareArticle, named := 1110000, state := .inForce, anchorAt := 1110000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1674, source := 680000, kind := .bareArticle, named := 1110100, state := .inForce, anchorAt := 1110100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1674, source := 680000, kind := .bareArticle, named := 1120000, state := .inForce, anchorAt := 1120000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 1674, source := 680000, kind := .bareArticle, named := 1130000, state := .inForce, anchorAt := 1130000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1674, source := 680000, kind := .article, named := 4370000, state := .inForce, anchorAt := 4370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1674, source := 680000, kind := .part, named := 0, state := .none, anchorAt := 4420000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 1674, source := 680000, kind := .article, named := 4420100, state := .inForce, anchorAt := 4420100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1674, source := 680000, kind := .bareArticle, named := 4430000, state := .inForce, anchorAt := 4430000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 1677, source := 680000, kind := .article, named := 650000, state := .inForce, anchorAt := 650000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1686, source := 690000, kind := .article, named := 4030000, state := .inForce, anchorAt := 4030000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1686, source := 690000, kind := .bareArticle, named := 4050000, state := .inForce, anchorAt := 4050000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1686, source := 690000, kind := .bareArticle, named := 4070000, state := .inForce, anchorAt := 4070000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1686, source := 690000, kind := .bareArticle, named := 4080000, state := .inForce, anchorAt := 4080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1686, source := 690000, kind := .bareArticle, named := 4290000, state := .inForce, anchorAt := 4290000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 1686, source := 690000, kind := .bareArticle, named := 4370000, state := .inForce, anchorAt := 4370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1686, source := 690000, kind := .bareArticle, named := 4420000, state := .inForce, anchorAt := 4420000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1686, source := 690000, kind := .bareArticle, named := 4420100, state := .inForce, anchorAt := 4420100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1686, source := 690000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1686, source := 690000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1686, source := 690000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 1686, source := 690000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1689, source := 690000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1698, source := 690100, kind := .part, named := 0, state := .none, anchorAt := 660000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 1698, source := 690100, kind := .point, named := 0, state := .none, anchorAt := 660000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 1698, source := 690100, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1707, source := 690200, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1710, source := 690200, kind := .article, named := 750000, state := .inForce, anchorAt := 750000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1722, source := 700000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 1728, source := 700000, kind := .article, named := 720000, state := .inForce, anchorAt := 720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1740, source := 710000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 1749, source := 710000, kind := .article, named := 700000, state := .inForce, anchorAt := 700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1812, source := 720000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 1815, source := 720000, kind := .part, named := 0, state := .none, anchorAt := 720000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 1839, source := 740000, kind := .part, named := 0, state := .none, anchorAt := 720000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 1845, source := 740000, kind := .article, named := 490000, state := .inForce, anchorAt := 490000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1854, source := 750000, kind := .article, named := 4030000, state := .inForce, anchorAt := 4030000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1854, source := 750000, kind := .bareArticle, named := 4050000, state := .inForce, anchorAt := 4050000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1854, source := 750000, kind := .bareArticle, named := 4070000, state := .inForce, anchorAt := 4070000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1854, source := 750000, kind := .bareArticle, named := 4080000, state := .inForce, anchorAt := 4080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1854, source := 750000, kind := .bareArticle, named := 4290000, state := .inForce, anchorAt := 4290000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 1854, source := 750000, kind := .part, named := 0, state := .none, anchorAt := 1270000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 1887, source := 760000, kind := .article, named := 910100, state := .inForce, anchorAt := 910100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1911, source := 760000, kind := .part, named := 0, state := .none, anchorAt := 760000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 1941, source := 780000, kind := .article, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1941, source := 780000, kind := .bareArticle, named := 720000, state := .inForce, anchorAt := 720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1953, source := 790000, kind := .article, named := 760000, state := .inForce, anchorAt := 760000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1965, source := 790000, kind := .article, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1965, source := 790000, kind := .bareArticle, named := 720000, state := .inForce, anchorAt := 720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2004, source := 800000, kind := .part, named := 0, state := .none, anchorAt := 1270000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 2004, source := 800000, kind := .article, named := 4370000, state := .inForce, anchorAt := 4370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2004, source := 800000, kind := .bareArticle, named := 4420000, state := .inForce, anchorAt := 4420000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2004, source := 800000, kind := .bareArticle, named := 4420100, state := .inForce, anchorAt := 4420100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2034, source := 810000, kind := .article, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2034, source := 810000, kind := .bareArticle, named := 720000, state := .inForce, anchorAt := 720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2046, source := 810100, kind := .article, named := 1520000, state := .inForce, anchorAt := 1520000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2046, source := 810100, kind := .bareArticle, named := 2580000, state := .inForce, anchorAt := 2580000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2046, source := 810100, kind := .part, named := 0, state := .none, anchorAt := 2860100, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 2046, source := 810100, kind := .article, named := 3480000, state := .inForce, anchorAt := 3480000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2046, source := 810100, kind := .part, named := 0, state := .none, anchorAt := 3680000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 2061, source := 810100, kind := .article, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2061, source := 810100, kind := .bareArticle, named := 720000, state := .inForce, anchorAt := 720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2070, source := 820000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 2094, source := 820000, kind := .article, named := 810000, state := .inForce, anchorAt := 810000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2097, source := 820000, kind := .article, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2097, source := 820000, kind := .bareArticle, named := 720000, state := .inForce, anchorAt := 720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2121, source := 830000, kind := .article, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2121, source := 830000, kind := .bareArticle, named := 720000, state := .inForce, anchorAt := 720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2130, source := 840000, kind := .article, named := 920000, state := .inForce, anchorAt := 920000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2139, source := 840000, kind := .article, named := 490000, state := .inForce, anchorAt := 490000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2139, source := 840000, kind := .bareArticle, named := 800000, state := .inForce, anchorAt := 800000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2139, source := 840000, kind := .part, named := 0, state := .none, anchorAt := 720000, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 2154, source := 840100, kind := .article, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2154, source := 840100, kind := .bareArticle, named := 720000, state := .inForce, anchorAt := 720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2181, source := 860000, kind := .part, named := 0, state := .none, anchorAt := 810000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 2196, source := 870000, kind := .part, named := 0, state := .none, anchorAt := 810000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 2229, source := 890000, kind := .article, named := 750000, state := .inForce, anchorAt := 750000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2232, source := 890000, kind := .article, named := 790000, state := .inForce, anchorAt := 790000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2286, source := 910000, kind := .article, named := 890000, state := .inForce, anchorAt := 890000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2289, source := 910000, kind := .article, named := 890000, state := .inForce, anchorAt := 890000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2292, source := 910000, kind := .article, named := 890000, state := .inForce, anchorAt := 890000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2349, source := 920000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 2448, source := 960100, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 2448, source := 960100, kind := .part, named := 0, state := .none, anchorAt := 1500000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .article, named := 1540000, state := .inForce, anchorAt := 1540000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2448, source := 960100, kind := .article, named := 1590100, state := .inForce, anchorAt := 1590100, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 2448, source := 960100, kind := .article, named := 1920000, state := .inForce, anchorAt := 1920000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2448, source := 960100, kind := .bareArticle, named := 2040000, state := .inForce, anchorAt := 2040000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 2090100, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 2100000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 2120000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 2120100, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 2220000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 2290000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 2390100, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 2390200, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .article, named := 2440000, state := .inForce, anchorAt := 2440000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 2480000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 2490000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .article, named := 3000000, state := .inForce, anchorAt := 3000000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 3010000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 3020000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 3100000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 3110000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 3130000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 3180000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 3190000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 3620000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .article, named := 3630000, state := .inForce, anchorAt := 3630000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 3630100, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 3640100, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2448, source := 960100, kind := .point, named := 0, state := .none, anchorAt := 3650200, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2502, source := 960200, kind := .part, named := 0, state := .none, anchorAt := 960200, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 2502, source := 960200, kind := .part, named := 0, state := .none, anchorAt := 960200, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 2508, source := 960200, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2508, source := 960200, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2508, source := 960200, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2508, source := 960200, kind := .part, named := 0, state := .none, anchorAt := 180000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 2523, source := 960200, kind := .part, named := 0, state := .none, anchorAt := 960200, anchorBody := true, partNamed := 0, partAt := 4, counted := false },
  { line := 2529, source := 960200, kind := .part, named := 0, state := .none, anchorAt := 960200, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2556, source := 960300, kind := .article, named := 2000000, state := .inForce, anchorAt := 2000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2556, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 2000100, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2556, source := 960300, kind := .other, named := 0, state := .none, anchorAt := 2000100, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 2556, source := 960300, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2556, source := 960300, kind := .bareArticle, named := 3060000, state := .inForce, anchorAt := 3060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2556, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 3680300, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 2556, source := 960300, kind := .article, named := 3680300, state := .inForce, anchorAt := 3680300, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 2556, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 3680400, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 2556, source := 960300, kind := .article, named := 3680400, state := .inForce, anchorAt := 3680400, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 2556, source := 960300, kind := .article, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2556, source := 960300, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2559, source := 960300, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2559, source := 960300, kind := .bareArticle, named := 3060000, state := .inForce, anchorAt := 3060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2559, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 3680300, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 2559, source := 960300, kind := .other, named := 0, state := .none, anchorAt := 3680300, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 2559, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 3680400, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 2559, source := 960300, kind := .other, named := 0, state := .none, anchorAt := 3680400, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 2559, source := 960300, kind := .article, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2559, source := 960300, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2562, source := 960300, kind := .article, named := 1110100, state := .inForce, anchorAt := 1110100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2562, source := 960300, kind := .bareArticle, named := 2580000, state := .inForce, anchorAt := 2580000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 1090000, state := .inForce, anchorAt := 1090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 1100000, state := .inForce, anchorAt := 1100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 1130000, state := .inForce, anchorAt := 1130000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 1140200, state := .inForce, anchorAt := 1140200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 1460000, state := .inForce, anchorAt := 1460000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 1470000, state := .inForce, anchorAt := 1470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .article, named := 1590100, state := .inForce, anchorAt := 1590100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 1600000, state := .inForce, anchorAt := 1600000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 2600000, state := .inForce, anchorAt := 2600000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 4360000, state := .inForce, anchorAt := 4360000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2565, source := 960300, kind := .bareArticle, named := 4370000, state := .inForce, anchorAt := 4370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 4420000, state := .inForce, anchorAt := 4420000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 4420100, state := .inForce, anchorAt := 4420100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 4440000, state := .inForce, anchorAt := 4440000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2565, source := 960300, kind := .bareArticle, named := 4470000, state := .inForce, anchorAt := 4470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2568, source := 960300, kind := .article, named := 2550000, state := .inForce, anchorAt := 2550000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2568, source := 960300, kind := .bareArticle, named := 3430000, state := .inForce, anchorAt := 3430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2568, source := 960300, kind := .bareArticle, named := 3450000, state := .inForce, anchorAt := 3450000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2568, source := 960300, kind := .bareArticle, named := 3470000, state := .inForce, anchorAt := 3470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2568, source := 960300, kind := .bareArticle, named := 3480000, state := .inForce, anchorAt := 3480000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2568, source := 960300, kind := .bareArticle, named := 3490000, state := .inForce, anchorAt := 3490000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2568, source := 960300, kind := .bareArticle, named := 3760000, state := .inForce, anchorAt := 3760000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2568, source := 960300, kind := .bareArticle, named := 3860000, state := .inForce, anchorAt := 3860000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2571, source := 960300, kind := .article, named := 1520000, state := .inForce, anchorAt := 1520000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2571, source := 960300, kind := .bareArticle, named := 3010100, state := .inForce, anchorAt := 3010100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2577, source := 960300, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2577, source := 960300, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2577, source := 960300, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2577, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 180000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 2580, source := 960300, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2580, source := 960300, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2580, source := 960300, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2580, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 180000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 2583, source := 960300, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2583, source := 960300, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2583, source := 960300, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2583, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 180000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 2586, source := 960300, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2586, source := 960300, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2586, source := 960300, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2586, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 180000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 2589, source := 960300, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2589, source := 960300, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2589, source := 960300, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .article, named := 1090000, state := .inForce, anchorAt := 1090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 1100000, state := .inForce, anchorAt := 1100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 1130000, state := .inForce, anchorAt := 1130000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 1140200, state := .inForce, anchorAt := 1140200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 1460000, state := .inForce, anchorAt := 1460000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 1470000, state := .inForce, anchorAt := 1470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 1520000, state := .inForce, anchorAt := 1520000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 1590100, state := .inForce, anchorAt := 1590100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 1600000, state := .inForce, anchorAt := 1600000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 2000000, state := .inForce, anchorAt := 2000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 2000100, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2595, source := 960300, kind := .other, named := 0, state := .none, anchorAt := 2000100, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 2550000, state := .inForce, anchorAt := 2550000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 2600000, state := .inForce, anchorAt := 2600000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 3010100, state := .inForce, anchorAt := 3010100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 3060000, state := .inForce, anchorAt := 3060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 3430000, state := .inForce, anchorAt := 3430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 3450000, state := .inForce, anchorAt := 3450000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 3470000, state := .inForce, anchorAt := 3470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 3480000, state := .inForce, anchorAt := 3480000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2595, source := 960300, kind := .bareArticle, named := 3490000, state := .inForce, anchorAt := 3490000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2595, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 3680300, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 2595, source := 960300, kind := .article, named := 3680300, state := .inForce, anchorAt := 3680300, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 2595, source := 960300, kind := .part, named := 0, state := .none, anchorAt := 3680400, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 2595, source := 960300, kind := .article, named := 3680400, state := .inForce, anchorAt := 3680400, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 2595, source := 960300, kind := .article, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 3760000, state := .inForce, anchorAt := 3760000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 3860000, state := .inForce, anchorAt := 3860000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2595, source := 960300, kind := .bareArticle, named := 4360000, state := .inForce, anchorAt := 4360000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2595, source := 960300, kind := .bareArticle, named := 4370000, state := .inForce, anchorAt := 4370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 4420000, state := .inForce, anchorAt := 4420000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 4420100, state := .inForce, anchorAt := 4420100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 4440000, state := .inForce, anchorAt := 4440000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2595, source := 960300, kind := .bareArticle, named := 4470000, state := .inForce, anchorAt := 4470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2604, source := 960400, kind := .part, named := 0, state := .none, anchorAt := 960300, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2604, source := 960400, kind := .point, named := 0, state := .none, anchorAt := 960300, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2607, source := 960400, kind := .part, named := 0, state := .none, anchorAt := 960300, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2610, source := 960400, kind := .part, named := 0, state := .none, anchorAt := 960300, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2616, source := 960400, kind := .part, named := 0, state := .none, anchorAt := 960300, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2616, source := 960400, kind := .part, named := 0, state := .none, anchorAt := 960300, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 2625, source := 960500, kind := .article, named := 960300, state := .inForce, anchorAt := 960300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2640, source := 960500, kind := .part, named := 0, state := .none, anchorAt := 960300, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2640, source := 960500, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2640, source := 960500, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2640, source := 960500, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2640, source := 960500, kind := .part, named := 0, state := .none, anchorAt := 180000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 2652, source := 960500, kind := .article, named := 960300, state := .inForce, anchorAt := 960300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2655, source := 960500, kind := .article, named := 960300, state := .inForce, anchorAt := 960300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2658, source := 960500, kind := .article, named := 960300, state := .inForce, anchorAt := 960300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2685, source := 960600, kind := .part, named := 0, state := .none, anchorAt := 960300, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2694, source := 960600, kind := .part, named := 0, state := .none, anchorAt := 960300, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2751, source := 960900, kind := .article, named := 1090000, state := .inForce, anchorAt := 1090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 1100000, state := .inForce, anchorAt := 1100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 1110100, state := .inForce, anchorAt := 1110100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 1130000, state := .inForce, anchorAt := 1130000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 1460000, state := .inForce, anchorAt := 1460000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 1470000, state := .inForce, anchorAt := 1470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 1520000, state := .inForce, anchorAt := 1520000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 1600000, state := .inForce, anchorAt := 1600000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 2000000, state := .inForce, anchorAt := 2000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .part, named := 0, state := .none, anchorAt := 2000100, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2751, source := 960900, kind := .other, named := 0, state := .none, anchorAt := 2000100, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 2550000, state := .inForce, anchorAt := 2550000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 2580000, state := .inForce, anchorAt := 2580000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 3010100, state := .inForce, anchorAt := 3010100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 2600000, state := .inForce, anchorAt := 2600000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 3060000, state := .inForce, anchorAt := 3060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 4360000, state := .inForce, anchorAt := 4360000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 2751, source := 960900, kind := .bareArticle, named := 4360100, state := .inForce, anchorAt := 4360100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 4370000, state := .inForce, anchorAt := 4370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 4420000, state := .inForce, anchorAt := 4420000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 4420100, state := .inForce, anchorAt := 4420100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 4440000, state := .inForce, anchorAt := 4440000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 960900, kind := .bareArticle, named := 4470000, state := .inForce, anchorAt := 4470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2763, source := 961000, kind := .part, named := 0, state := .none, anchorAt := 960300, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2763, source := 961000, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2763, source := 961000, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2763, source := 961000, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2763, source := 961000, kind := .part, named := 0, state := .none, anchorAt := 180000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 2835, source := 961001, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2835, source := 961001, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2835, source := 961001, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2835, source := 961001, kind := .part, named := 0, state := .none, anchorAt := 180000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 2838, source := 961001, kind := .part, named := 0, state := .none, anchorAt := 961001, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 2838, source := 961001, kind := .article, named := 2090000, state := .inForce, anchorAt := 2090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2838, source := 961001, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2838, source := 961001, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2838, source := 961001, kind := .part, named := 0, state := .none, anchorAt := 180000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 2913, source := 970000, kind := .part, named := 0, state := .none, anchorAt := 1050000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2916, source := 970000, kind := .part, named := 0, state := .none, anchorAt := 1050000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2916, source := 970000, kind := .other, named := 0, state := .none, anchorAt := 1080000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 2961, source := 990000, kind := .article, named := 1000000, state := .inForce, anchorAt := 1000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2961, source := 990000, kind := .bareArticle, named := 1030000, state := .inForce, anchorAt := 1030000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3024, source := 1030000, kind := .article, named := 650000, state := .inForce, anchorAt := 650000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3036, source := 1040000, kind := .article, named := 750000, state := .inForce, anchorAt := 750000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3087, source := 1060000, kind := .article, named := 490000, state := .inForce, anchorAt := 490000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3087, source := 1060000, kind := .bareArticle, named := 800000, state := .inForce, anchorAt := 800000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3147, source := 1070000, kind := .article, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3147, source := 1070000, kind := .bareArticle, named := 720000, state := .inForce, anchorAt := 720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3156, source := 1080000, kind := .article, named := 880000, state := .inForce, anchorAt := 880000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3174, source := 1080000, kind := .part, named := 0, state := .none, anchorAt := 910000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 3354, source := 1110100, kind := .part, named := 0, state := .none, anchorAt := 1110100, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 3357, source := 1110100, kind := .part, named := 0, state := .none, anchorAt := 1110100, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 3360, source := 1110100, kind := .part, named := 0, state := .none, anchorAt := 1110100, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 3363, source := 1110100, kind := .part, named := 0, state := .none, anchorAt := 1110100, anchorBody := true, partNamed := 8, partAt := 8, counted := false },
  { line := 3459, source := 1140200, kind := .part, named := 0, state := .none, anchorAt := 1140200, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 3459, source := 1140200, kind := .other, named := 0, state := .none, anchorAt := 1140200, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 3522, source := 1150000, kind := .article, named := 1160000, state := .inForce, anchorAt := 1160000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 3627, source := 1220000, kind := .article, named := 1210000, state := .inForce, anchorAt := 1210000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3729, source := 1270000, kind := .part, named := 0, state := .none, anchorAt := 1270000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 3729, source := 1270000, kind := .other, named := 0, state := .none, anchorAt := 1270000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 3735, source := 1270000, kind := .article, named := 1460100, state := .inForce, anchorAt := 1460100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3738, source := 1270000, kind := .article, named := 1460100, state := .inForce, anchorAt := 1460100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4191, source := 1490000, kind := .article, named := 1490000, state := .inForce, anchorAt := 1490000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4191, source := 1490000, kind := .bareArticle, named := 3030000, state := .inForce, anchorAt := 3030000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4233, source := 1500100, kind := .article, named := 1500000, state := .inForce, anchorAt := 1500000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4233, source := 1500100, kind := .bareArticle, named := 3030000, state := .inForce, anchorAt := 3030000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4233, source := 1500100, kind := .bareArticle, named := 3040000, state := .inForce, anchorAt := 3040000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4302, source := 1520000, kind := .article, named := 1530000, state := .inForce, anchorAt := 1530000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4314, source := 1520000, kind := .part, named := 0, state := .none, anchorAt := 1520000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 4320, source := 1520000, kind := .other, named := 0, state := .none, anchorAt := 1520000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4320, source := 1520000, kind := .other, named := 0, state := .none, anchorAt := 1520000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 4320, source := 1520000, kind := .other, named := 0, state := .none, anchorAt := 1520000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 4326, source := 1520000, kind := .part, named := 0, state := .none, anchorAt := 1520000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 4326, source := 1520000, kind := .part, named := 0, state := .none, anchorAt := 1530000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 4326, source := 1520000, kind := .other, named := 0, state := .none, anchorAt := 1530000, anchorBody := true, partNamed := 0, partAt := 5, counted := false },
  { line := 4326, source := 1520000, kind := .article, named := 1550000, state := .inForce, anchorAt := 1550000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4326, source := 1520000, kind := .part, named := 0, state := .none, anchorAt := 1560000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 4347, source := 1530000, kind := .article, named := 1520000, state := .inForce, anchorAt := 1520000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4347, source := 1530000, kind := .bareArticle, named := 1540000, state := .inForce, anchorAt := 1540000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4347, source := 1530000, kind := .bareArticle, named := 1550000, state := .inForce, anchorAt := 1550000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4371, source := 1530000, kind := .part, named := 0, state := .none, anchorAt := 1530000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 4371, source := 1530000, kind := .part, named := 0, state := .none, anchorAt := 1520000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 4371, source := 1530000, kind := .article, named := 1550000, state := .inForce, anchorAt := 1550000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4371, source := 1530000, kind := .part, named := 0, state := .none, anchorAt := 1560000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 4419, source := 1550000, kind := .article, named := 1550000, state := .inForce, anchorAt := 1550000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4419, source := 1550000, kind := .bareArticle, named := 1560000, state := .inForce, anchorAt := 1560000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4470, source := 1560100, kind := .article, named := 3010100, state := .inForce, anchorAt := 3010100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4578, source := 1580200, kind := .article, named := 1580300, state := .inForce, anchorAt := 1580300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4581, source := 1580200, kind := .article, named := 1580300, state := .inForce, anchorAt := 1580300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4785, source := 1640000, kind := .article, named := 1640000, state := .inForce, anchorAt := 1640000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4785, source := 1640000, kind := .bareArticle, named := 1650000, state := .inForce, anchorAt := 1650000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4989, source := 1760000, kind := .article, named := 1760000, state := .inForce, anchorAt := 1760000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4989, source := 1760000, kind := .bareArticle, named := 1770000, state := .inForce, anchorAt := 1770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5175, source := 1850000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5175, source := 1850000, kind := .bareArticle, named := 1860000, state := .inForce, anchorAt := 1860000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5175, source := 1850000, kind := .bareArticle, named := 1890000, state := .inForce, anchorAt := 1890000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5175, source := 1850000, kind := .article, named := 1870000, state := .inForce, anchorAt := 1870000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5175, source := 1850000, kind := .bareArticle, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5178, source := 1850000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5178, source := 1850000, kind := .bareArticle, named := 1860000, state := .inForce, anchorAt := 1860000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5178, source := 1850000, kind := .bareArticle, named := 1890000, state := .inForce, anchorAt := 1890000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5178, source := 1850000, kind := .bareArticle, named := 1900000, state := .inForce, anchorAt := 1900000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5181, source := 1850000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5181, source := 1850000, kind := .bareArticle, named := 1940000, state := .inForce, anchorAt := 1940000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5184, source := 1850000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5184, source := 1850000, kind := .bareArticle, named := 1890000, state := .inForce, anchorAt := 1890000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5184, source := 1850000, kind := .bareArticle, named := 1940000, state := .inForce, anchorAt := 1940000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5586, source := 2000000, kind := .part, named := 0, state := .none, anchorAt := 2000000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 5586, source := 2000000, kind := .other, named := 0, state := .none, anchorAt := 2000000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 5592, source := 2000000, kind := .article, named := 2000000, state := .inForce, anchorAt := 2000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5592, source := 2000000, kind := .bareArticle, named := 2000100, state := .inForce, anchorAt := 2000100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5595, source := 2000000, kind := .article, named := 2000000, state := .inForce, anchorAt := 2000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5595, source := 2000000, kind := .bareArticle, named := 2000100, state := .inForce, anchorAt := 2000100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5616, source := 2000100, kind := .part, named := 0, state := .none, anchorAt := 2000100, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 5616, source := 2000100, kind := .other, named := 0, state := .none, anchorAt := 2000100, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 5622, source := 2000100, kind := .part, named := 0, state := .none, anchorAt := 2000100, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 5643, source := 2010000, kind := .article, named := 2010000, state := .inForce, anchorAt := 2010000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5643, source := 2010000, kind := .bareArticle, named := 2010100, state := .inForce, anchorAt := 2010100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5643, source := 2010000, kind := .bareArticle, named := 2010300, state := .inForce, anchorAt := 2010300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5643, source := 2010000, kind := .bareArticle, named := 2010400, state := .inForce, anchorAt := 2010400, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5643, source := 2010000, kind := .bareArticle, named := 3050000, state := .inForce, anchorAt := 3050000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5646, source := 2010000, kind := .article, named := 2010000, state := .inForce, anchorAt := 2010000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5646, source := 2010000, kind := .bareArticle, named := 2010100, state := .inForce, anchorAt := 2010100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5646, source := 2010000, kind := .bareArticle, named := 2010300, state := .inForce, anchorAt := 2010300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5646, source := 2010000, kind := .bareArticle, named := 2010400, state := .inForce, anchorAt := 2010400, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5646, source := 2010000, kind := .bareArticle, named := 3050000, state := .inForce, anchorAt := 3050000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5649, source := 2010000, kind := .article, named := 2010000, state := .inForce, anchorAt := 2010000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5649, source := 2010000, kind := .bareArticle, named := 2010100, state := .inForce, anchorAt := 2010100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5649, source := 2010000, kind := .bareArticle, named := 2010300, state := .inForce, anchorAt := 2010300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5649, source := 2010000, kind := .bareArticle, named := 2010400, state := .inForce, anchorAt := 2010400, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5649, source := 2010000, kind := .article, named := 2010000, state := .inForce, anchorAt := 2010000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5649, source := 2010000, kind := .bareArticle, named := 2010100, state := .inForce, anchorAt := 2010100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5649, source := 2010000, kind := .bareArticle, named := 2010300, state := .inForce, anchorAt := 2010300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5649, source := 2010000, kind := .bareArticle, named := 2010400, state := .inForce, anchorAt := 2010400, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5649, source := 2010000, kind := .bareArticle, named := 3050000, state := .inForce, anchorAt := 3050000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5700, source := 2010200, kind := .part, named := 0, state := .none, anchorAt := 2010200, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 5700, source := 2010200, kind := .other, named := 0, state := .none, anchorAt := 2010200, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 5736, source := 2010300, kind := .part, named := 0, state := .none, anchorAt := 2010300, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 5736, source := 2010300, kind := .other, named := 0, state := .none, anchorAt := 2010300, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 5763, source := 2010400, kind := .part, named := 0, state := .none, anchorAt := 2010400, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 5763, source := 2010400, kind := .other, named := 0, state := .none, anchorAt := 2010400, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 5994, source := 2100000, kind := .article, named := 2100000, state := .inForce, anchorAt := 2100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5994, source := 2100000, kind := .bareArticle, named := 2110000, state := .inForce, anchorAt := 2110000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6048, source := 2120000, kind := .part, named := 0, state := .none, anchorAt := 2120000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6081, source := 2120100, kind := .part, named := 0, state := .none, anchorAt := 2120100, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6153, source := 2190000, kind := .article, named := 2190000, state := .inForce, anchorAt := 2190000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 6153, source := 2190000, kind := .bareArticle, named := 2220000, state := .inForce, anchorAt := 2220000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6267, source := 2220200, kind := .bareArticle, named := 2220200, state := .inForce, anchorAt := 2220200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6267, source := 2220200, kind := .bareArticle, named := 2320200, state := .inForce, anchorAt := 2320200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6270, source := 2220200, kind := .bareArticle, named := 2220200, state := .inForce, anchorAt := 2220200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6270, source := 2220200, kind := .bareArticle, named := 2320200, state := .inForce, anchorAt := 2320200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6273, source := 2220200, kind := .bareArticle, named := 2220200, state := .inForce, anchorAt := 2220200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6273, source := 2220200, kind := .bareArticle, named := 2320200, state := .inForce, anchorAt := 2320200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6276, source := 2220200, kind := .bareArticle, named := 2220200, state := .inForce, anchorAt := 2220200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6276, source := 2220200, kind := .bareArticle, named := 2320200, state := .inForce, anchorAt := 2320200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6324, source := 2240000, kind := .article, named := 2240000, state := .inForce, anchorAt := 2240000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6324, source := 2240000, kind := .article, named := 1990000, state := .inForce, anchorAt := 1990000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7011, source := 2550000, kind := .part, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 7011, source := 2550000, kind := .other, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 7023, source := 2550000, kind := .part, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 7023, source := 2550000, kind := .other, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 7023, source := 2550000, kind := .other, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 4, counted := false },
  { line := 7029, source := 2550000, kind := .part, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 7029, source := 2550000, kind := .other, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 7032, source := 2550000, kind := .article, named := 2550100, state := .inForce, anchorAt := 2550100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7032, source := 2550000, kind := .bareArticle, named := 2550300, state := .inForce, anchorAt := 2550300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7035, source := 2550000, kind := .article, named := 2550100, state := .inForce, anchorAt := 2550100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7035, source := 2550000, kind := .bareArticle, named := 2550300, state := .inForce, anchorAt := 2550300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7044, source := 2550100, kind := .part, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 7056, source := 2550100, kind := .part, named := 0, state := .none, anchorAt := 2550100, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 7056, source := 2550100, kind := .other, named := 0, state := .none, anchorAt := 2550100, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 7074, source := 2550200, kind := .part, named := 0, state := .none, anchorAt := 2550200, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 7119, source := 2550400, kind := .part, named := 0, state := .none, anchorAt := 2550400, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 7125, source := 2550400, kind := .part, named := 0, state := .none, anchorAt := 2550400, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 7125, source := 2550400, kind := .other, named := 0, state := .none, anchorAt := 2550400, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 7125, source := 2550400, kind := .other, named := 0, state := .none, anchorAt := 2550400, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 7125, source := 2550400, kind := .other, named := 0, state := .none, anchorAt := 2550400, anchorBody := true, partNamed := 0, partAt := 4, counted := false },
  { line := 7131, source := 2550400, kind := .part, named := 0, state := .none, anchorAt := 2550400, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 7131, source := 2550400, kind := .other, named := 0, state := .none, anchorAt := 2550400, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 7458, source := 2630000, kind := .part, named := 0, state := .none, anchorAt := 2630000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 7458, source := 2630000, kind := .other, named := 0, state := .none, anchorAt := 2630000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 7521, source := 2650000, kind := .article, named := 2650000, state := .inForce, anchorAt := 2650000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7521, source := 2650000, kind := .bareArticle, named := 2650100, state := .inForce, anchorAt := 2650100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8046, source := 2860000, kind := .article, named := 2860100, state := .inForce, anchorAt := 2860100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8046, source := 2860000, kind := .bareArticle, named := 2870000, state := .inForce, anchorAt := 2870000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 8046, source := 2860000, kind := .bareArticle, named := 2890000, state := .inForce, anchorAt := 2890000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8046, source := 2860000, kind := .bareArticle, named := 2900000, state := .inForce, anchorAt := 2900000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 8127, source := 2890000, kind := .part, named := 0, state := .none, anchorAt := 2890000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 8136, source := 2890000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8136, source := 2890000, kind := .bareArticle, named := 1860000, state := .inForce, anchorAt := 1860000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8136, source := 2890000, kind := .bareArticle, named := 1870000, state := .inForce, anchorAt := 1870000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8136, source := 2890000, kind := .bareArticle, named := 1890000, state := .inForce, anchorAt := 1890000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8136, source := 2890000, kind := .bareArticle, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8136, source := 2890000, kind := .bareArticle, named := 2900000, state := .inForce, anchorAt := 2900000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 8136, source := 2890000, kind := .bareArticle, named := 4100000, state := .inForce, anchorAt := 4100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8442, source := 3010000, kind := .article, named := 3010000, state := .inForce, anchorAt := 3010000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8442, source := 3010000, kind := .bareArticle, named := 3010100, state := .inForce, anchorAt := 3010100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8667, source := 3070000, kind := .article, named := 3080000, state := .inForce, anchorAt := 3080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8667, source := 3070000, kind := .bareArticle, named := 3120000, state := .inForce, anchorAt := 3120000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8667, source := 3070000, kind := .bareArticle, named := 3140000, state := .inForce, anchorAt := 3140000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8667, source := 3070000, kind := .bareArticle, named := 3150000, state := .inForce, anchorAt := 3150000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8667, source := 3070000, kind := .bareArticle, named := 3170000, state := .inForce, anchorAt := 3170000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8679, source := 3070000, kind := .part, named := 0, state := .none, anchorAt := 3090000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 8694, source := 3080000, kind := .article, named := 3060000, state := .inForce, anchorAt := 3060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8694, source := 3080000, kind := .bareArticle, named := 3070000, state := .inForce, anchorAt := 3070000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8694, source := 3080000, kind := .bareArticle, named := 3100000, state := .inForce, anchorAt := 3100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8694, source := 3080000, kind := .bareArticle, named := 3110000, state := .inForce, anchorAt := 3110000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8694, source := 3080000, kind := .bareArticle, named := 3120000, state := .inForce, anchorAt := 3120000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8694, source := 3080000, kind := .bareArticle, named := 3140000, state := .inForce, anchorAt := 3140000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8694, source := 3080000, kind := .bareArticle, named := 3170000, state := .inForce, anchorAt := 3170000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8745, source := 3100000, kind := .article, named := 3070000, state := .inForce, anchorAt := 3070000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8745, source := 3100000, kind := .bareArticle, named := 3090000, state := .inForce, anchorAt := 3090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8745, source := 3100000, kind := .bareArticle, named := 3110000, state := .inForce, anchorAt := 3110000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8745, source := 3100000, kind := .bareArticle, named := 3170000, state := .inForce, anchorAt := 3170000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8814, source := 3130000, kind := .article, named := 3060000, state := .inForce, anchorAt := 3060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8814, source := 3130000, kind := .bareArticle, named := 3120000, state := .inForce, anchorAt := 3120000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8814, source := 3130000, kind := .bareArticle, named := 3140000, state := .inForce, anchorAt := 3140000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8814, source := 3130000, kind := .bareArticle, named := 3150000, state := .inForce, anchorAt := 3150000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8814, source := 3130000, kind := .bareArticle, named := 3170000, state := .inForce, anchorAt := 3170000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8814, source := 3130000, kind := .bareArticle, named := 3180000, state := .inForce, anchorAt := 3180000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8838, source := 3140000, kind := .article, named := 3060000, state := .inForce, anchorAt := 3060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8838, source := 3140000, kind := .bareArticle, named := 3140000, state := .inForce, anchorAt := 3140000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8862, source := 3150000, kind := .article, named := 3070000, state := .inForce, anchorAt := 3070000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8862, source := 3150000, kind := .bareArticle, named := 3080000, state := .inForce, anchorAt := 3080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8862, source := 3150000, kind := .bareArticle, named := 3100000, state := .inForce, anchorAt := 3100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8862, source := 3150000, kind := .bareArticle, named := 3140000, state := .inForce, anchorAt := 3140000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8862, source := 3150000, kind := .bareArticle, named := 3170000, state := .inForce, anchorAt := 3170000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8880, source := 3160000, kind := .article, named := 3070000, state := .inForce, anchorAt := 3070000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8880, source := 3160000, kind := .bareArticle, named := 3100000, state := .inForce, anchorAt := 3100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8880, source := 3160000, kind := .bareArticle, named := 3140000, state := .inForce, anchorAt := 3140000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8880, source := 3160000, kind := .bareArticle, named := 3150000, state := .inForce, anchorAt := 3150000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8880, source := 3160000, kind := .bareArticle, named := 3170000, state := .inForce, anchorAt := 3170000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8880, source := 3160000, kind := .bareArticle, named := 3180000, state := .inForce, anchorAt := 3180000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8916, source := 3180000, kind := .article, named := 3060000, state := .inForce, anchorAt := 3060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9066, source := 3230000, kind := .article, named := 3140000, state := .inForce, anchorAt := 3140000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9066, source := 3230000, kind := .bareArticle, named := 3150000, state := .inForce, anchorAt := 3150000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9066, source := 3230000, kind := .bareArticle, named := 3170000, state := .inForce, anchorAt := 3170000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9066, source := 3230000, kind := .bareArticle, named := 3240000, state := .inForce, anchorAt := 3240000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 9561, source := 3450100, kind := .bareArticle, named := 1710000, state := .inForce, anchorAt := 1710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9561, source := 3450100, kind := .bareArticle, named := 3470100, state := .inForce, anchorAt := 3470100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9561, source := 3450100, kind := .bareArticle, named := 3480100, state := .inForce, anchorAt := 3480100, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 9807, source := 3540000, kind := .bareArticle, named := 3540000, state := .inForce, anchorAt := 3540000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9807, source := 3540000, kind := .bareArticle, named := 3680300, state := .inForce, anchorAt := 3680300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9807, source := 3540000, kind := .bareArticle, named := 3680400, state := .inForce, anchorAt := 3680400, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9807, source := 3540000, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9807, source := 3540000, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9807, source := 3540000, kind := .article, named := 180000, state := .inForce, anchorAt := 180000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9819, source := 3540000, kind := .article, named := 3540000, state := .inForce, anchorAt := 3540000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9819, source := 3540000, kind := .bareArticle, named := 3680000, state := .inForce, anchorAt := 3680000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9819, source := 3540000, kind := .bareArticle, named := 3680300, state := .inForce, anchorAt := 3680300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9819, source := 3540000, kind := .bareArticle, named := 3680400, state := .inForce, anchorAt := 3680400, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9819, source := 3540000, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9915, source := 3580000, kind := .article, named := 3570000, state := .inForce, anchorAt := 3570000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9915, source := 3580000, kind := .bareArticle, named := 3660000, state := .inForce, anchorAt := 3660000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9999, source := 3610000, kind := .part, named := 0, state := .none, anchorAt := 3610000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 9999, source := 3610000, kind := .other, named := 0, state := .none, anchorAt := 3610000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10005, source := 3610000, kind := .part, named := 0, state := .none, anchorAt := 3610000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 10005, source := 3610000, kind := .other, named := 0, state := .none, anchorAt := 3610000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10011, source := 3610000, kind := .part, named := 0, state := .none, anchorAt := 3610000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 10011, source := 3610000, kind := .other, named := 0, state := .none, anchorAt := 3610000, anchorBody := true, partNamed := 0, partAt := 4, counted := false },
  { line := 10017, source := 3610000, kind := .part, named := 0, state := .none, anchorAt := 3610000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10020, source := 3610000, kind := .article, named := 3610000, state := .inForce, anchorAt := 3610000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10149, source := 3640000, kind := .article, named := 3640000, state := .inForce, anchorAt := 3640000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10149, source := 3640000, kind := .bareArticle, named := 3680000, state := .inForce, anchorAt := 3680000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10149, source := 3640000, kind := .bareArticle, named := 3680500, state := .inForce, anchorAt := 3680500, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10149, source := 3640000, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10152, source := 3640000, kind := .bareArticle, named := 3640000, state := .inForce, anchorAt := 3640000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10152, source := 3640000, kind := .bareArticle, named := 3680000, state := .inForce, anchorAt := 3680000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10152, source := 3640000, kind := .bareArticle, named := 3680500, state := .inForce, anchorAt := 3680500, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10152, source := 3640000, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10158, source := 3640000, kind := .article, named := 3640000, state := .inForce, anchorAt := 3640000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10158, source := 3640000, kind := .bareArticle, named := 3640100, state := .inForce, anchorAt := 3640100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10158, source := 3640000, kind := .bareArticle, named := 3650000, state := .inForce, anchorAt := 3650000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10158, source := 3640000, kind := .bareArticle, named := 3650200, state := .inForce, anchorAt := 3650200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10158, source := 3640000, kind := .bareArticle, named := 3670000, state := .inForce, anchorAt := 3670000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10161, source := 3640000, kind := .article, named := 3640000, state := .inForce, anchorAt := 3640000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10182, source := 3640100, kind := .article, named := 3640000, state := .inForce, anchorAt := 3640000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10182, source := 3640100, kind := .bareArticle, named := 3640100, state := .inForce, anchorAt := 3640100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10182, source := 3640100, kind := .bareArticle, named := 3650200, state := .inForce, anchorAt := 3650200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10182, source := 3640100, kind := .bareArticle, named := 3680000, state := .inForce, anchorAt := 3680000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10182, source := 3640100, kind := .bareArticle, named := 3680300, state := .inForce, anchorAt := 3680300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10182, source := 3640100, kind := .bareArticle, named := 3680400, state := .inForce, anchorAt := 3680400, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10182, source := 3640100, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10182, source := 3640100, kind := .bareArticle, named := 3690200, state := .inForce, anchorAt := 3690200, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10182, source := 3640100, kind := .bareArticle, named := 3700000, state := .inForce, anchorAt := 3700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10299, source := 3660200, kind := .article, named := 3660300, state := .inForce, anchorAt := 3660300, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 10332, source := 3670000, kind := .part, named := 0, state := .none, anchorAt := 3670000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 10371, source := 3680000, kind := .bareArticle, named := 3680000, state := .inForce, anchorAt := 3680000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10371, source := 3680000, kind := .bareArticle, named := 3680500, state := .inForce, anchorAt := 3680500, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10371, source := 3680000, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10371, source := 3680000, kind := .bareArticle, named := 3820000, state := .inForce, anchorAt := 3820000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10371, source := 3680000, kind := .part, named := 0, state := .none, anchorAt := 3640000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10374, source := 3680000, kind := .article, named := 3680000, state := .inForce, anchorAt := 3680000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10374, source := 3680000, kind := .bareArticle, named := 3680500, state := .inForce, anchorAt := 3680500, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10374, source := 3680000, kind := .bareArticle, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10374, source := 3680000, kind := .bareArticle, named := 3820000, state := .inForce, anchorAt := 3820000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10548, source := 3690200, kind := .part, named := 0, state := .none, anchorAt := 180000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 10698, source := 3760000, kind := .article, named := 3760000, state := .inForce, anchorAt := 3760000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10698, source := 3760000, kind := .bareArticle, named := 3820000, state := .inForce, anchorAt := 3820000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10878, source := 3840000, kind := .article, named := 3840000, state := .inForce, anchorAt := 3840000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11034, source := 3900100, kind := .article, named := 910100, state := .inForce, anchorAt := 910100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11229, source := 4010000, kind := .article, named := 4020000, state := .inForce, anchorAt := 4020000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11229, source := 4010000, kind := .bareArticle, named := 4140000, state := .inForce, anchorAt := 4140000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11229, source := 4010000, kind := .bareArticle, named := 4220000, state := .inForce, anchorAt := 4220000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11229, source := 4010000, kind := .bareArticle, named := 4270000, state := .inForce, anchorAt := 4270000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 11229, source := 4010000, kind := .bareArticle, named := 4290000, state := .inForce, anchorAt := 4290000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 11229, source := 4010000, kind := .bareArticle, named := 4300000, state := .inForce, anchorAt := 4300000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 11229, source := 4010000, kind := .bareArticle, named := 4320000, state := .inForce, anchorAt := 4320000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 11235, source := 4010000, kind := .article, named := 440000, state := .inForce, anchorAt := 440000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11238, source := 4010000, kind := .article, named := 4070000, state := .inForce, anchorAt := 4070000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11238, source := 4010000, kind := .bareArticle, named := 4080000, state := .inForce, anchorAt := 4080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11634, source := 4160000, kind := .part, named := 0, state := .none, anchorAt := 4160000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 11640, source := 4160000, kind := .article, named := 4160000, state := .inForce, anchorAt := 4160000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11640, source := 4160000, kind := .bareArticle, named := 4170000, state := .inForce, anchorAt := 4170000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11643, source := 4160000, kind := .article, named := 4160000, state := .inForce, anchorAt := 4160000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11643, source := 4160000, kind := .bareArticle, named := 4170000, state := .inForce, anchorAt := 4170000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11820, source := 4250000, kind := .article, named := 4250000, state := .inForce, anchorAt := 4250000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11820, source := 4250000, kind := .bareArticle, named := 4260000, state := .inForce, anchorAt := 4260000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11820, source := 4250000, kind := .bareArticle, named := 4260100, state := .inForce, anchorAt := 4260100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12189, source := 4420000, kind := .part, named := 0, state := .none, anchorAt := 4420000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 12402, source := 0, kind := .part, named := 0, state := .none, anchorAt := 740000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 12420, source := 0, kind := .part, named := 0, state := .none, anchorAt := 3960000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 12429, source := 0, kind := .article, named := 120000, state := .inForce, anchorAt := 120000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 12429, source := 0, kind := .article, named := 1020000, state := .inForce, anchorAt := 1020000, anchorBody := false, partNamed := 2, partAt := 0, counted := false },
  { line := 12438, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12441, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12444, source := 0, kind := .part, named := 0, state := .none, anchorAt := 740000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 12444, source := 0, kind := .part, named := 0, state := .none, anchorAt := 550000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 12444, source := 0, kind := .other, named := 0, state := .none, anchorAt := 1000000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 12444, source := 0, kind := .other, named := 0, state := .none, anchorAt := 1000000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 12447, source := 0, kind := .article, named := 610000, state := .inForce, anchorAt := 610000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12456, source := 0, kind := .part, named := 0, state := .none, anchorAt := 740000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 12456, source := 0, kind := .article, named := 890000, state := .inForce, anchorAt := 890000, anchorBody := false, partNamed := 0, partAt := 0, counted := true },
  { line := 12456, source := 0, kind := .bareArticle, named := 900000, state := .inForce, anchorAt := 900000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12459, source := 0, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12459, source := 0, kind := .bareArticle, named := 1860000, state := .inForce, anchorAt := 1860000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12459, source := 0, kind := .bareArticle, named := 1870000, state := .inForce, anchorAt := 1870000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12459, source := 0, kind := .bareArticle, named := 1900000, state := .inForce, anchorAt := 1900000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12459, source := 0, kind := .bareArticle, named := 1910000, state := .inForce, anchorAt := 1910000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12471, source := 0, kind := .article, named := 700000, state := .inForce, anchorAt := 700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12471, source := 0, kind := .article, named := 1030000, state := .inForce, anchorAt := 1030000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 12474, source := 0, kind := .article, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12474, source := 0, kind := .article, named := 1030000, state := .inForce, anchorAt := 1030000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 12477, source := 0, kind := .article, named := 750000, state := .inForce, anchorAt := 750000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12480, source := 0, kind := .part, named := 0, state := .none, anchorAt := 1040000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 12483, source := 0, kind := .article, named := 780000, state := .inForce, anchorAt := 780000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12492, source := 0, kind := .article, named := 120000, state := .inForce, anchorAt := 120000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12501, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12501, source := 0, kind := .point, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12501, source := 0, kind := .point, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12501, source := 0, kind := .point, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12501, source := 0, kind := .point, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12501, source := 0, kind := .point, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12501, source := 0, kind := .point, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12516, source := 0, kind := .article, named := 720000, state := .inForce, anchorAt := 720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
]

/-- Every «частиною … цієї статті», «пунктом … частини … цієї статті», «пунктом … цієї
частини», and the same about another article («… статті N цього Кодексу», `other`), where
the article spoken of numbers its parts: does the part, or the point, exist. -/
def selfReferences : List SelfRef := [
  { line := 483, article := 70000, part := 1, point := false, other := false, found := true },
  { line := 495, article := 80000, part := 1, point := false, other := false, found := true },
  { line := 510, article := 90000, part := 1, point := false, other := false, found := true },
  { line := 861, article := 310100, part := 1, point := false, other := false, found := true },
  { line := 864, article := 310100, part := 1, point := false, other := false, found := true },
  { line := 864, article := 310100, part := 2, point := false, other := false, found := true },
  { line := 891, article := 320000, part := 1, point := false, other := false, found := true },
  { line := 1053, article := 430000, part := 1, point := false, other := false, found := true },
  { line := 1056, article := 430000, part := 2, point := false, other := false, found := true },
  { line := 1152, article := 490000, part := 1, point := true, other := false, found := true },
  { line := 1164, article := 490000, part := 1, point := false, other := false, found := true },
  { line := 1164, article := 490000, part := 2, point := false, other := false, found := true },
  { line := 1173, article := 490000, part := 1, point := false, other := false, found := true },
  { line := 1173, article := 490000, part := 2, point := false, other := false, found := true },
  { line := 1272, article := 530000, part := 2, point := false, other := false, found := true },
  { line := 1518, article := 640000, part := 4, point := false, other := true, found := true },
  { line := 1533, article := 650000, part := 2, point := false, other := true, found := true },
  { line := 1593, article := 660000, part := 1, point := false, other := false, found := true },
  { line := 1650, article := 670000, part := 1, point := false, other := false, found := true },
  { line := 1653, article := 670000, part := 1, point := false, other := false, found := true },
  { line := 1689, article := 690000, part := 1, point := false, other := false, found := true },
  { line := 1698, article := 690100, part := 1, point := false, other := true, found := true },
  { line := 1698, article := 690100, part := 1, point := true, other := true, found := true },
  { line := 1698, article := 690100, part := 1, point := true, other := true, found := true },
  { line := 1710, article := 690200, part := 1, point := false, other := false, found := true },
  { line := 1728, article := 700000, part := 1, point := false, other := false, found := true },
  { line := 1728, article := 700000, part := 3, point := false, other := false, found := true },
  { line := 1749, article := 710000, part := 2, point := false, other := false, found := true },
  { line := 1809, article := 720000, part := 1, point := false, other := false, found := true },
  { line := 1809, article := 720000, part := 1, point := false, other := false, found := true },
  { line := 1812, article := 720000, part := 1, point := false, other := false, found := true },
  { line := 1815, article := 720000, part := 1, point := false, other := false, found := true },
  { line := 1839, article := 740000, part := 1, point := false, other := true, found := true },
  { line := 1854, article := 750000, part := 3, point := false, other := true, found := true },
  { line := 1866, article := 750000, part := 1, point := false, other := false, found := true },
  { line := 1866, article := 750000, part := 2, point := false, other := false, found := true },
  { line := 1911, article := 760000, part := 3, point := false, other := false, found := true },
  { line := 1995, article := 800000, part := 1, point := false, other := false, found := true },
  { line := 1995, article := 800000, part := 1, point := true, other := false, found := true },
  { line := 1995, article := 800000, part := 1, point := true, other := false, found := true },
  { line := 1998, article := 800000, part := 1, point := false, other := false, found := true },
  { line := 1998, article := 800000, part := 3, point := false, other := false, found := true },
  { line := 2139, article := 840000, part := 1, point := false, other := false, found := true },
  { line := 2139, article := 840000, part := 2, point := false, other := false, found := true },
  { line := 2139, article := 840000, part := 5, point := false, other := true, found := true },
  { line := 2181, article := 860000, part := 3, point := false, other := true, found := true },
  { line := 2196, article := 870000, part := 3, point := false, other := true, found := true },
  { line := 2325, article := 910100, part := 1, point := false, other := false, found := true },
  { line := 2328, article := 910100, part := 1, point := false, other := false, found := true },
  { line := 2502, article := 960200, part := 1, point := false, other := false, found := true },
  { line := 2502, article := 960200, part := 1, point := false, other := false, found := true },
  { line := 2508, article := 960200, part := 4, point := false, other := true, found := true },
  { line := 2523, article := 960200, part := 4, point := true, other := false, found := true },
  { line := 2523, article := 960200, part := 4, point := true, other := false, found := true },
  { line := 2529, article := 960200, part := 1, point := false, other := false, found := true },
  { line := 2529, article := 960200, part := 1, point := true, other := false, found := true },
  { line := 2529, article := 960200, part := 1, point := true, other := false, found := true },
  { line := 2577, article := 960300, part := 4, point := false, other := true, found := true },
  { line := 2580, article := 960300, part := 4, point := false, other := true, found := true },
  { line := 2583, article := 960300, part := 4, point := false, other := true, found := true },
  { line := 2586, article := 960300, part := 4, point := false, other := true, found := true },
  { line := 2604, article := 960400, part := 1, point := false, other := true, found := true },
  { line := 2604, article := 960400, part := 1, point := true, other := true, found := true },
  { line := 2604, article := 960400, part := 1, point := true, other := true, found := true },
  { line := 2607, article := 960400, part := 2, point := false, other := true, found := true },
  { line := 2610, article := 960400, part := 1, point := false, other := true, found := true },
  { line := 2610, article := 960400, part := 1, point := true, other := true, found := true },
  { line := 2610, article := 960400, part := 1, point := true, other := true, found := true },
  { line := 2616, article := 960400, part := 1, point := false, other := false, found := true },
  { line := 2616, article := 960400, part := 2, point := false, other := false, found := true },
  { line := 2616, article := 960400, part := 2, point := false, other := true, found := true },
  { line := 2640, article := 960500, part := 2, point := false, other := true, found := true },
  { line := 2640, article := 960500, part := 4, point := false, other := true, found := true },
  { line := 2655, article := 960500, part := 1, point := false, other := false, found := true },
  { line := 2655, article := 960500, part := 2, point := false, other := false, found := true },
  { line := 2685, article := 960600, part := 2, point := false, other := true, found := true },
  { line := 2694, article := 960600, part := 2, point := false, other := true, found := true },
  { line := 2763, article := 961000, part := 2, point := false, other := true, found := true },
  { line := 2763, article := 961000, part := 4, point := false, other := true, found := true },
  { line := 2835, article := 961001, part := 4, point := false, other := true, found := true },
  { line := 2838, article := 961001, part := 1, point := false, other := false, found := true },
  { line := 2838, article := 961001, part := 1, point := true, other := false, found := true },
  { line := 2838, article := 961001, part := 4, point := false, other := true, found := true },
  { line := 2913, article := 970000, part := 2, point := false, other := true, found := true },
  { line := 2916, article := 970000, part := 2, point := false, other := true, found := true },
  { line := 2994, article := 1020000, part := 3, point := false, other := false, found := true },
  { line := 2994, article := 1020000, part := 3, point := true, other := false, found := true },
  { line := 3075, article := 1050000, part := 2, point := false, other := false, found := true },
  { line := 3075, article := 1050000, part := 2, point := false, other := false, found := true },
  { line := 3075, article := 1050000, part := 2, point := true, other := false, found := true },
  { line := 3075, article := 1050000, part := 2, point := true, other := false, found := true },
  { line := 3090, article := 1060000, part := 1, point := false, other := false, found := true },
  { line := 3105, article := 1060000, part := 1, point := false, other := false, found := true },
  { line := 3174, article := 1080000, part := 2, point := false, other := false, found := true },
  { line := 3174, article := 1080000, part := 1, point := false, other := true, found := true },
  { line := 3204, article := 1090000, part := 2, point := false, other := false, found := true },
  { line := 3228, article := 1100000, part := 1, point := false, other := false, found := true },
  { line := 3228, article := 1100000, part := 2, point := false, other := false, found := true },
  { line := 3255, article := 1100200, part := 1, point := false, other := false, found := true },
  { line := 3255, article := 1100200, part := 2, point := false, other := false, found := true },
  { line := 3261, article := 1100200, part := 1, point := false, other := false, found := true },
  { line := 3261, article := 1100200, part := 2, point := false, other := false, found := true },
  { line := 3348, article := 1110100, part := 5, point := false, other := false, found := true },
  { line := 3348, article := 1110100, part := 7, point := false, other := false, found := true },
  { line := 3354, article := 1110100, part := 1, point := false, other := false, found := true },
  { line := 3357, article := 1110100, part := 6, point := false, other := false, found := true },
  { line := 3360, article := 1110100, part := 6, point := false, other := false, found := true },
  { line := 3363, article := 1110100, part := 8, point := false, other := false, found := true },
  { line := 3420, article := 1140000, part := 1, point := false, other := false, found := true },
  { line := 3459, article := 1140200, part := 1, point := false, other := false, found := true },
  { line := 3459, article := 1140200, part := 2, point := false, other := false, found := true },
  { line := 3528, article := 1150000, part := 2, point := false, other := false, found := true },
  { line := 3528, article := 1150000, part := 2, point := true, other := false, found := true },
  { line := 3597, article := 1200000, part := 1, point := false, other := false, found := true },
  { line := 3597, article := 1200000, part := 2, point := false, other := false, found := true },
  { line := 3729, article := 1270000, part := 1, point := false, other := false, found := true },
  { line := 3729, article := 1270000, part := 2, point := false, other := false, found := true },
  { line := 3789, article := 1300000, part := 2, point := false, other := false, found := true },
  { line := 3840, article := 1330000, part := 1, point := false, other := false, found := true },
  { line := 3846, article := 1330000, part := 1, point := false, other := false, found := true },
  { line := 3846, article := 1330000, part := 2, point := false, other := false, found := true },
  { line := 3882, article := 1340000, part := 4, point := false, other := false, found := true },
  { line := 3906, article := 1350000, part := 1, point := false, other := false, found := true },
  { line := 3906, article := 1350000, part := 2, point := false, other := false, found := true },
  { line := 3927, article := 1360000, part := 1, point := false, other := false, found := true },
  { line := 3927, article := 1360000, part := 2, point := false, other := false, found := true },
  { line := 4017, article := 1420000, part := 1, point := false, other := false, found := true },
  { line := 4041, article := 1430000, part := 2, point := false, other := false, found := true },
  { line := 4071, article := 1440000, part := 1, point := false, other := false, found := true },
  { line := 4077, article := 1440000, part := 1, point := false, other := false, found := true },
  { line := 4077, article := 1440000, part := 2, point := false, other := false, found := true },
  { line := 4119, article := 1460000, part := 1, point := false, other := false, found := true },
  { line := 4119, article := 1460000, part := 2, point := false, other := false, found := true },
  { line := 4134, article := 1460100, part := 1, point := false, other := false, found := true },
  { line := 4134, article := 1460100, part := 1, point := false, other := false, found := true },
  { line := 4176, article := 1490000, part := 1, point := false, other := false, found := true },
  { line := 4182, article := 1490000, part := 1, point := false, other := false, found := true },
  { line := 4182, article := 1490000, part := 2, point := false, other := false, found := true },
  { line := 4215, article := 1500000, part := 1, point := false, other := false, found := true },
  { line := 4215, article := 1500000, part := 2, point := false, other := false, found := true },
  { line := 4239, article := 1500100, part := 1, point := false, other := false, found := true },
  { line := 4239, article := 1500100, part := 2, point := false, other := false, found := true },
  { line := 4314, article := 1520000, part := 1, point := false, other := false, found := true },
  { line := 4320, article := 1520000, part := 1, point := false, other := false, found := true },
  { line := 4320, article := 1520000, part := 2, point := false, other := false, found := true },
  { line := 4320, article := 1520000, part := 3, point := false, other := false, found := true },
  { line := 4326, article := 1520000, part := 4, point := false, other := false, found := true },
  { line := 4326, article := 1520000, part := 2, point := false, other := true, found := true },
  { line := 4359, article := 1530000, part := 1, point := false, other := false, found := true },
  { line := 4365, article := 1530000, part := 1, point := false, other := false, found := true },
  { line := 4365, article := 1530000, part := 2, point := false, other := false, found := true },
  { line := 4365, article := 1530000, part := 3, point := false, other := false, found := true },
  { line := 4365, article := 1530000, part := 4, point := false, other := false, found := true },
  { line := 4371, article := 1530000, part := 4, point := false, other := false, found := true },
  { line := 4371, article := 1530000, part := 2, point := false, other := true, found := true },
  { line := 4395, article := 1540000, part := 1, point := false, other := false, found := true },
  { line := 4395, article := 1540000, part := 2, point := false, other := false, found := true },
  { line := 4461, article := 1560100, part := 1, point := false, other := false, found := true },
  { line := 4461, article := 1560100, part := 2, point := false, other := false, found := true },
  { line := 4497, article := 1570000, part := 1, point := false, other := false, found := true },
  { line := 4497, article := 1570000, part := 2, point := false, other := false, found := true },
  { line := 4527, article := 1580000, part := 1, point := false, other := false, found := true },
  { line := 4551, article := 1580100, part := 1, point := false, other := false, found := true },
  { line := 4551, article := 1580100, part := 2, point := false, other := false, found := true },
  { line := 4557, article := 1580100, part := 2, point := false, other := false, found := true },
  { line := 4608, article := 1580300, part := 1, point := false, other := false, found := true },
  { line := 4608, article := 1580300, part := 2, point := false, other := false, found := true },
  { line := 4608, article := 1580300, part := 3, point := false, other := false, found := true },
  { line := 4614, article := 1580300, part := 1, point := false, other := false, found := true },
  { line := 4653, article := 1590100, part := 1, point := false, other := false, found := true },
  { line := 4653, article := 1590100, part := 2, point := false, other := false, found := true },
  { line := 4659, article := 1590100, part := 2, point := false, other := false, found := true },
  { line := 4692, article := 1600000, part := 2, point := false, other := false, found := true },
  { line := 4692, article := 1600000, part := 3, point := false, other := false, found := true },
  { line := 4722, article := 1610000, part := 1, point := false, other := false, found := true },
  { line := 4722, article := 1610000, part := 2, point := false, other := false, found := true },
  { line := 4890, article := 1710000, part := 2, point := false, other := false, found := true },
  { line := 4983, article := 1760000, part := 1, point := false, other := false, found := true },
  { line := 4983, article := 1760000, part := 2, point := false, other := false, found := true },
  { line := 5010, article := 1770000, part := 1, point := false, other := false, found := true },
  { line := 5010, article := 1770000, part := 2, point := false, other := false, found := true },
  { line := 5361, article := 1910000, part := 1, point := false, other := false, found := true },
  { line := 5361, article := 1910000, part := 2, point := false, other := false, found := true },
  { line := 5367, article := 1910000, part := 1, point := false, other := false, found := true },
  { line := 5367, article := 1910000, part := 2, point := false, other := false, found := true },
  { line := 5367, article := 1910000, part := 3, point := false, other := false, found := true },
  { line := 5373, article := 1910000, part := 1, point := false, other := false, found := true },
  { line := 5373, article := 1910000, part := 2, point := false, other := false, found := true },
  { line := 5373, article := 1910000, part := 3, point := false, other := false, found := true },
  { line := 5373, article := 1910000, part := 4, point := false, other := false, found := true },
  { line := 5448, article := 1940100, part := 1, point := false, other := false, found := true },
  { line := 5448, article := 1940100, part := 2, point := false, other := false, found := true },
  { line := 5508, article := 1970100, part := 1, point := false, other := false, found := true },
  { line := 5514, article := 1970100, part := 2, point := false, other := false, found := true },
  { line := 5514, article := 1970100, part := 3, point := false, other := false, found := true },
  { line := 5520, article := 1970100, part := 1, point := false, other := false, found := true },
  { line := 5559, article := 1990000, part := 1, point := false, other := false, found := true },
  { line := 5559, article := 1990000, part := 2, point := false, other := false, found := true },
  { line := 5586, article := 2000000, part := 1, point := false, other := false, found := true },
  { line := 5586, article := 2000000, part := 2, point := false, other := false, found := true },
  { line := 5616, article := 2000100, part := 1, point := false, other := false, found := true },
  { line := 5616, article := 2000100, part := 2, point := false, other := false, found := true },
  { line := 5622, article := 2000100, part := 1, point := false, other := false, found := true },
  { line := 5670, article := 2010100, part := 1, point := false, other := false, found := true },
  { line := 5670, article := 2010100, part := 2, point := false, other := false, found := true },
  { line := 5700, article := 2010200, part := 1, point := false, other := false, found := true },
  { line := 5700, article := 2010200, part := 2, point := false, other := false, found := true },
  { line := 5736, article := 2010300, part := 1, point := false, other := false, found := true },
  { line := 5736, article := 2010300, part := 2, point := false, other := false, found := true },
  { line := 5763, article := 2010400, part := 1, point := false, other := false, found := true },
  { line := 5763, article := 2010400, part := 2, point := false, other := false, found := true },
  { line := 5811, article := 2030200, part := 1, point := false, other := false, found := true },
  { line := 5835, article := 2040000, part := 1, point := false, other := false, found := true },
  { line := 5835, article := 2040000, part := 2, point := false, other := false, found := true },
  { line := 5934, article := 2090000, part := 1, point := false, other := false, found := true },
  { line := 5940, article := 2090000, part := 1, point := false, other := false, found := true },
  { line := 5940, article := 2090000, part := 2, point := false, other := false, found := true },
  { line := 6036, article := 2120000, part := 1, point := false, other := false, found := true },
  { line := 6036, article := 2120000, part := 2, point := false, other := false, found := true },
  { line := 6042, article := 2120000, part := 1, point := false, other := false, found := true },
  { line := 6042, article := 2120000, part := 2, point := false, other := false, found := true },
  { line := 6045, article := 2120000, part := 1, point := false, other := false, found := true },
  { line := 6045, article := 2120000, part := 3, point := false, other := false, found := true },
  { line := 6048, article := 2120000, part := 1, point := false, other := false, found := true },
  { line := 6048, article := 2120000, part := 3, point := false, other := false, found := true },
  { line := 6072, article := 2120100, part := 1, point := false, other := false, found := true },
  { line := 6072, article := 2120100, part := 2, point := false, other := false, found := true },
  { line := 6078, article := 2120100, part := 1, point := false, other := false, found := true },
  { line := 6078, article := 2120100, part := 2, point := false, other := false, found := true },
  { line := 6078, article := 2120100, part := 3, point := false, other := false, found := true },
  { line := 6081, article := 2120100, part := 1, point := false, other := false, found := true },
  { line := 6081, article := 2120100, part := 3, point := false, other := false, found := true },
  { line := 6099, article := 2130000, part := 1, point := false, other := false, found := true },
  { line := 6312, article := 2240000, part := 1, point := false, other := false, found := true },
  { line := 6318, article := 2240000, part := 1, point := false, other := false, found := true },
  { line := 6318, article := 2240000, part := 2, point := false, other := false, found := true },
  { line := 6372, article := 2290000, part := 1, point := false, other := false, found := true },
  { line := 6372, article := 2290000, part := 2, point := false, other := false, found := true },
  { line := 6429, article := 2320100, part := 1, point := false, other := false, found := true },
  { line := 6429, article := 2320100, part := 2, point := false, other := false, found := true },
  { line := 6435, article := 2320100, part := 1, point := false, other := false, found := true },
  { line := 6435, article := 2320100, part := 3, point := false, other := false, found := true },
  { line := 6489, article := 2320300, part := 1, point := false, other := false, found := true },
  { line := 6489, article := 2320300, part := 2, point := false, other := false, found := true },
  { line := 6495, article := 2320300, part := 1, point := false, other := false, found := true },
  { line := 6495, article := 2320300, part := 3, point := false, other := false, found := true },
  { line := 6513, article := 2330000, part := 1, point := false, other := false, found := true },
  { line := 6612, article := 2390100, part := 1, point := false, other := false, found := true },
  { line := 6612, article := 2390100, part := 2, point := false, other := false, found := true },
  { line := 6639, article := 2390200, part := 1, point := false, other := false, found := true },
  { line := 6639, article := 2390200, part := 2, point := false, other := false, found := true },
  { line := 6666, article := 2400000, part := 1, point := false, other := false, found := true },
  { line := 6666, article := 2400000, part := 2, point := false, other := false, found := true },
  { line := 6672, article := 2400000, part := 1, point := false, other := false, found := true },
  { line := 6672, article := 2400000, part := 2, point := false, other := false, found := true },
  { line := 6672, article := 2400000, part := 3, point := false, other := false, found := true },
  { line := 6699, article := 2400100, part := 1, point := false, other := false, found := true },
  { line := 6822, article := 2460000, part := 1, point := false, other := false, found := true },
  { line := 6945, article := 2530000, part := 1, point := false, other := false, found := true },
  { line := 6969, article := 2540000, part := 2, point := false, other := false, found := true },
  { line := 6975, article := 2540000, part := 2, point := false, other := false, found := true },
  { line := 6975, article := 2540000, part := 3, point := false, other := false, found := true },
  { line := 7011, article := 2550000, part := 1, point := false, other := false, found := true },
  { line := 7011, article := 2550000, part := 2, point := false, other := false, found := true },
  { line := 7023, article := 2550000, part := 1, point := false, other := false, found := true },
  { line := 7023, article := 2550000, part := 2, point := false, other := false, found := true },
  { line := 7023, article := 2550000, part := 4, point := false, other := false, found := true },
  { line := 7029, article := 2550000, part := 2, point := false, other := false, found := true },
  { line := 7029, article := 2550000, part := 3, point := false, other := false, found := true },
  { line := 7044, article := 2550100, part := 5, point := false, other := true, found := true },
  { line := 7056, article := 2550100, part := 1, point := false, other := false, found := true },
  { line := 7056, article := 2550100, part := 2, point := false, other := false, found := true },
  { line := 7074, article := 2550200, part := 1, point := false, other := false, found := true },
  { line := 7119, article := 2550400, part := 4, point := false, other := false, found := true },
  { line := 7125, article := 2550400, part := 1, point := false, other := false, found := true },
  { line := 7125, article := 2550400, part := 2, point := false, other := false, found := true },
  { line := 7125, article := 2550400, part := 3, point := false, other := false, found := true },
  { line := 7125, article := 2550400, part := 4, point := false, other := false, found := true },
  { line := 7131, article := 2550400, part := 2, point := false, other := false, found := true },
  { line := 7131, article := 2550400, part := 3, point := false, other := false, found := true },
  { line := 7185, article := 2580000, part := 1, point := false, other := false, found := true },
  { line := 7185, article := 2580000, part := 2, point := false, other := false, found := true },
  { line := 7197, article := 2580000, part := 1, point := false, other := false, found := true },
  { line := 7212, article := 2580100, part := 1, point := false, other := false, found := true },
  { line := 7248, article := 2580300, part := 1, point := false, other := false, found := true },
  { line := 7269, article := 2580400, part := 1, point := false, other := false, found := true },
  { line := 7272, article := 2580400, part := 1, point := false, other := false, found := true },
  { line := 7272, article := 2580400, part := 2, point := false, other := false, found := true },
  { line := 7299, article := 2580500, part := 1, point := false, other := false, found := true },
  { line := 7299, article := 2580500, part := 2, point := false, other := false, found := true },
  { line := 7332, article := 2580600, part := 1, point := false, other := false, found := true },
  { line := 7332, article := 2580600, part := 2, point := false, other := false, found := true },
  { line := 7338, article := 2580600, part := 1, point := false, other := false, found := true },
  { line := 7380, article := 2600000, part := 1, point := false, other := false, found := true },
  { line := 7380, article := 2600000, part := 2, point := false, other := false, found := true },
  { line := 7386, article := 2600000, part := 1, point := false, other := false, found := true },
  { line := 7386, article := 2600000, part := 2, point := false, other := false, found := true },
  { line := 7392, article := 2600000, part := 4, point := false, other := false, found := true },
  { line := 7398, article := 2600000, part := 1, point := false, other := false, found := true },
  { line := 7398, article := 2600000, part := 2, point := false, other := false, found := true },
  { line := 7431, article := 2620000, part := 1, point := false, other := false, found := true },
  { line := 7458, article := 2630000, part := 1, point := false, other := false, found := true },
  { line := 7458, article := 2630000, part := 2, point := false, other := false, found := true },
  { line := 7479, article := 2630100, part := 1, point := false, other := false, found := true },
  { line := 7479, article := 2630100, part := 2, point := false, other := false, found := true },
  { line := 7512, article := 2650000, part := 1, point := false, other := false, found := true },
  { line := 7512, article := 2650000, part := 2, point := false, other := false, found := true },
  { line := 7518, article := 2650000, part := 1, point := false, other := false, found := true },
  { line := 7542, article := 2650100, part := 1, point := false, other := false, found := true },
  { line := 7542, article := 2650100, part := 2, point := false, other := false, found := true },
  { line := 7593, article := 2670100, part := 1, point := false, other := false, found := true },
  { line := 7599, article := 2670100, part := 1, point := false, other := false, found := true },
  { line := 7599, article := 2670100, part := 1, point := false, other := false, found := true },
  { line := 7605, article := 2670100, part := 1, point := false, other := false, found := true },
  { line := 7605, article := 2670100, part := 2, point := false, other := false, found := true },
  { line := 7605, article := 2670100, part := 3, point := false, other := false, found := true },
  { line := 7686, article := 2700100, part := 1, point := false, other := false, found := true },
  { line := 7686, article := 2700100, part := 2, point := false, other := false, found := true },
  { line := 7824, article := 2760000, part := 1, point := false, other := false, found := true },
  { line := 7824, article := 2760000, part := 2, point := false, other := false, found := true },
  { line := 7860, article := 2770000, part := 1, point := false, other := false, found := true },
  { line := 7860, article := 2770000, part := 2, point := false, other := false, found := true },
  { line := 7884, article := 2780000, part := 1, point := false, other := false, found := true },
  { line := 7884, article := 2780000, part := 2, point := false, other := false, found := true },
  { line := 7905, article := 2790000, part := 1, point := false, other := false, found := true },
  { line := 7905, article := 2790000, part := 2, point := false, other := false, found := true },
  { line := 7929, article := 2800000, part := 1, point := false, other := false, found := true },
  { line := 7929, article := 2800000, part := 2, point := false, other := false, found := true },
  { line := 7953, article := 2810000, part := 1, point := false, other := false, found := true },
  { line := 7953, article := 2810000, part := 2, point := false, other := false, found := true },
  { line := 7977, article := 2820000, part := 1, point := false, other := false, found := true },
  { line := 7977, article := 2820000, part := 2, point := false, other := false, found := true },
  { line := 8040, article := 2860000, part := 1, point := false, other := false, found := true },
  { line := 8067, article := 2860100, part := 1, point := false, other := false, found := true },
  { line := 8073, article := 2860100, part := 1, point := false, other := false, found := true },
  { line := 8121, article := 2890000, part := 1, point := false, other := false, found := true },
  { line := 8121, article := 2890000, part := 2, point := false, other := false, found := true },
  { line := 8127, article := 2890000, part := 1, point := false, other := false, found := true },
  { line := 8136, article := 2890000, part := 2, point := false, other := false, found := true },
  { line := 8184, article := 2920000, part := 1, point := false, other := false, found := true },
  { line := 8184, article := 2920000, part := 2, point := false, other := false, found := true },
  { line := 8256, article := 2960000, part := 1, point := false, other := false, found := true },
  { line := 8256, article := 2960000, part := 2, point := false, other := false, found := true },
  { line := 8262, article := 2960000, part := 1, point := false, other := false, found := true },
  { line := 8262, article := 2960000, part := 2, point := false, other := false, found := true },
  { line := 8262, article := 2960000, part := 3, point := false, other := false, found := true },
  { line := 8286, article := 2970000, part := 1, point := false, other := false, found := true },
  { line := 8286, article := 2970000, part := 2, point := false, other := false, found := true },
  { line := 8292, article := 2970000, part := 1, point := false, other := false, found := true },
  { line := 8292, article := 2970000, part := 2, point := false, other := false, found := true },
  { line := 8292, article := 2970000, part := 3, point := false, other := false, found := true },
  { line := 8316, article := 2980000, part := 2, point := false, other := false, found := true },
  { line := 8322, article := 2980000, part := 2, point := false, other := false, found := true },
  { line := 8322, article := 2980000, part := 3, point := false, other := false, found := true },
  { line := 8328, article := 2980000, part := 2, point := false, other := false, found := true },
  { line := 8328, article := 2980000, part := 3, point := false, other := false, found := true },
  { line := 8352, article := 2980100, part := 1, point := false, other := false, found := true },
  { line := 8352, article := 2980100, part := 2, point := false, other := false, found := true },
  { line := 8376, article := 2990000, part := 1, point := false, other := false, found := true },
  { line := 8376, article := 2990000, part := 2, point := false, other := false, found := true },
  { line := 8382, article := 2990000, part := 1, point := false, other := false, found := true },
  { line := 8382, article := 2990000, part := 2, point := false, other := false, found := true },
  { line := 8382, article := 2990000, part := 3, point := false, other := false, found := true },
  { line := 8406, article := 3000000, part := 1, point := false, other := false, found := true },
  { line := 8406, article := 3000000, part := 2, point := false, other := false, found := true },
  { line := 8430, article := 3010000, part := 1, point := false, other := false, found := true },
  { line := 8430, article := 3010000, part := 2, point := false, other := false, found := true },
  { line := 8469, article := 3010100, part := 2, point := false, other := false, found := true },
  { line := 8469, article := 3010100, part := 3, point := false, other := false, found := true },
  { line := 8478, article := 3010100, part := 1, point := false, other := false, found := true },
  { line := 8508, article := 3010200, part := 3, point := false, other := false, found := true },
  { line := 8535, article := 3020000, part := 1, point := false, other := false, found := true },
  { line := 8535, article := 3020000, part := 2, point := false, other := false, found := true },
  { line := 8541, article := 3020000, part := 1, point := false, other := false, found := true },
  { line := 8541, article := 3020000, part := 2, point := false, other := false, found := true },
  { line := 8559, article := 3030000, part := 1, point := false, other := false, found := true },
  { line := 8565, article := 3030000, part := 1, point := false, other := false, found := true },
  { line := 8565, article := 3030000, part := 2, point := false, other := false, found := true },
  { line := 8571, article := 3030000, part := 1, point := false, other := false, found := true },
  { line := 8571, article := 3030000, part := 2, point := false, other := false, found := true },
  { line := 8571, article := 3030000, part := 3, point := false, other := false, found := true },
  { line := 8646, article := 3060000, part := 1, point := false, other := false, found := true },
  { line := 8673, article := 3070000, part := 1, point := false, other := false, found := true },
  { line := 8673, article := 3070000, part := 2, point := false, other := false, found := true },
  { line := 8679, article := 3070000, part := 1, point := false, other := false, found := true },
  { line := 8679, article := 3070000, part := 1, point := false, other := true, found := true },
  { line := 8700, article := 3080000, part := 1, point := false, other := false, found := true },
  { line := 8700, article := 3080000, part := 2, point := false, other := false, found := true },
  { line := 8724, article := 3090000, part := 1, point := false, other := false, found := true },
  { line := 8724, article := 3090000, part := 2, point := false, other := false, found := true },
  { line := 8730, article := 3090000, part := 1, point := false, other := false, found := true },
  { line := 8775, article := 3110000, part := 1, point := false, other := false, found := true },
  { line := 8796, article := 3120000, part := 1, point := false, other := false, found := true },
  { line := 8796, article := 3120000, part := 2, point := false, other := false, found := true },
  { line := 8820, article := 3130000, part := 1, point := false, other := false, found := true },
  { line := 8820, article := 3130000, part := 2, point := false, other := false, found := true },
  { line := 8844, article := 3140000, part := 1, point := false, other := false, found := true },
  { line := 8844, article := 3140000, part := 2, point := false, other := false, found := true },
  { line := 8976, article := 3210000, part := 1, point := false, other := false, found := true },
  { line := 8976, article := 3210000, part := 2, point := false, other := false, found := true },
  { line := 8982, article := 3210000, part := 1, point := false, other := false, found := true },
  { line := 8982, article := 3210000, part := 2, point := false, other := false, found := true },
  { line := 8988, article := 3210000, part := 1, point := false, other := false, found := true },
  { line := 9009, article := 3210100, part := 1, point := false, other := false, found := true },
  { line := 9009, article := 3210100, part := 2, point := false, other := false, found := true },
  { line := 9015, article := 3210100, part := 1, point := false, other := false, found := true },
  { line := 9036, article := 3210200, part := 1, point := false, other := false, found := true },
  { line := 9036, article := 3210200, part := 2, point := false, other := false, found := true },
  { line := 9072, article := 3230000, part := 1, point := false, other := false, found := true },
  { line := 9072, article := 3230000, part := 2, point := false, other := false, found := true },
  { line := 9078, article := 3230000, part := 1, point := false, other := false, found := true },
  { line := 9078, article := 3230000, part := 2, point := false, other := false, found := true },
  { line := 9078, article := 3230000, part := 3, point := false, other := false, found := true },
  { line := 9228, article := 3320000, part := 1, point := false, other := false, found := true },
  { line := 9228, article := 3320000, part := 2, point := false, other := false, found := true },
  { line := 9252, article := 3320100, part := 1, point := false, other := false, found := true },
  { line := 9252, article := 3320100, part := 2, point := false, other := false, found := true },
  { line := 9276, article := 3320200, part := 1, point := false, other := false, found := true },
  { line := 9276, article := 3320200, part := 2, point := false, other := false, found := true },
  { line := 9459, article := 3420000, part := 1, point := false, other := false, found := true },
  { line := 9459, article := 3420000, part := 2, point := false, other := false, found := true },
  { line := 9525, article := 3450000, part := 1, point := false, other := false, found := true },
  { line := 9525, article := 3450000, part := 2, point := false, other := false, found := true },
  { line := 9525, article := 3450000, part := 3, point := false, other := false, found := true },
  { line := 9555, article := 3450100, part := 1, point := false, other := false, found := true },
  { line := 9555, article := 3450100, part := 2, point := false, other := false, found := true },
  { line := 9555, article := 3450100, part := 3, point := false, other := false, found := true },
  { line := 9576, article := 3460000, part := 1, point := false, other := false, found := true },
  { line := 9582, article := 3460000, part := 1, point := false, other := false, found := true },
  { line := 9753, article := 3520000, part := 1, point := false, other := false, found := true },
  { line := 9801, article := 3540000, part := 3, point := false, other := false, found := true },
  { line := 9807, article := 3540000, part := 4, point := false, other := true, found := true },
  { line := 9903, article := 3580000, part := 1, point := false, other := false, found := true },
  { line := 9903, article := 3580000, part := 2, point := false, other := false, found := true },
  { line := 9936, article := 3590000, part := 1, point := false, other := false, found := true },
  { line := 9936, article := 3590000, part := 2, point := false, other := false, found := true },
  { line := 9960, article := 3600000, part := 1, point := false, other := false, found := true },
  { line := 9960, article := 3600000, part := 2, point := false, other := false, found := true },
  { line := 9999, article := 3610000, part := 1, point := false, other := false, found := true },
  { line := 9999, article := 3610000, part := 2, point := false, other := false, found := true },
  { line := 10005, article := 3610000, part := 1, point := false, other := false, found := true },
  { line := 10005, article := 3610000, part := 2, point := false, other := false, found := true },
  { line := 10011, article := 3610000, part := 3, point := false, other := false, found := true },
  { line := 10011, article := 3610000, part := 4, point := false, other := false, found := true },
  { line := 10017, article := 3610000, part := 1, point := false, other := false, found := true },
  { line := 10017, article := 3610000, part := 4, point := false, other := false, found := true },
  { line := 10083, article := 3620000, part := 1, point := false, other := false, found := true },
  { line := 10083, article := 3620000, part := 2, point := false, other := false, found := true },
  { line := 10209, article := 3650000, part := 1, point := false, other := false, found := true },
  { line := 10215, article := 3650000, part := 1, point := false, other := false, found := true },
  { line := 10215, article := 3650000, part := 2, point := false, other := false, found := true },
  { line := 10242, article := 3650200, part := 1, point := false, other := false, found := true },
  { line := 10242, article := 3650200, part := 2, point := false, other := false, found := true },
  { line := 10332, article := 3670000, part := 1, point := false, other := false, found := true },
  { line := 10350, article := 3680000, part := 1, point := false, other := false, found := true },
  { line := 10356, article := 3680000, part := 1, point := false, other := false, found := true },
  { line := 10356, article := 3680000, part := 2, point := false, other := false, found := true },
  { line := 10362, article := 3680000, part := 1, point := false, other := false, found := true },
  { line := 10362, article := 3680000, part := 2, point := false, other := false, found := true },
  { line := 10362, article := 3680000, part := 3, point := false, other := false, found := true },
  { line := 10416, article := 3680300, part := 3, point := false, other := false, found := true },
  { line := 10452, article := 3680400, part := 3, point := false, other := false, found := true },
  { line := 10500, article := 3690000, part := 1, point := false, other := false, found := true },
  { line := 10506, article := 3690000, part := 1, point := false, other := false, found := true },
  { line := 10506, article := 3690000, part := 2, point := false, other := false, found := true },
  { line := 10512, article := 3690000, part := 1, point := false, other := false, found := true },
  { line := 10512, article := 3690000, part := 2, point := false, other := false, found := true },
  { line := 10512, article := 3690000, part := 3, point := false, other := false, found := true },
  { line := 10548, article := 3690200, part := 4, point := false, other := true, found := true },
  { line := 10563, article := 3690300, part := 1, point := false, other := false, found := true },
  { line := 10620, article := 3710000, part := 1, point := false, other := false, found := true },
  { line := 10620, article := 3710000, part := 2, point := false, other := false, found := true },
  { line := 10719, article := 3760100, part := 1, point := false, other := false, found := true },
  { line := 10830, article := 3820000, part := 1, point := false, other := false, found := true },
  { line := 10830, article := 3820000, part := 2, point := false, other := false, found := true },
  { line := 10926, article := 3870000, part := 2, point := false, other := false, found := true },
  { line := 10944, article := 3880000, part := 1, point := false, other := false, found := true },
  { line := 11178, article := 3990000, part := 1, point := false, other := false, found := true },
  { line := 11178, article := 3990000, part := 2, point := false, other := false, found := true },
  { line := 11205, article := 4000100, part := 1, point := false, other := false, found := true },
  { line := 11280, article := 4030000, part := 1, point := false, other := true, found := true },
  { line := 11292, article := 4030000, part := 1, point := false, other := false, found := true },
  { line := 11316, article := 4040000, part := 1, point := false, other := false, found := true },
  { line := 11316, article := 4040000, part := 2, point := false, other := false, found := true },
  { line := 11322, article := 4040000, part := 1, point := false, other := false, found := true },
  { line := 11322, article := 4040000, part := 2, point := false, other := false, found := true },
  { line := 11328, article := 4040000, part := 2, point := false, other := false, found := true },
  { line := 11328, article := 4040000, part := 3, point := false, other := false, found := true },
  { line := 11328, article := 4040000, part := 4, point := false, other := false, found := true },
  { line := 11352, article := 4050000, part := 1, point := false, other := false, found := true },
  { line := 11352, article := 4050000, part := 2, point := false, other := false, found := true },
  { line := 11358, article := 4050000, part := 1, point := false, other := false, found := true },
  { line := 11358, article := 4050000, part := 2, point := false, other := false, found := true },
  { line := 11382, article := 4060000, part := 1, point := false, other := false, found := true },
  { line := 11382, article := 4060000, part := 2, point := false, other := false, found := true },
  { line := 11403, article := 4070000, part := 1, point := false, other := false, found := true },
  { line := 11403, article := 4070000, part := 2, point := false, other := false, found := true },
  { line := 11439, article := 4080000, part := 1, point := false, other := false, found := true },
  { line := 11439, article := 4080000, part := 2, point := false, other := false, found := true },
  { line := 11445, article := 4080000, part := 1, point := false, other := false, found := true },
  { line := 11445, article := 4080000, part := 2, point := false, other := false, found := true },
  { line := 11469, article := 4090000, part := 1, point := false, other := false, found := true },
  { line := 11469, article := 4090000, part := 2, point := false, other := false, found := true },
  { line := 11475, article := 4090000, part := 1, point := false, other := false, found := true },
  { line := 11475, article := 4090000, part := 2, point := false, other := false, found := true },
  { line := 11499, article := 4100000, part := 1, point := false, other := false, found := true },
  { line := 11499, article := 4100000, part := 2, point := false, other := false, found := true },
  { line := 11505, article := 4100000, part := 1, point := false, other := false, found := true },
  { line := 11505, article := 4100000, part := 2, point := false, other := false, found := true },
  { line := 11529, article := 4110000, part := 1, point := false, other := false, found := true },
  { line := 11529, article := 4110000, part := 2, point := false, other := false, found := true },
  { line := 11535, article := 4110000, part := 1, point := false, other := false, found := true },
  { line := 11535, article := 4110000, part := 2, point := false, other := false, found := true },
  { line := 11574, article := 4130000, part := 1, point := false, other := false, found := true },
  { line := 11598, article := 4140000, part := 1, point := false, other := false, found := true },
  { line := 11616, article := 4150000, part := 1, point := false, other := false, found := true },
  { line := 11634, article := 4160000, part := 1, point := false, other := false, found := true },
  { line := 11658, article := 4170000, part := 1, point := false, other := false, found := true },
  { line := 11676, article := 4180000, part := 1, point := false, other := false, found := true },
  { line := 11682, article := 4180000, part := 1, point := false, other := false, found := true },
  { line := 11706, article := 4190000, part := 1, point := false, other := false, found := true },
  { line := 11730, article := 4200000, part := 1, point := false, other := false, found := true },
  { line := 11754, article := 4210000, part := 1, point := false, other := false, found := true },
  { line := 11778, article := 4220000, part := 1, point := false, other := false, found := true },
  { line := 11778, article := 4220000, part := 2, point := false, other := false, found := true },
  { line := 11805, article := 4250000, part := 1, point := false, other := false, found := true },
  { line := 11805, article := 4250000, part := 2, point := false, other := false, found := true },
  { line := 11811, article := 4250000, part := 1, point := false, other := false, found := true },
  { line := 11811, article := 4250000, part := 2, point := false, other := false, found := true },
  { line := 11841, article := 4260000, part := 1, point := false, other := false, found := true },
  { line := 11841, article := 4260000, part := 2, point := false, other := false, found := true },
  { line := 11847, article := 4260000, part := 1, point := false, other := false, found := true },
  { line := 11847, article := 4260000, part := 2, point := false, other := false, found := true },
  { line := 11859, article := 4260100, part := 2, point := false, other := false, found := true },
  { line := 11871, article := 4260100, part := 2, point := false, other := false, found := true },
  { line := 11871, article := 4260100, part := 1, point := false, other := false, found := true },
  { line := 11871, article := 4260100, part := 2, point := false, other := false, found := true },
  { line := 11877, article := 4260100, part := 1, point := false, other := false, found := true },
  { line := 11877, article := 4260100, part := 2, point := false, other := false, found := true },
  { line := 11877, article := 4260100, part := 3, point := false, other := false, found := true },
  { line := 11883, article := 4260100, part := 1, point := false, other := false, found := true },
  { line := 11883, article := 4260100, part := 2, point := false, other := false, found := true },
  { line := 11883, article := 4260100, part := 3, point := false, other := false, found := true },
  { line := 11916, article := 4280000, part := 1, point := false, other := false, found := true },
  { line := 12087, article := 4360200, part := 1, point := false, other := false, found := true },
  { line := 12087, article := 4360200, part := 2, point := false, other := false, found := true },
  { line := 12189, article := 4420000, part := 1, point := false, other := false, found := true },
  { line := 12279, article := 4440000, part := 1, point := false, other := false, found := true },
  { line := 12330, article := 4470000, part := 1, point := false, other := false, found := true },
  { line := 12330, article := 4470000, part := 2, point := false, other := false, found := true },
  { line := 12342, article := 4470000, part := 4, point := false, other := false, found := true },
  { line := 12342, article := 4470000, part := 1, point := false, other := false, found := true },
  { line := 12342, article := 4470000, part := 3, point := false, other := false, found := true },
]

/-- Lines where a part has a second point with a number it already has. -/
def duplicatePoints : List Nat := []

/-- Line 1464: військовослужбовця / одного / шести. -/
def arrestDefinition : List Nat := [1, 6]
/-- Line 11214: xix. -/
def militaryChapterOpens : List Nat := [11214]
/-- Line 6267: тридцять тисяч. -/
def significantInNote2222 : List Nat := [30000]
/-- Line 6468: п'ятсот. -/
def significantInNote2322 : List Nat := [500]
/-- Line 2751: 436 1. -/
def liquidationNames : List Nat := [4360100]
/-- Line 2565: 436 / 437. -/
def groundsPointFour : List Nat := [4360000, 4370000]
/-- Line 6492: шістдесяти п'яти тисяч / сімдесяти п'яти тисяч. -/
def energyPartThreeFine : List Nat := [65000, 75000]
/-- Line 6498: шістдесяти тисяч / сімдесяти тисяч. -/
def energyPartFourFine : List Nat := [60000, 70000]
/-- Line 6861: однієї тисячі / трьох тисяч. -/
def huntingPartOneFine : List Nat := [1000, 3000]
/-- Line 6867: двохсот / чотирьохсот. -/
def huntingPartTwoFine : List Nat := [200, 400]
/-- Line 11751: трьох / п'яти. -/
def specialPeriodYears : List Nat := [3, 5]
/-- Line 11757: п'яти. -/
def martialLawYears : List Nat := [5]
/-- Line 6084: єдиного внеску на загальнообов'язкове державне соціальне страхування / три тисячі. -/
def contributionsLargeAmount : List Nat := [3000]
/-- Line 1170: 109 / 114 2. -/
def noLimitationForProsecution : List Nat := [1090000, 1140200]
/-- Line 2004: 6. -/
def noLimitationForSentence : List Nat := [80]
/-- Line 705: 112 / 348 / 379 / 400 / 443 / 147 / 349 / 194 / 347 / 352 / 378. -/
def youngOffendersArticles : List Nat := [348, 349, 347]
/-- Line 1284: нетяжкого злочину. -/
def pleaFineFirst : List Nat := [1]
/-- Line 1287: тяжкого злочину. -/
def pleaFineSecond : List Nat := [2]
/-- Line 1290: особливо тяжкого злочину. -/
def pleaFineThird : List Nat := [3]
/-- Line 1404: тяжкі та особливо тяжкі корисливі злочини / основ національної безпеки україни та громадської безпеки. -/
def confiscationRule : List Nat := [59]
/-- Line 12036: xx. -/
def chapterTwentyOpens : List Nat := [12036]
/-- Line 12060: п'яти / з конфіскацією майна. -/
def symbolsSanction : List Nat := [5]
/-- Line 9822: 354 / 368 / 368 3 / 368 4. -/
def extortionDefinedFor : List Nat := [3540000, 3680000, 3680300, 3680400]
/-- Line 10542: 3. -/
def influenceWithExtortion : List Nat := [3690200]
/-- Line 10149: 364 / 368 / 368 5 / 369. -/
def officialsDefinedFor : List Nat := [3680500]
/-- Line 10467: особою уповноваженою на виконання функцій держави або місцевого самоврядування. -/
def enrichmentSubject : List Nat := [3680500]
/-- Line 5712: гуманітарної допомоги благодійних пожертв або безоплатної допомоги / товарів безоплатної допомоги або грошової допомоги. -/
def aidNoteObjects : List Nat := [350, 1000]
/-- Line 4191: 149 / 303. -/
def vulnerableStateDefinedFor : List Nat := [1490000, 3030000]
/-- Line 7206: уразливого стану особи. -/
def vulnerableStateUsedIn : List Nat := [2580100]
/-- Line 5184: 185 / 187 / 189 / 191 / 194. -/
def especiallyLargeDefinedFor : List Nat := [185, 186, 187, 189, 190, 191, 194]
/-- Line 11172: особливо великих розмірах. -/
def especiallyLargeUsedIn : List Nat := [399]
/-- Line 12003: 1 / носіння в районі воєнних дій символіки червоного хреста червоного півмісяця червоного кристала особами які не мають на те права. -/
def emblemInPartOne : List Nat := [435]
/-- Line 12009: 2 / носіння в районі воєнних дій символіки червоного хреста червоного півмісяця червоного кристала особами які не мають на те права. -/
def emblemInPartTwo : List Nat := [435]
/-- Line 12006: пробаційним наглядом / двох. -/
def emblemPartOneSanction : List Nat := [2]
/-- Line 12012: позбавленням волі / двох. -/
def emblemPartTwoSanction : List Nat := [2]
/-- Line 9951: обмеженням волі на строк від одного до трьох років / обмеженням волі на той самий строк. -/
def restrictionNamedTwice : List Nat := [3, 2]
/-- Line 12429: другої / 102. -/
def finalProvisionRefersTo : List Nat := [102, 2]
/-- Line 9015: їх ввезення на територію україни вивезення з території україни транзит через її територію. -/
def releaseNamesActs : List Nat := [4]
/-- Line 8997: виготовлення придбання перевезення пересилання зберігання з метою збуту або збут. -/
def partOneNamesActs : List Nat := [1]
/-- Line 10473: підпункті ґ. -/
def authorisedPersonsFirst : List Nat := [3680500]
/-- Line 10548: підпункті а. -/
def authorisedPersonsSecond : List Nat := [3690200]
/-- Line 8280: пам'ятника спорудженого в пам'ять тих хто боровся проти нацизму в роки другої світової війни. -/
def monumentInPartTwo : List Nat := [297]
/-- Line 8286: пам'ятника спорудженого в пам'ять тих хто боровся проти нацизму в роки другої світової війни. -/
def monumentInPartThree : List Nat := [297]
/-- Line 8283: трьох / п'яти. -/
def monumentPartTwoYears : List Nat := [3, 5]
/-- Line 8289: чотирьох / семи. -/
def monumentPartThreeYears : List Nat := [4, 7]
/-- Line 7032: 255 1 / 255 3. -/
def influenceDefinedFor : List Nat := [2550000, 2550100, 2550300]
/-- Line 7068: злочинний вплив. -/
def influenceInGathering : List Nat := [2550200]
/-- Line 7272: злочинний вплив. -/
def influenceInTerrorFinancing : List Nat := [2580400]
/-- Line 10182: 364 / 364 1 / 365 2 / 368 / 368 3 / 368 4 / 369 / 369 2 / 370. -/
def benefitDefinedFor : List Nat := [3640000, 3640100, 3650200, 3680000, 3680300, 3680400, 3690000, 3690200, 3700000]
/-- Line 10557: неправомірної вигоди. -/
def benefitInSportArticle : List Nat := [3690300]
/-- Line 9894: однієї тисячі. -/
def forgeryFineCap : List Nat := [1000]
/-- Line 9900: двохсот. -/
def officialForgeryFineCap : List Nat := [200]
/-- Line 7425: вибухових пристроїв. -/
def weaponsPartOneObjects : List Nat := [1]
/-- Line 7437: бойових припасів вибухових речовин або радіоактивних матеріалів. -/
def weaponsRobberyObjects : List Nat := [3]
/-- Line 8502: уразливого стану особи. -/
def vulnerableStateAlsoUsedIn : List Nat := [3010200]
/-- Line 1770: два. -/
def restrictionPerPrisonDay : List Nat := [2]
/-- Line 1773: три. -/
def correctivePerPrisonDay : List Nat := [3]
/-- Line 1776: вісім. -/
def communityHoursPerPrisonDay : List Nat := [8]
/-- Line 1791: три. -/
def correctivePerRestrictionDay : List Nat := [3]
/-- Line 1794: обмеження волі або арешту / вісім. -/
def communityHoursPerRestrictionDay : List Nat := [8]
/-- Line 1764: один / арешту. -/
def arrestPerPrisonDay : List Nat := [1]
/-- Line 1482: не застосовується / вагітних жінок / чотирнадцяти. -/
def restrictionNotAppliedTo : List Nat := [14]
/-- Line 1950: обмеження волі / вагітним жінкам / семи. -/
def releaseFromRestrictionOf : List Nat := [7]
/-- Line 1149: три. -/
def adultLimitationYears : List Nat := [3]
/-- Line 3096: п'ять. -/
def minorLimitationYears : List Nat := [5]
/-- Line 1977: менш суворого ніж обмеження волі. -/
def enforcementBracketOne : List Nat := [1]
/-- Line 1980: обмеження волі. -/
def enforcementBracketTwo : List Nat := [2]
/-- Line 1236: 10. -/
def battalionInLadder : List Nat := [10]
/-- Line 1611: друга / третя. -/
def conspiracyRefersTo : List Nat := [2, 3]
/-- Line 798: 3 / організованою групою. -/
def organisedGroupPart : List Nat := [3]
/-- Line 2820: операцій. -/
def fundsOfWhat : List Nat := [2]
/-- Line 2865: організацій. -/
def noteDefinesFundsOf : List Nat := [9]
/-- Line 4419: 155 / 156. -/
def closeRelativesDefinedFor : List Nat := [155, 156]
/-- Line 5283: близькими родичами. -/
def closeRelativesUsedIn : List Nat := [189]

theorem reference_count : references.length = 745 := rfl
theorem self_reference_count : selfReferences.length = 553 := rfl

/-- Links whose words name an article that is not in force: the line and the article. -/
theorem named_articles_not_in_force :
    (references.filter (·.namesDead)).map (fun r => (r.line, r.named)) =
      [] := by
  decide

/-- Links whose words name an article in force while the anchor stands in another article. -/
theorem anchors_in_another_article :
    (references.filter (·.anchorElsewhere)).map (fun r => (r.line, r.named, r.anchorAt)) =
      [] := by
  decide

/-- Links whose words name one part while the anchor stands in another: the line, the part
named, the part the anchor stands in. Only articles that number their parts. -/
theorem parts_elsewhere :
    ((references.filter (fun r => r.partElsewhere && !r.counted)).map (fun r => (r.line, r.partNamed, r.partAt))) =
      [] := by
  decide

/-- The same for articles that do not number their parts, where a part is a count of paragraphs. -/
theorem parts_elsewhere_by_count :
    ((references.filter (fun r => r.partElsewhere && r.counted)).length) =
      0 := by
  decide

/-- Self-references to a part or a point the article does not have: the line and the part. -/
theorem self_references_missing :
    (selfReferences.filter (fun r => !r.found)).map (fun r => (r.line, r.part)) =
      [] := by
  decide

/-- The lines of the text whose sanction names arrest. -/
def sanctionsWithArrest : List Nat := [3321, 3924, 5463, 8031, 8967, 8973, 10179, 11373, 11565]

/-- Article 60 defines arrest as holding a convicted serviceman. Seven of the nine sanctions
that name arrest stand before the chapter on military offences. -/
theorem arrest_outside_the_military_chapter :
    (sanctionsWithArrest.filter (fun l => militaryChapterOpens.all (fun c => decide (l < c)))).length = 7 := by
  decide

/-- Two notes define «значний розмір» for article 232-2: thirty thousand and five hundred. -/
theorem two_thresholds_for_one_article : significantInNote2222 = [30000] ∧ significantInNote2322 = [500] := by
  decide

/-- Article 96-9 names article 436-1; point 4 of article 96-3 goes from 436 to 437. -/
theorem liquidation_names_an_article_outside_the_grounds :
    liquidationNames.all (fun a => !groundsPointFour.contains a) = true := by
  decide

/-- Article 232-3: both bounds of the fine of part four (organised group) are below part three. -/
theorem organised_group_is_fined_less :
    (energyPartFourFine.zip energyPartThreeFine).all (fun p => decide (p.1 < p.2)) = true := by
  decide

/-- Article 248: the highest fine of part two (an official) is below the lowest fine of part one. -/
theorem official_is_fined_less : huntingPartTwoFine.getLast? = some 400 ∧ huntingPartOneFine.head? = some 1000 ∧ 400 < 1000 := by
  decide

/-- Article 421: the special period has a lower bound of three years; martial law has none. -/
theorem martial_law_has_no_lower_bound : specialPeriodYears = [3, 5] ∧ martialLawYears = [5] := by
  decide

/-- Article 22 lists articles 347, 348, 349; their siblings 345-1, 347-1, 348-1, 349-1 are
named nowhere in it (a guard of the builder pins the lines that name them). -/
theorem young_offenders_list_has_the_three : youngOffendersArticles = [348, 349, 347] := by
  decide

/-- The additional fine of a plea deal has three brackets, all for a «злочин»; none for a
misdemeanor. -/
theorem plea_fine_has_three_brackets : pleaFineFirst ++ pleaFineSecond ++ pleaFineThird = [1, 2, 3] := by
  decide

/-- Sanctions with confiscation for an offence punished by up to five years, in the chapter
that opens after the chapters article 59 names. -/
theorem confiscation_for_a_lesser_offence : symbolsSanction = [5] ∧ confiscationRule = [59] := by
  decide

/-- The definition of extortion names four articles; article 369-2 uses the term and is not one. -/
theorem extortion_is_used_outside_its_definition :
    influenceWithExtortion.all (fun a => !extortionDefinedFor.contains a) = true := by
  decide

/-- Two more terms used in an article the definition does not name: «уразливий стан» in
article 258-1, «особливо великі розміри» in article 399. -/
theorem terms_used_outside_their_definitions :
    vulnerableStateUsedIn.all (fun a => !vulnerableStateDefinedFor.contains a) = true ∧
      especiallyLargeUsedIn.all (fun a => !especiallyLargeDefinedFor.contains a) = true := by
  decide

/-- The note to article 201-2 names one set of things for the first threshold and another
for the second. -/
theorem aid_note_thresholds : aidNoteObjects = [350, 1000] := by
  decide

/-- Article 435 opens both parts with the same act; the sanctions differ. -/
theorem same_act_in_two_parts : emblemInPartOne = emblemInPartTwo ∧ emblemPartOneSanction = emblemPartTwoSanction := by
  decide

/-- One sanction of article 360 names restriction of liberty twice, with two upper terms. -/
theorem one_penalty_two_terms : restrictionNamedTwice = [3, 2] := by
  decide

/-- The same monument stands in parts two and three of article 297; part three is heavier. -/
theorem monument_is_in_both_parts :
    monumentInPartTwo = monumentInPartThree ∧ (monumentPartTwoYears.zip monumentPartThreeYears).all (fun p => decide (p.1 < p.2)) = true := by
  decide

/-- «Злочинний вплив» and «неправомірна вигода» are used in articles their definitions do not name. -/
theorem two_more_terms_outside_their_definitions :
    (influenceInGathering ++ influenceInTerrorFinancing).all (fun a => !influenceDefinedFor.contains a) = true ∧
      benefitInSportArticle.all (fun a => !benefitDefinedFor.contains a) = true := by
  decide

/-- The forgery by a notary or registrar has a fine cap lower than the plain forgery. -/
theorem special_subject_has_a_lower_cap :
    (officialForgeryFineCap.zip forgeryFineCap).all (fun p => decide (p.1 < p.2)) = true := by
  decide

/-- Wordings of the linear read of the second half of the Code. -/
theorem linear_read_second_half :
    finalProvisionRefersTo = [102, 2] ∧ releaseNamesActs = [4] ∧ partOneNamesActs = [1] ∧ authorisedPersonsFirst = [3680500] ∧
      authorisedPersonsSecond = [3690200] ∧ weaponsPartOneObjects = [1] ∧ weaponsRobberyObjects = [3] ∧ vulnerableStateAlsoUsedIn = [3010200] := by
  decide

/-- Article 72: a day of imprisonment is two days of restriction of liberty and three days of
corrective work; yet a day of restriction of liberty is also three days of corrective work,
and eight hours of community work answer both a day of imprisonment and a day of restriction. -/
theorem conversion_ratios_do_not_agree :
    (restrictionPerPrisonDay.zip correctivePerRestrictionDay).all (fun p => decide (p.1 * p.2 ≠ 3)) = true ∧
      correctivePerPrisonDay = [3] ∧ communityHoursPerPrisonDay = communityHoursPerRestrictionDay ∧ restrictionPerPrisonDay = [2] := by
  decide

/-- A minor's limitation period for a non-grave crime is longer than an adult's shortest one. -/
theorem minor_waits_longer :
    (adultLimitationYears.zip minorLimitationYears).all (fun p => decide (p.1 < p.2)) = true := by
  decide

/-- The aggravating circumstance cites part three of article 28, which is the organised group. -/
theorem conspiracy_cites_the_organised_group :
    organisedGroupPart.all (conspiracyRefersTo.contains ·) = true := by
  decide

/-- Wordings of the linear read of the first half of the Code. -/
theorem linear_read_first_half :
    arrestPerPrisonDay = [1] ∧ restrictionNotAppliedTo = [14] ∧ releaseFromRestrictionOf = [7] ∧ enforcementBracketOne = [1] ∧
      enforcementBracketTwo = [2] ∧ battalionInLadder = [10] ∧ fundsOfWhat = [2] ∧ noteDefinesFundsOf = [9] ∧
      closeRelativesUsedIn.all (fun a => !closeRelativesDefinedFor.contains a) = true := by
  decide

end CriminalReferences.Generated
