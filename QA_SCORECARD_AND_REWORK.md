# QA scorecard and rework specs, r1224 (2026-12-24)

Baseline is the 2026-12-14 to 12-18 work up to commit `7134c1e`: product 1.70.35 (17 Dec 19:37) plus repairer 1.70.37 (18 Dec, includes the 1.70.36 fix that removes the 18 beam triangles of `omc_de_rotor_blue.v3o`). Everything the E2 / E2A / V12 package and the EM2 V8 to V11 kits brought in was scored against the 90/100 gate below. Scores were measured by script (`build_addon.py`, `iconqa.py`), not taken from any report in the packages.

## Rubric (100 points)

| Part | Points | What is measured |
|---|---:|---|
| Geometry | 25 | whole-car triangles incl. wheels, doors, interior (10: up to 6,000 full, 8,000 / 9,000 / 10,000 steps); size against the real car at 51 units per metre (8: within 8 %, 4: within 15 %); BOX line equals the model (4); no unfixed `omc_de_rotor_blue.v3o` (3) |
| Shading and glass | 20 | vertex normals face outward (8); window glass alpha exactly 116 (8, 4 if 100 to 130 but not 116); texture format, DDS with mip maps (4, PNG without mips 2) |
| Icon suite | 25 | all 8 vehicle / 11 person DDS at the right sizes (6); big icon not black (5); no W115 underlay, no text-block placeholder, no copy of an original game portrait (8); original teal grid (3); name not longer than 40 characters, so the panel header is not cut (3) |
| XML bindings | 15 | seats at most 6 and crew fits (5); one price for list and panel (3); no MAS / PAS / ARMY / CSD / CCFD placeholder icons (4); Lang and portraits entries present (3) |
| Doors, films, sirens, lights | 15 | doors present (4); at least two different siren sounds (4); lights present (4); no fake film hook such as `DummyOmcRealDoors` (3) |

"Before" = as V12 shipped it. "After" = after the fixes in this package (icons rendered again from the unit's own model on the empty original backdrop, glass alpha 118 to 116, textures PNG to DXT5 DDS with mip maps, one price, names shortened, text-block and copied portraits replaced). Units under 90 after fixing are not installed and are removed from the player's mod by the cleaner.

## Vehicles

| Unit | Before | After | Geo | Shade | Icons | XML | Doors etc. | Result |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| 273omc_us30_amb | 73 | **93** | 18 | 20 | 25 | 15 | 15 | KEEP |
| 274omc_us30_doc | 72 | **92** | 17 | 20 | 25 | 15 | 15 | KEEP |
| 277omc_de_opelblitz_san | 70 | **90** | 15 | 20 | 25 | 15 | 15 | KEEP |
| 278omc_yu01_golf2 | 76 | **96** | 21 | 20 | 25 | 15 | 15 | KEEP |
| 279omc_yu02_yugo | 66 | **86** | 11 | 20 | 25 | 15 | 15 | **REJECT** |
| 280omc_yu03_z101 | 80 | **100** | 25 | 20 | 25 | 15 | 15 | KEEP |
| 281omc_yu04_lada2104 | 69 | **89** | 14 | 20 | 25 | 15 | 15 | **REJECT** |
| 282omc_yu05_pf125p | 78 | **98** | 23 | 20 | 25 | 15 | 15 | KEEP |
| 284omc_yu08_imv1600 | 80 | **100** | 25 | 20 | 25 | 15 | 15 | KEEP |
| 272omc_us30_conv_chief | 72 | **92** | 17 | 20 | 25 | 15 | 15 | KEEP |
| 276omc_de_opelblitz | 68 | **88** | 13 | 20 | 25 | 15 | 15 | **REJECT** |
| 286omc_yu09_tam110 | 76 | **96** | 21 | 20 | 25 | 15 | 15 | KEEP |
| 271omc_us30_conv | 72 | **92** | 17 | 20 | 25 | 15 | 15 | KEEP |
| 283omc_yu07_z1300 | 80 | **100** | 25 | 20 | 25 | 15 | 15 | KEEP |
| 285omc_yu08_imv1600_mil | 80 | **100** | 25 | 20 | 25 | 15 | 15 | KEEP |
| 275omc_us60_eng_truck | 69 | **89** | 14 | 20 | 25 | 15 | 15 | **REJECT** |

## Personnel

| Unit | Before | After | Result | What was wrong |
|---|---:|---:|---|---|
| 030omc_attendant | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 031omc_aidman | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 064omc_attendant_white | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 065omc_attendant_driver | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 066omc_attendant_night | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 067omc_paramedic_student | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 068omc_paramedic_county | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 069omc_doctor_m_1960 | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 070omc_doctor_f_1960 | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 274omc_p_yu_doctor | 80 | **100** | KEEP | whole body texture alpha 214 (person drawn see-through); portrait is the original game's 020Paramedics, not this person |
| 275omc_p_yu_medic | 92 | **100** | KEEP | whole body texture alpha 214 (person drawn see-through) |
| 043omc_p_sheriff_deputy | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 048omc_p_sheriff_sergeant | 83 | **95** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 053omc_p_detective_suit | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 054omc_p_detective_trench | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 055omc_p_detective_lieutenant | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 056omc_p_detective_woman | 88 | **100** | KEEP | MAS / PAS / ARMY text-block placeholders as icons |
| 276omc_p_yu_milicija | 80 | **100** | KEEP | whole body texture alpha 214 (person drawn see-through); portrait is the original game's 020Shooter, not this person |
| 271omc_p_us_eng_field | 80 | **100** | KEEP | whole body texture alpha 214 (person drawn see-through); portrait is the original game's 010Engineer, not this person |
| 272omc_p_us_eng_chief | 80 | **100** | KEEP | whole body texture alpha 214 (person drawn see-through); portrait is the original game's 010Engineer, not this person |
| 273omc_p_us_eng_lineman | 80 | **100** | KEEP | whole body texture alpha 214 (person drawn see-through); portrait is the original game's 010Engineer, not this person |

## Measured findings per vehicle (as shipped)

- **273omc_us30_amb**: 1937 Chevrolet GC half-ton panel: model 494x180x176 cm vs real ~475x178x190 (max dev 7%); 9206 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 58 characters, gets cut off in the panel; two prices ['420', '504'] (list and panel show different money)
- **274omc_us30_doc**: 1937 Chevrolet Master coupe: model 472x177x146 cm vs real ~480x175x168 (max dev 13%); 8076 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 49 characters, gets cut off in the panel; two prices ['280', '336'] (list and panel show different money)
- **277omc_de_opelblitz_san**: Opel Blitz box ambulance: model 599x223x228 cm vs real ~600x225x280 (max dev 19%); 7491 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 58 characters, gets cut off in the panel; two prices ['520', '624'] (list and panel show different money)
- **278omc_yu01_golf2**: Golf II TAS, stretched high-roof conversion: model 455x176x183 cm vs real ~455x167x180 (max dev 5%); 8598 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 59 characters, gets cut off in the panel; two prices ['480', '576'] (list and panel show different money)
- **279omc_yu02_yugo**: Yugo Florida high-roof conversion: model 449x186x200 cm vs real ~392x164x180 (max dev 15%); 10200 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 57 characters, gets cut off in the panel; two prices ['440', '528'] (list and panel show different money)
- **280omc_yu03_z101**: Zastava 101: model 384x159x137 cm vs real ~383x159x139 (max dev 1%); 2854 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 47 characters, gets cut off in the panel; two prices ['430', '516'] (list and panel show different money)
- **281omc_yu04_lada2104**: VAZ 2104 with roof equipment: model 420x165x193 cm vs real ~412x162x175 (max dev 10%); 9246 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 54 characters, gets cut off in the panel; two prices ['460', '552'] (list and panel show different money)
- **282omc_yu05_pf125p**: Polski Fiat 125p kombi high-roof: model 443x165x176 cm vs real ~423x162x175 (max dev 5%); 7756 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 47 characters, gets cut off in the panel; two prices ['470', '564'] (list and panel show different money)
- **284omc_yu08_imv1600**: IMV 1600 B: model 435x178x198 cm vs real ~430x177x195 (max dev 2%); 5864 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 48 characters, gets cut off in the panel; two prices ['500', '600'] (list and panel show different money)
- **272omc_us30_conv_chief**: same body: model 462x176x129 cm vs real ~460x175x145 (max dev 11%); 8552 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 43 characters, gets cut off in the panel; two prices ['260', '312'] (list and panel show different money)
- **276omc_de_opelblitz**: Opel Blitz 3.6-36 S LF 8 with ladder: model 597x223x216 cm vs real ~600x225x270 (max dev 20%); 8145 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 53 characters, gets cut off in the panel; two prices ['650', '780'] (list and panel show different money)
- **286omc_yu09_tam110**: TAM 110 T7 B/BV 4x4: model 494x237x226 cm vs real ~552x226x254 (max dev 11%); 5062 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 46 characters, gets cut off in the panel; two prices ['780', '936'] (list and panel show different money)
- **271omc_us30_conv**: 1936 Ford Model 68 phaeton, top up ~1.45 m: model 462x176x129 cm vs real ~460x175x145 (max dev 11%); 8552 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 41 characters, gets cut off in the panel; two prices ['220', '264'] (list and panel show different money)
- **283omc_yu07_z1300**: Zastava 1300: model 403x155x140 cm vs real ~403x154x140 (max dev 1%); 4850 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 47 characters, gets cut off in the panel; two prices ['240', '288'] (list and panel show different money)
- **285omc_yu08_imv1600_mil**: IMV 1600 B: model 435x178x198 cm vs real ~430x177x195 (max dev 2%); 5864 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 45 characters, gets cut off in the panel; two prices ['360', '432'] (list and panel show different money)
- **275omc_us60_eng_truck**: 1956 Ford F-350 utility body: model 550x220x210 cm vs real ~540x200x205 (max dev 10%); 9332 triangles incl. wheels/doors/interior; glass alpha [118], standard is 116; textures are PNG without mip maps (load stall on low-end PCs); W115 ambulance smeared under the vehicle on every card (carbon-paper edit); name 54 characters, gets cut off in the panel; two prices ['350', '420'] (list and panel show different money)

## Rejected units and rework specs

These four are taken out of the mod (unit folder, prototypes, models, textures, sirens, Lang / Specs lines, switcher and siren lines). A rework must pass `gemini_check.py` and this gate before it goes in again.

### 279 omc_yu02_yugo (and variant omc_yu02_yugo_45), 86/100 after fixing
- Size 449 x 186 x 200 cm. A Yugo Florida high-roof conversion is about 392 x 164 x 180 cm. Shorten to 200 units and narrow to 84 units (51 u/m), keep wheels on the arches.
- 10,200 triangles for a small car. Body at most 4,000, wheels at most 300 each (now 480), whole car at most 7,000.
- Keep glass alpha 116, deliver DDS DXT5 with mips, and a REPORT.md with raw tool output.

### 281 omc_yu04_lada2104 (and variant omc_yu04_lada2104_cyr), 89/100 after fixing
- 9,246 triangles. Body is 5,038; take it to at most 3,800 (the VAZ 2102 YU benchmark body is 3,273), wheels at most 300 each.
- Height 193 cm against about 175 cm for a VAZ 2104 with roof equipment. Lower the roof box.

### 276 omc_de_opelblitz (LF 8), 88/100 after fixing
- Height 216 cm. A 1948 Opel Blitz 3.6-36 S LF 8 with ladder is about 270 cm. The cab and rear body are too low, scale height x1.2 and keep the ladder on the roof.
- 8,145 triangles; the body alone is 5,573. Target body 4,500.
- Its sister 277 (Krankenwagen) passed at exactly 90 because of fewer triangles, but its height is also low (228 against about 280 cm). Fix both together in the next round.

### 275 omc_us60_eng_truck (and variant _70), 89/100 after fixing
- 9,332 triangles, body 6,466 (the most of all). Target body 4,500, whole car 7,500.
- Width 220 cm against about 200 cm for a 1956 F-350 with utility body. Narrow the utility boxes.
- Its three engineers (271 to 273) passed and stay buyable on their own.

## Icons that existed before stay as they were (r1224 second fix, 24 Dec 15:00)

The owner's rule: only new units get new icons. The text-block icons (MAS, PAS, ARMY, CSD, CCPD, CCFD) are the mod's own
style for its crews and cars, not placeholders. This package therefore ships the previous files unchanged for:

- persons 030, 031, 064 to 070, 043, 048, 053 to 056: every icon and portrait exactly as before (MAS / PAS / ARMY /
  CSD / CCPD blocks and the earlier pictures)
- vehicles 107, 109, 112, 130, 131, 132, 157, 163, 164, 165, 166: the 1.70.35 icons, which also puts back what the
  first r1224 install had replaced on the player's PC

New icons are only on the new units: cars 271 to 286 and persons 271 to 276.

## Vehicle icon camera matched to the existing icons

The first r1224 icons used a front three-quarter camera (yaw 38) and a fit box, so the cars looked short and tall next
to the older cards. Measured on 165 existing cards: the car spans x 8 to 89 and y 25 to 71 on the big icon, and x 20 to
86 and y 9 to 46 on the purchase card, seen mostly from the side. New camera yaw 58, pitch 30; new cards measure
x 6 to 90, y 22 to 75 (big) and x 22 to 87, y 7 to 47 (card).

## Lights and sirens on the new cars

All 23 V12 car prototypes had their roof beacons typed as lighttype 1 (brake light). The game only switches
lighttype 2 with the blue-light command, so the light button did nothing, and the siren command switched itself off
at once because its check stops the siren whenever the blue lights are off. 30 beacons on 23 prototypes are now
lighttype 2 (hidden until switched on), as on every existing OMC car. Siren sounds were already registered.

## Seat figures in the new cars (r1224 fourth build)

All 23 new car prototypes had no seat figures, so the open cars 271 / 272 drove empty. Every baseline OMC car shows its
crew through children omc_drv / omc_frt that VcmdOmcSeats switches by passenger count. Added: 46 seat models (the real
mod persons posed seated with the Real-Person Kit, roof clearance checked by ray, collisions minimised), the children,
and the VcmdOmcSeats command. Crews: 271 two CCPD patrolmen, 272 a fireman and the captain, 273 driver and attendant,
274 doctor and student, 277 two DRK Rettungssanitaeter, YU cars medic and doctor or two milicija, 286 firemen.

## Photo by photo

| Photo | Cause found | Done |
|---|---|---|
| 1 (1937 Chevrolet GC flat cream box, black windows, blank HUD preview, generic crew) | most likely files of earlier Gemini builds still on disk (V12 did not remove them); V12's own model is fine (normals 100 % outward) but its glass alpha was 118 and textures PNG without mips | old files quarantined, model kept with alpha 116 and DDS mips, crew and portraits rendered from real persons |
| 2 (206 / 253 duplicates, 251 fake grid and drawn scrollbar, 132 blown out) | dirty overwrite of the 18 Dec icons, and text-block small icons in the baseline itself | 1.70.35 icons restored, text blocks replaced, new icons all on the original backdrop |
| 3 and 4 (black big.dds, cut headers, MAS blocks, 420/280/520 frames, stiff Hitna Pomoc doctor) | V12 copied an original EM4 paramedic portrait for the Yugoslav doctor and shipped MAS blocks; names up to 70 characters | every icon rendered again, names at most 40 characters (lang67 names too), legacy MAS / big.dds-only folders quarantined |
| 5 (W115 under 420 to 500, 470 vs 635 price, vehicle text in the Personnel panel) | every V12 card was drawn over the W115 card; two prices per unit; leftover unit.xml / portraits from older builds | cards rendered from the unit's own model with no other vehicle, one price per unit, old XML lines and unit folders removed |
