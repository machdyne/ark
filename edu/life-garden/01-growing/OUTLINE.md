# Outline: Growing

Part `01-growing` of `life-garden`, Growing Food: 7 units, 24 lessons. This file has no number, so learn ignores it. Each lesson uses exactly the file name and objective below; the keywords are the terms the lesson teaches, each defined in bold in the step where it first appears. The course is a Life course (`level = life`, class A): no standard codes.

The map's row has 6 topics; the addendum's 8 topics are grouped into 7 units here: compost goes with soil (it is what you add to soil), and seasons and climate come last, as the addendum orders them. A unit before `07-seasons` may say "frost" as an everyday word (ice on a cold night, which kills tender plants) and "after the last frost of spring", but not "frost date", "hardiness zone" or "growing season".

## Readers and words

- Ages 8 and up: sentences of 15 words or fewer, everyday words, one new term a step, "you", present tense, numbers as digits.
- US units first, metric alongside: "1 inch (2.5 cm)", "32°F (0°C)".
- Everyday words the learner knows: plant, seed, leaf, stem, root, flower, fruit, water, sun, rain, dirt, insect, worm, bee, garden, vegetable.
- Terms of the course, in order: photosynthesis, nutrient, shoot, root hair, full sun, partial shade, particle, silt, soil texture, jar test, loam, organic matter, compost, decompose, greens, browns, seed coat, embryo, germinate, germination, sow, seedling, seed leaf, true leaf, transplant, hardening off, rain gauge, wilt, mulch, weed, spacing, thinning, stake, trellis, tendril, cool-season crop, warm-season crop, tuber, seed potato, herb, pest, aphid, hand-picking, row cover, companion planting, pollen, pollination, pollinator, last frost date, first frost date, growing season, hardiness zone, perennial, annual.
- Do not use any of them before the lesson that teaches it (`terms.py`).

## Safety (class A level)

- Wash your hands after working with soil or compost (a `warn` in `02-soil/01`, repeated in `02-soil/04`).
- Some plant parts are poisonous: potato leaves and stems, green potatoes, tomato leaves and stems, rhubarb leaves. Say "do not eat" plainly, with no doses (a `warn` in `05-growing/04`).
- No pesticide recipes. Hand-picking, a jet of water, barriers.
- Companion planting only as "many gardeners find"; never as proven.

## Sources

Only names the author is sure of: the USDA Plant Hardiness Zone Map (USDA Agricultural Research Service, 2023); university extension services by name (University of Minnesota Extension, Colorado State University Extension, and the like) and their vegetable gardening guides, without invented page titles; seed packets' instructions as the learner's own source ("the packet says"). No zone map from memory; no frost dates for places.

## Figures

Figure procedures go in `lib/gd.scm`, every name starting with `gd-` (under 7 KB):

- `gd-ground` -- a band of soil (pattern 'earth) under a line for the surface, with air above;
- `gd-seed` -- a seed (an oval in ink);
- `gd-sprout` -- a plant at a stage: a seed, a root, a shoot, seed leaves, true leaves;
- `gd-jar` -- a jar with layers of sand, silt and clay, labelled;
- `gd-pile` -- a compost pile in layers of greens and browns, labelled;
- `gd-weeks` -- a calendar row of weeks or months with marks and labels.

Built-in procedures that suit the part: `grid`, `dot-array`, `ruler`, `bar-chart`, `label`, `caption`.

## 01-needs/ -- What plants need

Name what a plant needs to grow, what its parts do, and pick a sunny spot.

1. `01-what-plants-need.md` -- Name the 5 things a plant needs: light, water, air, soil and nutrients, and say that a plant makes its own food from light.  
   Keywords: "photosynthesis", "nutrient".
2. `02-roots-and-shoots.md` -- Say what roots, stems and leaves each do for the plant.  
   Keywords: "shoot (of a plant)", "root hair".
3. `03-sun-and-a-spot.md` -- Tell full sun from partial shade and choose a spot for a vegetable garden.  
   Keywords: "full sun", "partial shade".

## 02-soil/ -- Soil and compost

Tell sandy, silty and clay soil apart, test soil in a jar, and make compost to feed it.

1. `01-sand-silt-clay.md` -- Tell sand, silt and clay apart by the size of their grains and how they feel.  
   Keywords: "particle", "silt", "soil texture".
2. `02-jar-test.md` -- Do a jar test and read its layers.  
   Keywords: "jar test", "loam".
3. `03-organic-matter.md` -- Explain what organic matter and compost do for any soil.  
   Keywords: "organic matter", "compost".
4. `04-making-compost.md` -- Build a compost pile from greens and browns, keep it damp and turn it.  
   Keywords: "decompose", "greens (in compost)", "browns (in compost)".

## 03-seeds/ -- Seeds and seedlings

Sow a seed at the right depth, and raise it to a young plant ready to go outside.

1. `01-inside-a-seed.md` -- Name the parts of a seed and what a seed needs to germinate.  
   Keywords: "seed coat", "embryo (of a seed)", "germinate", "germination".
2. `02-sowing-depth.md` -- Sow a seed at about 2 to 3 times its width deep, as seed packets say.  
   Keywords: "sow".
3. `03-seedlings.md` -- Tell seed leaves from true leaves and know when a seedling can be transplanted.  
   Keywords: "seedling", "seed leaf", "true leaf", "transplant".
4. `04-hardening-off.md` -- Harden off seedlings over about 1 to 2 weeks before planting them out.  
   Keywords: "hardening off".

## 04-water/ -- Water

Give plants the right amount of water at the right time, and keep it in the soil.

1. `01-how-much-water.md` -- Measure water with a rain gauge against the rule of thumb of about 1 inch a week.  
   Keywords: "rain gauge".
2. `02-when-to-water.md` -- Decide when to water by feeling the soil, and water deeply at the base of the plant.  
   Keywords: "wilt".
3. `03-mulch.md` -- Use mulch to keep water in the soil and weeds down.  
   Keywords: "mulch", "weed (plant)".

## 05-growing/ -- Growing crops

Space, thin and support plants, and grow 8 easy crops.

1. `01-spacing-and-thinning.md` -- Space plants as the packet says and thin seedlings to that spacing.  
   Keywords: "spacing (of plants)", "thinning (seedlings)".
2. `02-supports.md` -- Give climbing and tall plants a stake, a cage or a trellis.  
   Keywords: "stake (for plants)", "trellis", "tendril".
3. `03-quick-crops.md` -- Grow beans, peas, lettuce and radishes, and tell cool-season crops from warm-season crops.  
   Keywords: "cool-season crop", "warm-season crop".
4. `04-potatoes-tomatoes-squash.md` -- Grow potatoes, tomatoes, squash and herbs, and know which parts not to eat.  
   Keywords: "tuber", "seed potato", "herb".

## 06-pests/ -- Pests and helpers

Protect crops from pests without poisons, and welcome the animals that help.

1. `01-pests.md` -- Find common pests and remove them by hand-picking or a jet of water.  
   Keywords: "pest", "aphid", "hand-picking".
2. `02-barriers.md` -- Keep pests off with barriers, and know what gardeners say about companion planting.  
   Keywords: "row cover", "companion planting".
3. `03-helpers.md` -- Explain how ladybugs and bees help a garden, and how to keep them.  
   Keywords: "pollen", "pollination", "pollinator".

## 07-seasons/ -- Seasons and climate

Use your local frost dates and hardiness zone to decide what to plant and when.

1. `01-frost-dates.md` -- Explain last and first frost dates and the growing season between them.  
   Keywords: "last frost date", "first frost date", "growing season".
2. `02-hardiness-zones.md` -- Explain what a USDA hardiness zone measures and what it is for.  
   Keywords: "hardiness zone", "perennial", "annual (plant)".
3. `03-planting-calendar.md` -- Plan when to sow and plant each crop by counting weeks from the last frost date.  
   Keywords: (none new).
