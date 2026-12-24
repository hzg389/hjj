# HANDOFF r1225 (Claude, 2026-12-24 night). Read with HANDOFF_MIN.md (r1224) and the r1224b readme.

## Shipped
`Nostalgia_Repair_r1225.zip` (22 MB, one file). Superset of r1224b: 553 manifest entries (r1224b's 328 + r1225), each
only replaces a file whose SHA-256 is the r1224 or r1224b version; 191 are new files. Undo = 2_Undo.cmd (also removes the
empty unit folders it made). Mock tests (PowerShell 7.4.6 on Linux, PS 5.1-safe syntax, parser 0 errors): install twice
(2nd pass 0 actions), undo byte-exact, install from the pre-r1224b state = identical result, run from a folder with a space
and Chinese characters, mod found by walking up from the package folder. Not seen in the real game yet.

## Contents
| Part | What | Scale |
|---|---|---|
| G05 | 273 omc_us30_amb / _fd, 274 omc_us30_doc / _doc_sedan bodies, doors, interiors, lights, sirens, wheels; doc_l2 livery derived (same mesh, own texture kept, the base texture was not repainted) | 1.20 / 1.22 |
| G30 | 278 golf2 (+_l2), 282 pf125p (+_l2), 284 imv1600 roofs; roof beacons moved by (new top - old top) x s; liveries get the polished texels through a base->livery colour map learned on the old pair | 1.27 / 1.25 |
| G03 | 277 omc_de_opelblitz_san 280 cm box, interior, doors, physics (modelTransZ 65.576, Geom length 98.538, x s), roof lights | 1.18 |
| G07 | 12 siren wavs (audio_gate 0 FAIL, all different) | |
| G01..G04 | rebuilt 279 yugo (+_45), 281 lada2104 (+_cyr shares the base interior), 276 opelblitz LF 8, 275 us60_eng_truck (+_70) | 1.30 / 1.30 / 1.18 / 1.18 |
| scripts | LASiren block "r1225 siren" (28 protos: the 23 kept V12 + 5 restored, groups 201..244), LAVehicleSwitcher "r1225 switch" (24 pairs), entercar "r1225 entercar" (7 restored) | |
| finder | Steam libraryfolders.vdf first; drive scan skips subst, non NTFS/ReFS/exFAT, < 16 GB, WMI virtual disks, network | |

Held back for the owner: G05 271/272 convertibles (Gemini made the top permanently up; with dark glass the crew is hidden).

## Found this round (do not regress)
1. r1224 Restore strips every `OldMedicalCar v2in1` block from LASiren / LAVehicleSwitcher and re-adds only its entercar
   block, so the 23 kept V12 cars had no siren group and no variant switch since r1224. r1225 adds them back.
2. Every new helicopter rotor from Gemini (G16 G17 G18 G19 G20 G23 G24) is a static mesh: no [MUSCLE], no still/start/fly/stop
   frames. EM4's own rotor (H1 format.md, LA helicopter_rescue_rotor) spins only through those morph frames, child Type=0,
   animations declared on child and parent, parent defanim still, child defanim none. Blades would not turn. Generate the
   frames with H1's make_rotor.py (old repo H1_heli_rotor_animation.zip) before installing any of them.
3. Hoist / basket / litter / skid / pod animations (G23 G24 G25): 2 keyframes each, last keyframe duration 500 or 4000 instead
   of 1 like every reference file. Fix durations; names (hoistdn, hoistup, ...) must be in the child e4p animations list and
   triggered by script.
4. Prototype type values seen in the 1.70.35 kit: ambulances TaskType 24 / Flags 8456592, closed fire engines 8 / 10030512,
   TAM-style 7, utility/rescue 200 / 10420224, police 17. No TEC vehicle exists in the mod; 275 uses the utility values.
5. Seat figures: seatgen.py on the real-size car, then car x s and figure moved by pelvis x (s-1), like r1224b.
   Edge crossings: yugo drv 80 (legs into the footwell), opelblitz 36/43, eng_truck_70 drv 66; all heads under the roof.

## Gate of the returns (measured here, reports not trusted)
gemini_check: 0 FAIL on all packs except G07 (no source links; sounds are synthesized, accepted). No AI marks in any picture.
| Pack | Result |
|---|---|
| G01 Yugo | 392x164x180 cm, body 3,838 tris, car 6,292, wheels 336 (target 300), glass 116, DXT5 mips: PASS |
| G02 VAZ 2104 | 412x162x175, body 3,671: PASS |
| G03 Opel Blitz | LF 8 270 cm body 4,179; Krankenwagen 280 cm body 4,119: PASS |
| G04 F-350 | 545x200x206, body 4,426, car about 6,800: PASS |
| G05 | all bodies <= 3,968 tris, UV kept 83..88 %, interiors unchanged; convertible top change needs owner OK |
| G30 | roofs only, UV kept 83..87 %, texture changed 1.7..2.3 %: PASS |
| G09 G10 G11 G27 G28R G29 | 1930s new cars, bodies 2,772..3,733 tris, totals 5,700..7,100: geometry PASS, not integrated yet (need units, ids, icons, seats, sirens) |
| G16..G20 G23 G24 | rotors static (see 2), not integrated |
| G25 | hoist kits, frame durations (see 3) |
| G14 G15 G26 | persons; faces to be redrawn by program on the original face texture before use |
| G12 G13 G21 G22 | props, uniform textures, two freeplay plans (map build still to do) |

## Perf (used Dell G3 budget)
Restored and polished cars 6.3k..10.5k triangles with seat figures (TAM 110 9.3k and the convertible 11.8k already in game),
textures 1024 DXT5 with full mips, 1.4..3.0 MB per car.

## Build chain (this sandbox)
/home/claude/build: lib1225.py, build_p1.py (polish), build_p2.py (restore + seatgen), build_p3.py (units, icons, lists),
pack_r1225.py, pkg/Nostalgia_Repair_r1225/Nostalgia_Repair_r1225.ps1. Mock = r1224 addon + kit + fix37 + his 12-17 scripts,
then r1224b applied (/home/claude/mock_base). CINT 5.16.12 sim: the three scripts give the same recovered errors before and
after (LA code), no new ones; entercar loads clean.

## Next
r1226: 1930s cars G09 G10 G11 G27 G28 (remastered) G29 as new units; rotor animations, then helicopters; faces of G14 G15 G26;
G12 props, G13 textures; owner decision on 271/272 tops. G06 on hold (Gemini asked for extra files).
