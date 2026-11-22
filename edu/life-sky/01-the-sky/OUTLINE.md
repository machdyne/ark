# Outline: The sky

Part `01-the-sky` of `life-sky`, Stargazing (ages 8+, class A): 5 units, 16 lessons. This file has no number, so learn ignores it. Each lesson has exactly the file name, objective and keywords below; the keywords are the terms the lesson teaches, each defined in bold in the step where it first appears. `level = life`: no standard codes.

## Figures

The part's own procedures are in `lib/sk.scm`, every name starting with `sk-` (under 7 KB):

- `sk-star x y mag` -- a star as an ink disc, bigger for a brighter star (a smaller magnitude).
- `sk-xy st ra0 dec0 cx cy s` -- a star `(ra-hours dec-degrees mag)` on a flat chart with north up and east to the left, as star charts show the sky; `s` units a degree.
- `sk-chart stars lines ra0 dec0 cx cy s` -- draws a constellation's lines (grey) and its stars; returns the points.
- `sk-pxy st lst cx cy s` -- the northern sky seen facing north, round the pole: `lst` is the hour (sidereal time) that turns the sky.
- `sk-pchart stars lines lst cx cy s` -- a constellation on that chart.
- `sk-moon cx cy r e` -- the Moon as seen from the northern hemisphere, `e` degrees round its orbit from new (0) to full (180).
- `sk-moon-top cx cy r a` -- the Moon from above, its half lit from the Sun on the left.
- the star lists `sk-dipper`, `sk-cas`, `sk-polaris`, `sk-orion`, `sk-tri`, `sk-crux`, `sk-cen`, and their lines.

Every star is placed from its right ascension and declination (J2000, The Bright Star Catalogue), so each shape is the one on star charts. Only constellations whose bright stars are certain are drawn: the Big Dipper, Polaris, Cassiopeia, Orion and Sirius, the Summer Triangle, the Southern Cross and its pointers.

Built-in procedures that suit the part: `label`, `caption`, `arrow`, `line`, `ring`, `circle`, `arc`, `poly`, `rect`.

## Words

- Ages 8+: short sentences (15 words or fewer where possible), "you", present tense, numbers as digits, US units with metric alongside.
- Everyday words, not keywords: sky, star, Sun, Moon, Earth, night, east, west, north, south, horizon, shadow, telescope, binoculars, month, year.
- Do not use "planet" before 04-planets/01 (say "Earth"); do not name a constellation or star before its lesson; "phase" waits for 03-the-moon/02.
- Phase names are right for the northern hemisphere; say that south of the equator the Moon looks flipped.
- Never look at the Sun: a `warn` wherever the Sun, eclipses, binoculars or telescopes come up.

## 01-sky-motion/ -- The sky's motion

Explain why the sky turns, why Polaris stays put, and why the stars change with the seasons.

1. `01-earth-turns.md` -- Explain that Earth's turning makes the Sun and stars rise in the east and set in the west.  
   Keywords: "axis (of Earth)", "rotation (of Earth)".
2. `02-pole-star.md` -- Find the pole star's place in the sky and explain why the other stars circle round it.  
   Keywords: "pole star", "Polaris", "degree (of angle)", "latitude", "circumpolar".
3. `03-seasons.md` -- Explain why different stars are out in the evening in different seasons.  
   Keywords: "orbit".

## 02-constellations/ -- Finding your way

Find the best-known star patterns and use them to find other stars.

1. `01-constellations.md` -- Say what a constellation and an asterism are, and find the Big Dipper.  
   Keywords: "constellation", "asterism", "Big Dipper", "Ursa Major".
2. `02-pointer-stars.md` -- Use the pointer stars of the Big Dipper to find Polaris, and find Cassiopeia across from it.  
   Keywords: "pointer stars", "Cassiopeia".
3. `03-orion.md` -- Find Orion and its belt, and follow the belt to Sirius.  
   Keywords: "Orion", "Betelgeuse", "Rigel", "Orion's Belt", "Sirius".
4. `04-summer-triangle.md` -- Find the Summer Triangle of Vega, Deneb and Altair.  
   Keywords: "Summer Triangle", "Vega", "Deneb", "Altair".
5. `05-southern-cross.md` -- Find the Southern Cross and its pointers, and use them to find south.  
   Keywords: "Southern Cross", "Alpha Centauri".

## 03-the-moon/ -- The Moon

Explain the Moon's light, its phases, its month and eclipses.

1. `01-moon-orbit.md` -- Explain that the Moon shines with the Sun's light and goes round Earth, always with the same face to us.  
   Keywords: "far side (of the Moon)".
2. `02-phases.md` -- Name the Moon's phases and explain them by the Moon's orbit, not Earth's shadow.  
   Keywords: "phase (of the Moon)", "new moon", "crescent", "first quarter", "gibbous", "full moon", "last quarter".
3. `03-lunar-month.md` -- Say how long the phases take and tell a waxing Moon from a waning one.  
   Keywords: "waxing", "waning", "lunar month".
4. `04-eclipses.md` -- Explain lunar and solar eclipses and how to watch them safely.  
   Keywords: "eclipse", "lunar eclipse", "solar eclipse", "solar viewer".

## 04-planets/ -- The planets

Tell planets from stars and know the five you can see by eye.

1. `01-wanderers.md` -- Explain that planets move against the stars, near the path of the Sun.  
   Keywords: "planet", "ecliptic".
2. `02-five-planets.md` -- Recognize Mercury, Venus, Mars, Jupiter and Saturn by where and how they shine. No positions for dates.  
   Keywords: "morning star", "evening star".

## 05-looking/ -- Looking

Get your eyes and your tools ready to see the most, safely.

1. `01-dark-eyes.md` -- Let your eyes get used to the dark and keep them that way.  
   Keywords: "dark adaptation", "light pollution", "averted vision", "Milky Way".
2. `02-binoculars.md` -- Use binoculars before a telescope, and never point either at the Sun.  
   Keywords: "magnification".

## Sources

NASA (Moon phases, eclipses and eclipse safety, the planets); the IAU (the 88 constellations and their names); The Bright Star Catalogue (Hoffleit and Warren, 5th revised edition, Yale University Observatory, 1991) for star positions and magnitudes.
