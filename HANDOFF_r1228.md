# HANDOFF r1228 (Claude, 2026-12-25 14:30). Read with HANDOFF_r1227.md.
Shipped Nostalgia_Repair_r1228.zip (on top of r1226 v5, contains all r1227 files; 702 manifest rows, 294 new).
## Done
- Returns graded (QA_r1228.md): G31 94, G32 93, G33 96, G34 92, G36 96 pass; G40 87, G41 89, G42 84, G43 87 fixed by
  Claude; G35 72 rework (kit G35R: closed-cab Model T tractor); G39 never returned (resent with rules L1-L5).
  G35 zip had a broken central directory: salvaged from local headers.
- work/sovpaint.py + liveries.py: livery repaint by projection (texel -> 3D point -> zone colour + world-space
  lettering canvases per side). Keep boxes, lamp detection, seam lines kept. Soviet 03 style, no US names.
- work/newcars.py: e4p from VAZ-2104 templates (children/wheels/doors/lights), x1.2, doors from PARTS tables, wheels
  snugged outward (<= 4 units, clip test), beacons from coloured lens clusters or manual boxes -> relight28.py;
  red beacons for US cars; no-beacon cars lose t2 lights and siren commands.
- work/dimlights.py: light points (headlight cones, radiate glow) scaled by era factor 0.55/0.65/0.75/0.85; applied
  to new cars and the 55 r1227 vehicle prototypes (copies in out28).
- BUG FOUND: work/dds.py header had an extra dword before the fourcc -> r1227 Sea King and Flake DDS unreadable
  (in-game missing texture). Rewritten (128-byte header asserted) and the two DDS re-encoded.
- units28.py: 10 vehicle units 303-312, persons 313 rural doctor, 314 male HEMS nurse (face swap faceswap.py),
  omc_team_yu(+injured) from omc_team_heli. Icons from the unit's own model (icons.py).
- Installer sections (work/ps28_sections.ps1): lang lines, crew ids not in mod removed from our new unit.xml (flag 'k'
  keeps fitted file on rerun), heli units lose OMC_MEDICS_WHITE and get OMC_P_HELI_FLIGHTNURSE_M (male default on
  A109, Flake, Sea King), missions_r1228.txt mechanism (empty: owner must give winter/night mission numbers),
  entercar whitelist (r1225 tag, r1226 list + new cars), stretcher blocks r1228 yu: sources 22 yu_medic, 23 yu_doctor,
  24 male nurse; team 21 omc_team_yu; DoctorScene TM22. Unit levels for the 2 persons.
- Tests (pwsh 7, mock /tmp/m28/base = 1.70.35+v5 + stub YU protos + stub lang/save/entercar script): route A (v5) and
  route B (r1227 then r1228): run1 rc0, run2 no change, undo byte-exact, both routes same tree. v3o_check 83/0,
  e4p attribute-type gate 140 files 0 mismatches.
## Open
- G33 handler / dog need vanilla leaderrescuedog.e4p and rescuedog.e4p from the owner.
- CHEVROLET (G32) and IH (G33) grille wordmarks still on the textures.
- No seat figures in the new cars. Male nurse icons are the female nurse icons.
- Mission numbers for winter / night not known. Stretcher script syntax (|| and !=) not compiled with CINT here.
- Not tested in the real game.
