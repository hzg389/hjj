# HANDOFF (minimal) - Project Nostalgia EM3, r1224 (Claude, 2026-12-24 15:40)

## State
- Valid baseline: Claude's 12-14..12-18 work (commit 7134c1e): 1.70.35 product + 1.70.37 repairer. Everything from
  12-20 on (Gemini / ChatGPT V8-V12, E2/E2A) was cleaned out and re-scored; only units scoring >= 90 came back.
- Shipped: `Nostalgia_Restore_r1224` (7 parts + OneClick cmd). It cleans post-1218 files into `_omc\q1224\<stamp>`,
  installs the addon (939 files, sha-checked), re-runs the 1.70.35 kit + 1.70.37 fixer, writes the entercar block.
  Undo = 2_Undo.cmd. Live log `Nostalgia_Restore_log.txt`.
- Kept V12 units: cars 271 272 273 274 277 278 280 282 283 284 285 286 (23 prototypes); persons 271-276 (new icons)
  and 030 031 043 048 053-056 064-070 (icons = exactly the earlier files, MAS / PAS / CSD / CCPD blocks).
  Rejected: 275 276 279 281 (rework specs in docs/QA_SCORECARD_AND_REWORK.md, Gemini packs G01-G04).

## Root causes fixed in r1224 (do not regress)
1. Installer closed instantly: paths > 260 chars when moving deep V12 backups. Quarantine is flat
   (`f\000123.bin` + moved.tsv), global trap writes line number and waits.
2. Lights / sirens dead on every post-1220 car: roof beacons were lighttype 1 (brake light). EM4 EnableBlueLights only
   switches lighttype 2; LASiren CheckPossible then kills the siren (blue light off -> DummyDisableSiren).
   assemble.py retypes flashing type-1 lights (flashfreq >= 0.5) to 2. Any new car: beacons = lighttype 2.
3. Empty cars: no omc_drv / omc_frt children. seatgen.py poses the real persons seated (Real-Person Kit, roof ray
   check), assemble.py adds children + VcmdOmcSeats. YU person rigs are ~25 units tall: seatgen rescales to 111.
4. Icons: only NEW units get new icons. Vehicle camera yaw 58 / pitch 30, boxes measured on 165 existing cards
   (vicons.py). Never touch baseline icons (text blocks are the mod's style).
5. Film gate (run_real_check.py, gemini/film_gate): multi-surface real persons = one figure ("real-complete"); interior
   rule is per frame (<= 40), not film total. D5: all 18 films collision-free; 9 fail only p95 jump <= 7 (pack G06).

## Build chain (Linux, this sandbox)
harvest.py -> make_data.py -> regen_vehicles.py (icons) -> seats_all.py -> assemble.py -> build_pkg.py -> pack.py.
Tests: runmock.sh / dirty mock twice, audit_mock.py, manifest sha check, Undo. pwsh 7 for the .ps1 (PS 2-7 safe).
Inputs not in this zip: baseline layer (1.70.0 + 1.70.35 kit + fix37), V12 package, RealPerson kit + persons, D4/D5.

## Open
- Gemini packs out: G01-G08 (reworks, D6 film re-time, sirens, new films 273/282), G09-G13 (1930s: LaSalle
  combination, CCFD pumper, CCPD patrol wagon, street props, uniform textures). Check every return with the packed
  gates; trust no report. Owner side writes e4p / units / icons / seats for new vehicles.
- Not yet seen in the real game: lights/sirens fix, seat figures. Ask the owner for a screenshot after install.
- Siren 4 US30 names are duplicates of each other (G07). D5 films are not wired into the game (films crashed in 1.66.3).

## Owner rules
Plain Chinese, no colons or dashes in his texts; questions only via question cards; max 6 seats; cheap timers;
no AI-generated textures / previews; only things that passed simulation twice go into packages.
