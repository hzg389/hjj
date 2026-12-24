# HANDOFF r1226 (Claude, 2026-12-25)
Package: Nostalgia_Repair_r1226.zip (r1225 + below). Not pushed to the repo (owner: "先不传").
- build: /home/claude/build/build_p4..p7.py, build_heli.py, emblems_heli.py, faces.py/run_faces.py, vaz94.py, g27_livery.py, pack_r1226.py
- helis 291-296: parent from 1.70 omc_heli_h34.e4p (TaskType 22 = VT_AMBULANCE_RHC), rotor child e4p from 1.64 h34 rotor e4p,
  rotor v3o via H1 make_rotor.py (/tmp/h1, from old repo H1 zip); >320 verts decimated (pyfqmr). check_rotor.py = structure check.
  Hoist = vanilla LiftWithRopeRHC (commands on 293/295/296); installer logs whether Ambulance_EM3/rhc_stretcher_empty.e4p exists.
- 1.64 payload unpacked: /home/claude/w/b164/unp (node em4ptz.js unpack). /tmp/full = 1.64 + mockT merged (render base).
- units 287-302, lists *_r1226 (lang, portraits, sirens 245-254, entercar, unit_upgrades 60 ids).
- Installer: UnitUpgrades level 3 into Save\campaignprogress.xml (creates block if missing); script markers still "r1225".
- Faces: original base face copied back onto Gemini textures (skin AND skin mask in head polygons), moustache/glasses drawn.
- Not in game: G28 (not DLK layout), G21/G22 maps, G12, G13, G15, G14 team, lockheed vol -> DEV_r1226.zip. G09 rejected, G23 missing, G06 on hold.
- Tests: mock install x2 (2nd = 0 changes), undo byte-exact, progress with/without UnitUpgrades, CINT same errors, PS parse 0.
- Open: real-game check of rotor anim and rope lift; pilot moustache placement is rough.
