# HANDOFF r1237 (Claude, 2026-12-26 BJT). Package Nostalgia_Repair_r1237 = r1235 + r1236 + below; goes on r1234, r1235 or r1236.
Tests (pwsh 7.4.6, mock mod, his own entercar.script): check-only writes nothing; install; rerun 0 changes; undo byte-exact; from r1234 and
from r1236 the result is the same. NOT run in the real game, NOT run on Windows PowerShell 5.1.
## Lamps (cause of the faint blue flicker)
r1227+ relight used full bright colours (0xff1448ff, 0xffdd2224 ...), own corona pictures (omc_beacon_blue, corona10_red) and 5 phase shifted
coronas per lamp. The 12-09 cars and all stock cars: one corona per lamp, colours at most 0x64 (main, radiates) / 0x3c (others), corona_redlight /
corona_bluelight / corona4_yellow, lightmap0_nos3tc, ilimit 0.2, capintensity 1, lighttype 2. py/relight.py puts 66 cars back to that
(lists/lights_r1237.txt = the lamps that stay, all attributes). West German rural ambulances also lost two always-on rotating cones (omc_de_rotor_blue).
Cars not in the list get the same rule from the installer (GenericLamps), positions untouched.
## SAR dog car
omc_us71_sardog was TaskType 24 (RTW): entercar.script refuses SendDog/CallDog persons there. Now the type of his own suv_rescue_dog.e4p / rhf.e4p
(fallback 23), handler Flags 256 / Voice 1 / SendDog / CallDog checked, own block in CheckTarget. The dog itself comes from the engine.
## Boarding
entercar.script sent everybody of an RTW to TARGET_REARDOOR. Block "r1237 sidedoor": 23 newer ambulances + dog car, single person -> TARGET_PASSENGERDOOR.
## Looks
py/decal.py paints markings by world position; spec_heli.py (6 helicopters), spec_yu.py (Golf x4, Z101, PF125p l2, UAZ Tamro, ZIL-118A, RAF 22031,
1930s convertible), spec_mesh.py (wheel arches, 1937 roof corner holes, Opel Blitz arch, 1934 rear panel), figshift.py (4 drivers), streak.py (4410
faces on 67 models whose corners jumped across the texture sheet -> plain colour). zil_e4p.py: raised bellows roof removed, 3 beacons.
Dispatch cards of the 37 newer cars drawn again.
## Open
Freeplay fire station clipping (needs a screenshot). About 112 old cars have no model in the repos: only the lamp rule reaches them.
Burnt/half burnt models keep the old look. TAM 110 trim strip crosses the wheel arch a little.
