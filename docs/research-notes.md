# Research notes

Working notes from the development afternoon, kept as written ("aik" = the author). File names refer to the author's research folder.

# POC module (2026-12-11, `module/`) – milestone for aik's check

Built autonomously while aik was outside; forked from wkGORILLAdotBAS (`module/src/wkOscilloscope.cpp`), linked in `worms-wa-cd` (**wkGORILLAdotBAS set to Enabled=0 for it**). Checked by replay export only, never live.

- **Everything is a polyline** through W:A's own DrawPolyline (3.8.1 0x541DD0, render command 8, the rope's) – worms, objects, rope, water. Green shades = 8 slots taken from palette \#3 (the map colours; the land needs only 3 then).
- **Land**: outline only – every land pixel rewritten to "edge" (bright) or "inside" (black / faint green), colour change only; craters: soil texture filled with a reserved slot that counts as empty (land pixels that already used that colour are moved off it once per map – textured maps showed false outlines inside otherwise).
- **Worms**: an outline figure (tail behind, head with ring eye + mouth in front → facing readable), breathing, walking wiggle, roll/backflip rotation, dying squash, winner bounce; the pupil is the **team mark** (dot, diamond, x, bar, two dots, triangle) – everything is one colour. Aiming: a dashed beam from the head, longer with the power; the "Angle/Velocity" readout stays (plausible as scope readout). wkHatFun: a two-stroke top hat.
- **Objects**: ball (all projectiles), mine, drum, crate (+X), explosion ring growing with the blast, gas (dashed ring), flame (flickering triangle), mouse arrow, grave (cross). Table `module/osc-map.txt` (from `tools/make_map.py`).
- **Afterglow**: every beam of a frame is drawn again for `Glow` frames, fading over the shades. **Static lines are skipped** (a line in both of the last two frames), only motion glows: rope swings, flying worms, projectiles.
- **Budget**: W:A's render queue = ≤ 0x800 commands, 64 KB data per frame (polyline: 0x1C + 12 B/point). Overflow drops later commands silently – first test: all name labels gone. Now: flat water = 2 points, halo (twin line 1 px lower) only for worm bodies/rope/rings, afterglow capped by `GlowPoints` (older frames dropped first, logged).
- **Styles** (W:A's detail key cycles them – **untested live**, only via `Style`): 0 outline + flat water, 1 outline + sine water (running), 2 **aik's idea: land fill as faint afterglow green** + sine water, 3 dim outline + depth lines. Pictures: `shots/o07-styles-1-2-3-water-raised.png` (water raised 300 px for the test).
- **HUD**: flags/clock boxes hidden, team bars as outline + scanlines, wind arrow green, all texts green EGA.
- Shots: `shots/o05.png` (style 1), `o06-textured-map-style2.png` (rope with afterglow), `o08-rope-bungee.png`.

## Open after the milestone

- Live test: detail key cycles styles? performance of the land pass (full map every 100 ms)?
- Umlauts in W:A messages ("Sch"sse") – EGA font gets W:A's charset, needs a map (also in wkGORILLAdotBAS).
- Bottom right: a colourful W:A icon (not via DrawScaled – other path), bubbles/skdsmoke/wormhit1 unmapped (hidden).
- Glow budget hit often on busy screens (log) – maybe fewer points per worm, or no glow for worms standing still.
- Ideas: beam brightness by speed (woscope-style), CRT vignette/round tube mask, sweep line, "ink" phosphor colour options (amber P3, white P4).
