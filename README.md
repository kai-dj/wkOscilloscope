# wkOscilloscope

A just-for-fun WormKit module for **Worms Armageddon 3.8.1**: it draws the game like an **oscilloscope** –
green beams on black. The land is an outline, worms are small vector figures, everything that moves leaves a
fading afterglow. W:A keeps doing all the game logic underneath.

> **Alpha, built in an afternoon.** It might stay exactly like this and never get an update. The author actually
> likes playing it like this.

![Rope swing with afterglow](docs/rope-afterglow.png)
![Team marks in front of the names](docs/team-marks.png)

## Install

1. W:A 3.8.1 with WormKit modules enabled (Options → Advanced → *Load WormKit modules*).
2. Unzip the release into the W:A folder: `wkOscilloscope.dll`, `wkOscilloscope.ini` and the folder
   `wkOscilloscope\` (mapping table, font, a tiny placeholder sheet).
3. Start a game. `wkOscilloscope.log` says what was found and hooked.

Turn it off with `Enabled=0` in the ini. Use one "look" module at a time (wkGORILLAdotBAS, wkWormsOne, zoom or
renderer modules draw the same things). wkHatFun hats become a two-stroke top hat.

## What it does

- **Land:** only its outline (craters get new edges). Display only – the land itself is not changed.
- **Worms:** an outline figure – tail behind, head with eye and mouth in front, so you see where it looks. Breathes,
  wiggles, rolls, bounces when it wins. Aiming: a dashed beam from the head that grows while you charge, plus an
  "Angle / Velocity" readout.
- **Teams:** everything is one colour, so each team has a mark – the worm's pupil and the sign in front of every worm
  and team name: • ♦ x | " ▲ (the team list at the bottom doubles as the legend).
- **Objects:** projectiles as circles, mines, drums, crates, explosion rings that grow with the blast, gas as dashed
  rings, flickering flames, graves as crosses, a vector mouse arrow.
- **Afterglow:** every moving beam fades out over a few frames – swinging ropes, flying worms, shells. Static lines
  don't glow (W:A's render queue is small; see the notes).
- **Water:** a beam at the surface. **HUD:** team bars as outlines with scanlines, wind arrow, all texts green.
- **Styles** – W:A's detail key (+/−) cycles them:
  0 outline + flat water · 1 outline + running sine water · 2 land filled with a faint afterglow green (default) ·
  3 dim outline + depth lines.

Settings (colour, afterglow length, halo, worm size, outline width, start style) are in `wkOscilloscope.ini`.

## Fair play

It hides and replaces most of W:A's graphics. That is no advantage – but to keep it honest it **announces itself**
in every online lobby you are in (greentext) and in the game chat at the start of each online game. The MIT licence
allows you to remove that. Please don't.

## How it was made

A fork of [wkGORILLAdotBAS](https://github.com/kai-dj/wkGORILLAdotBAS) (→ wkWormsOne → wkMinimal). Everything is
drawn with W:A's own polyline command (the one for the ninja rope); 8 shades of green live in the map's palette, which
the module owns anyway. Research notes: [docs/research-notes.md](docs/research-notes.md).

## Known issues / not yet

- Switching styles with the detail key flashes W:A's blue sky for a moment.
- Umlauts in W:A's messages are wrong (font charset) – a fix for all modules is planned.
- On very busy screens the afterglow gets shorter (budget, see the log).
- Only tested with W:A 3.8.1 (CD build) under Wine.
