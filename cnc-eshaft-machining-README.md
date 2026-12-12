# CNC Machining: Eccentric Shaft for a Cycloidal Reducer

I machined the eccentric input shaft for a cycloidal speed reducer, used in the leg actuators of a quadruped robot dog, from solid aluminum round stock on a Tormach 770M. I wrote the CAM in Fusion 360, set up and ran the machine, and inspected the finished parts. We made three pieces.

**Part design and drawing:** Matteo Piras (Cycloidal reducer V.2)
**CAM programming, setup, machining and inspection:** Nathaly Berrezueta

<p align="center">
  <img src="images/eccentric-shaft-1.jpg" alt="Finished eccentric shaft, top view showing the offset bearing boss, M2 holes and bolt circle" width="380">
  <img src="images/eccentric-shaft-2.jpg" alt="Finished eccentric shaft held next to other machined parts" width="380">
</p>

## The part
Cycloidal reducers are popular in legged robots because they're compact, high-ratio and stiff, so a small motor can deliver the high joint torque a quadruped leg needs. The eccentric shaft drives the cycloidal disc. A boss offset **0.079" (2 mm) from the center** rides in a 10 mm bearing, and that offset creates the wobble that makes the reducer work.

| Feature | Spec |
|---|---|
| Flange | Ø1.374", 0.362" thick |
| Overall heights | 0.736" ±0.001 and 0.717" ±0.001 |
| Eccentric offset | 0.079" ±0.001 |
| Bearing boss | Ø0.386" / Ø0.472" step for a 10 mm bearing |
| Bolt holes | 4× Ø0.124" on a Ø1.22" bolt circle |
| Threaded holes | 2× M2×0.4, 0.197" deep |

The tightest tolerances (±0.001") are on the heights and on the eccentric offset. Those set how well the reducer runs.

## Machining process
**Machine:** Tormach 770M, inch units, flood coolant
**Stock:** aluminum round bar <!-- TODO: alloy (e.g. 6061) and stock diameter/length -->
**Workholding:** <!-- TODO: e.g. vise with V-block / soft jaws / 3-jaw chuck on the table; how you set the G54 zero on the round stock -->

| # | Operation | Tool | Speed / feed |
|---|---|---|---|
| 1 | Face top | 1/4" flat end mill | 7000 rpm, 25 ipm |
| 2 | Adaptive clearing (roughing, to 0.373" deep) | 1/4" flat end mill | 7000 rpm, 31.5 ipm |
| 3 | 2D contour (finishing profile, to 0.378") | 1/4" flat end mill | 7000 rpm, 21 ipm |
| 4 | 2D pocket (to 0.264") | 1/4" flat end mill | 7000 rpm, 21 ipm |
| 5 | Peck drill 4× bolt holes (G83) | Ø0.12" drill | 3000 rpm, 0.075" pecks |
| 6 | Peck drill M2 tap holes (G83) | Ø0.06" and Ø0.07" drills | 5000 rpm, 0.02–0.025" pecks |
| 7 | <!-- TODO: tapping M2 threads (by hand?), flipping the part, deburring --> | | |

The `_v2_faster` programs are my second iteration. <!-- TODO: what you changed from v1 and why, e.g. raised feeds after the first part cut cleanly, which cut cycle time by X% -->

## Inspection
<!-- TODO: what you measured (heights, offset, hole positions), with what (calipers, micrometer, height gauge), and whether all 3 parts met tolerance -->

## What I learned
<!-- TODO: 2–3 real problems and how you solved them. Examples: holding round stock square in the vise, hitting ±0.001" on height, small 0.06" drills breaking (why pecking matters), chip evacuation in the pocket. Reviewers value this section most. -->

## Files
| File | Contents |
|---|---|
| `drawings/Eccentric_shaft.pdf` | Part drawing by Matteo Piras |
| `gcode/facetop.nc` | Op 1: face top |
| `gcode/adaptive1_v2_faster.nc` | Op 2: adaptive roughing |
| `gcode/2offset_v2_faster.nc` | Op 3: 2D contour |
| `gcode/2dpocket_v2_faster.nc` | Op 4: 2D pocket |
| `gcode/drill3.2_v2_faster.nc` | Op 5: Ø0.12" bolt holes |
| `gcode/Drill0.6_v2_faster.nc`, `gcode/drill0.7_v2_faster.nc` | Op 6: M2 tap drill holes |
| `images/` | Photos of the finished parts |

G-code was posted from Fusion 360 for the Tormach 770M (PathPilot).

## Tools
Fusion 360 CAM, Tormach 770M, G-code, precision measurement
