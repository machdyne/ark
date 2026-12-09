# Outline: Geometry and statistics

Part `04-geometry-statistics` of `math-6`, Grade 6 Math: 7 units, 35 lessons. This file has no number, so learn ignores it. Write each lesson with exactly the file name, objective and standards below; the keywords are the terms the lesson teaches, each defined in bold in the step where it first appears. The course `needs` math-5, which needs math-4 and math-3: every term they teach and every term parts 1-3 teach is known (list at the end) and is not taught again; a one-line reminder is fine.

The four parts of math-6 are written at the same time by four authors. Parts 1-3 are being written tonight too: rely only on the terms listed at the end and the skills named under "Skills this part uses from parts 1-3", which their outlines promise. This is the last part: no later part of math-6 depends on it.

## Standards in this part

CCSS grade 6 (codes as the standard numbers them; the meaning in short):

- `6.G.A.1` -- find the area of right triangles, other triangles, special quadrilaterals and polygons by composing into rectangles or decomposing into triangles and other shapes; apply these techniques to real-world and mathematical problems.
- `6.G.A.2` -- find the volume of a right rectangular prism with fractional edge lengths by packing it with unit cubes of the appropriate unit fraction edge lengths, and show that the volume is the same as multiplying the edge lengths; apply V = lwh and V = bh to find volumes of right rectangular prisms with fractional edge lengths in real-world and mathematical problems.
- `6.G.A.3` -- draw polygons in the coordinate plane given coordinates for the vertices; use coordinates to find the length of a side joining points with the same first coordinate or the same second coordinate; apply these techniques to real-world and mathematical problems.
- `6.G.A.4` -- represent three-dimensional figures using nets made up of rectangles and triangles, and use the nets to find the surface area of these figures; apply these techniques to real-world and mathematical problems.
- `6.SP.A.1` -- recognize a statistical question as one that anticipates variability in the data related to the question and accounts for it in the answers: "How old am I?" is not a statistical question, but "How old are the students in my school?" is.
- `6.SP.A.2` -- understand that a set of data collected to answer a statistical question has a distribution which can be described by its center, spread and overall shape.
- `6.SP.A.3` -- recognize that a measure of center for a numerical data set summarizes all of its values with a single number, while a measure of variation describes how its values vary with a single number.
- `6.SP.B.4` -- display numerical data in plots on a number line, including dot plots, histograms and box plots.
- `6.SP.B.5` -- summarize numerical data sets in relation to their context, such as by:
- `6.SP.B.5a` -- reporting the number of observations;
- `6.SP.B.5b` -- describing the nature of the attribute under investigation, including how it was measured and its units of measurement;
- `6.SP.B.5c` -- giving quantitative measures of center (median and/or mean) and variability (interquartile range and/or mean absolute deviation), and describing any overall pattern and any striking deviations from the overall pattern with reference to the context in which the data were gathered;
- `6.SP.B.5d` -- relating the choice of measures of center and variability to the shape of the data distribution and the context in which the data were gathered.

Scope: areas of triangles, parallelograms, other quadrilaterals and polygons made of them, with whole-number, fraction and decimal lengths; no circles (grade 7). Polygons in all four quadrants with integer coordinates (halves allowed in real-world problems); side lengths only along a grid line (same x- or same y-coordinate), never slanted. Volume only of rectangular prisms, with fraction edges in halves, thirds or quarters. Nets only of rectangular prisms (cubes included), triangular prisms and pyramids with a square or triangular base; every length a net needs, including the height of each triangle, is given (no Pythagorean theorem, grade 8). Data sets of 5 to 20 values, whole numbers or one decimal place, in contexts a grade 6 learner knows; means that end within 2 decimal places, or rounded to a stated place.

## Figures

Your own figure procedures go in `lib/m6p4.scm` only, every name starting with `m6p4-`. Keep that file under 6 KB (the course has 24 KB for all four parts). Do not edit the other parts' lib files. You may copy procedures from math-5's `lib/m5p4.scm` (`m5p4-box`, `m5p4-boxo`, `m5p4-plane`, `m5p4-plot`, `m5p4-right`, `m5p4-shape`, `m5p4-tick`, `m5p4-table`...) and `lib/m5p3.scm` (`m5p3-tile`...) into yours, renamed with your prefix.

Built-in procedures that suit this part (learn_figures.md, "The library"):

- `poly`, `line`, `frame`, `dot` -- triangles, parallelograms and polygons; a height drawn as a dashed or thin line with a right-angle mark; nets as rectangles and triangles side by side
- `grid` -- shapes on a grid of unit squares; a unit cube cut into cubes of edge 1/2 (seen from the front)
- `graph`, `gx`, `gy`, `graph-axes`, `plot-point` -- polygons in the four-quadrant plane (`graph` with xmin and ymin below 0)
- `number-line`, `nl-mark` -- the number line under a dot plot or a box plot, the mean as a balance point, distances from the mean
- `bar-chart` -- not for histograms (a bar chart's bars stand apart and name categories); draw histograms with your own procedure
- `label`, `caption`

Procedures you may want to write in `lib/m6p4.scm` (suggestions; name them as you like, with the prefix):

- `m6p4-height` -- a triangle or parallelogram with its base marked and its height drawn at a right angle to the base (outside the shape for an obtuse triangle, with the base extended by a thin line)
- `m6p4-box` -- a rectangular prism in an oblique drawing (from `m5p4-box`), with an option for cubes of edge 1/2 or 1/3
- `m6p4-net` -- a net from a list of rectangles and triangles, fold lines thin, outline thick, each face labelled with its size
- `m6p4-dots` -- a dot plot: a number line with stacked dots over each value, to scale
- `m6p4-boxplot` -- a box plot above a number line: whiskers to the least and greatest values, a box from the lower to the upper quartile, a line at the median, the five values labelled when asked
- `m6p4-hist` -- a histogram: bars of equal width touching each other over equal intervals, a vertical scale of counts, the intervals named below

Every figure is to scale where it shows a measure: a triangle with base 6 and height 4 is drawn 6 by 4; a height meets the base at a right angle; a point (-3, 2) is 3 grid lines left of the origin and 2 up; a dot plot's and a box plot's number lines are evenly spaced; a histogram's bar heights are the counts. An oblique drawing of a prism shows the edges going back shorter and slanted: say once that it is a drawing of a solid.

## Words

- Uses from parts 1-3 (list at the end), in particular: unit rate, percent, converting units (part 1); absolute value, negative number, rational number, the four quadrants, reflection (part 2); squared, cubed, variable, algebraic expression, substitute, solution, equivalent expressions (part 3).
- Uses from math-5, math-4 and math-3 (list at the end), in particular: area, unit square, square unit, side length, perimeter, polygon, quadrilateral, parallelogram, rhombus, right triangle, right angle, perpendicular, parallel, decompose, formula, volume, solid figure, unit cube, cubic unit, rectangular prism, face, edge, base (of a prism), coordinate plane, ordered pair, coordinate, x-axis, y-axis, origin, quadrant, line plot (everyday), key (of a graph), scale (of a graph), attribute, estimate, round.
- Everyday words, not keywords: shape, side, corner, vertex and vertices (of a polygon: math-4 taught "vertex (of an angle)"; say once that the corners of a polygon are its vertices), triangle, rectangle, square, cube, layer, fold, wrap, cover, data, value, survey, question, count, least, greatest, middle, half, center, spread, shape (of data), peak, gap, tail.
- **Base, height, prism, gap, peak and spread are everyday words or earlier keywords.** Define each in bold where this part gives it its exact meaning, but **do not list them as keywords**: the **base** and the **height** of a parallelogram in 01-area/01 (the height is the distance between the base and the opposite side, measured at a right angle to the base; any side can be the base) and of a triangle in 01-area/02; a **prism** in 04-surface-area/02 (a solid with two matching, parallel faces, its bases, joined by rectangles); **spread** in 05-data/04; **gap** and **peak** in 05-data/05.
- A term is used only after the lesson that teaches it, also inside this part: do not say "composite figure" before 01-area/05, "net" before 04-surface-area/01, "triangular prism" or "pyramid" before 04-surface-area/02, "surface area" before 04-surface-area/03, "statistical question" or "variability" before 05-data/01, "observation" before 05-data/02, "dot plot" before 05-data/03, "distribution" before 05-data/04, "cluster", "outlier", "symmetric" or "skewed" before 05-data/05, "measure of center" or "median" before 06-center/01, **"mean" or "means" in any sense before 06-center/02** (in units 01-05, "this means" becomes "so" or "that is"; "meaning" and "meant" are fine), "measure of variation" or "range" before 07-variation/01, "mean absolute deviation" before 07-variation/02, "quartile" or "interquartile range" before 07-variation/03, "box plot" or "five-number summary" before 07-variation/04, "histogram" or "frequency" before 07-variation/05.
- **The times sign**: x is a letter (part 3). Never write "x" for times in prose; write products in formulas (`$6 * 4$`), in words, or with the raised dot · in plain text ("6 · 4"). Formulas as CCSS writes them: `$A = b * h$` or `$A = bh$`, `$A = (1/2)bh$`, `$V = lwh$`, `$V = bh$` with b the area of the base (the letter l is CCSS's: keep it in V = lwh, and say once that l is the length), `$V = s^3$`, and the surface area of a cube `$6s^2$`. Do not use "squared" for units: write "square centimeters", "cubic feet".
- **Area by decomposing**: every area formula is shown first by cutting and moving or doubling a shape (a parallelogram cut and moved into a rectangle; two copies of a triangle make a parallelogram), then used. The height of a triangle can fall outside it (obtuse triangles): show it. The slanted side of a parallelogram is not its height: use it as a distractor. Do not use the names "trapezoid", "trapezium" or "kite": say "a quadrilateral with one pair of parallel sides" and decompose it.
- **Volume with fraction edges** (6.G.A.2): a cube with edges 1/2 unit long has a volume of 1/8 cubic unit, because 8 of them fill a unit cube; a prism 2 1/2 by 1 by 1 1/2 holds 5 · 2 · 3 = 30 such cubes, 30/8 = 3 3/4 cubic units, the same as 2 1/2 · 1 · 1 1/2.
- **Nets and surface area**: a net folds into the solid with no gaps or overlaps; the **surface area** is the total area of all its faces, in square units. Volume and surface area are different measures: use one for the other as a distractor.
- **Statistics vocabulary**: a **statistical question** expects answers that vary; the data's **distribution** is how its values are spread over the number line, described by center, spread and shape. The **mean** is the sum of the values divided by how many there are; the **median** is the middle value in order (the mean of the 2 middle values for an even count -- teach that in 06-center/02, after the mean; 06-center/01 uses odd counts only). Say that the mean is one kind of average and that people use "average" loosely; use "mean" in questions. The **range** is the greatest value minus the least.
- **Mean absolute deviation** (MAD): the mean of the distances (absolute values) of the values from the mean. Compute it with python3 (fractions.Fraction) and give it exactly or rounded to a stated place.
- **Quartiles**: say in 07-variation/03 which method the course uses: the lower quartile is the median of the lower half and the upper quartile the median of the upper half, **leaving out the median when the count is odd**; say that some books and calculators use other methods and can give slightly different quartiles. The interquartile range is the upper quartile minus the lower quartile. Compute every quartile with python3 by this method.
- **Box plots**: whiskers go to the least and the greatest values (no outlier rule; the 1.5 x IQR rule is beyond grade 6). The **five-number summary** is the least value, the lower quartile, the median, the upper quartile and the greatest value.
- **Histograms**: the intervals are equal in width and touch; say which interval a value on a boundary goes into (with whole numbers, name the intervals "60-69", "70-79"); the bar heights are frequencies (counts). A histogram does not show the single values, so you cannot read the median or the mean exactly from it.
- **Outliers** are values far from the rest; at grade 6 say so in words, without a rule. Mean or median: the median is less affected by an outlier and suits skewed data; the mean uses every value and suits roughly symmetric data. Say "usually", not "always".
- **Data** in examples: made-up data in plausible contexts need no source; real data (a population, a record) need a source (US Census Bureau, NOAA, NASA...) or must be left out. Report the number of observations, what was measured, how, and in which units (6.SP.B.5a, 5b).
- **Ordered pairs** in prose, "(-3, 2)", never inside `$...$`.
- **Units** in prose and in `(unit "...")`, never inside formulas: `(unit "square cm")`, `(unit "square ft")`, `(unit "cubic in")`, `(unit "cubic units")`.
- **Typed answers**: decimals as `text` checks accepting "0.75" and ".75" (and "0.750" where trailing zeros are not wrong), one string per `(accept ...)`, at most 8; fractions and mixed numbers as in math-5 (a `number` check reads 3 3/4, 15/4 and 3.75 alike: use it where all three are right); negative coordinates accept "-3" and the minus forms learn takes.
- **Numbers**: commas in prose for 4 or more digits; no commas inside formulas, `(from ...)`, `(true ...)` and `(answer ...)`. `$(1/2) * 6 * 4$` with brackets round the fraction. Check every claim with python3.
- Grade 6 words: sentences of 20 words or fewer, one new term a step, "you", present tense, numbers as digits, US spelling and units, metric alongside where it fits.

## 01-area/ -- Area of triangles, quadrilaterals and polygons

Find the area of parallelograms, triangles, other quadrilaterals and polygons by composing and decomposing them. Standards: 6.G.A.1.

1. `01-parallelograms.md` -- Find the area of a parallelogram by cutting off a triangle and moving it to make a rectangle, and use A = bh with its base and height.  
   Standards: "6.G.A.1". Keywords: (none new).
2. `02-right-triangles.md` -- Find the area of a right triangle as half of a rectangle, A = (1/2)bh, such as a right triangle whose sides at the right angle are 6 and 4 units long has an area of 12 square units.  
   Standards: "6.G.A.1". Keywords: (none new).
3. `03-any-triangle.md` -- Find the area of any triangle as half of a parallelogram made of two copies of it, with the height inside or outside the triangle.  
   Standards: "6.G.A.1". Keywords: (none new).
4. `04-quadrilaterals.md` -- Find the area of a rhombus and of a quadrilateral with one pair of parallel sides by cutting it into triangles and rectangles.  
   Standards: "6.G.A.1". Keywords: (none new).
5. `05-polygons.md` -- Find the area of a composite figure by cutting it into rectangles and triangles, or by subtracting a part from a larger rectangle.  
   Standards: "6.G.A.1". Keywords: "composite figure".
6. `06-missing-lengths.md` -- Find a missing base or height from an area by writing and solving an equation, such as a triangle with area 15 square units and base 6, so 3h = 15 and h = 5.  
   Standards: "6.G.A.1". Keywords: (none new).
7. `07-area-problems.md` -- Solve real-world area problems with triangles and polygons and fraction or decimal lengths, such as the paint for a wall with a triangular top.  
   Standards: "6.G.A.1". Keywords: (none new).

## 02-coordinate-polygons/ -- Polygons in the coordinate plane

Draw polygons from the coordinates of their vertices in all four quadrants, and find side lengths, perimeters and areas. Standards: 6.G.A.3, 6.G.A.1.

1. `01-polygons-in-the-plane.md` -- Draw a polygon by plotting its vertices in the four quadrants and joining them in order, such as (-3, 2), (4, 2), (4, -1) and (-3, -1).  
   Standards: "6.G.A.3". Keywords: (none new).
2. `02-side-lengths.md` -- Find the length of a side joining two vertices with the same x-coordinate or the same y-coordinate from their coordinates, such as (-3, 2) to (4, 2) is 3 + 4 = 7 units.  
   Standards: "6.G.A.3". Keywords: (none new).
3. `03-perimeter-and-area.md` -- Find the perimeter and the area of rectangles and the area of right triangles drawn in the coordinate plane from their vertices' coordinates.  
   Standards: "6.G.A.3", "6.G.A.1". Keywords: (none new).
4. `04-plane-problems.md` -- Solve real-world problems with polygons in the coordinate plane, such as the fence around a garden drawn on a map grid, and find a missing vertex of a rectangle.  
   Standards: "6.G.A.3". Keywords: (none new).

## 03-volume/ -- Volume with fraction edges

Find the volume of rectangular prisms with fraction edge lengths by packing them with small cubes and with V = lwh and V = bh. Standards: 6.G.A.2.

1. `01-fraction-cubes.md` -- Show that 8 cubes with edges 1/2 unit long fill a unit cube, so each has a volume of 1/8 cubic unit, and that 27 cubes with edges 1/3 unit fill it too.  
   Standards: "6.G.A.2". Keywords: (none new).
2. `02-packing-prisms.md` -- Find the volume of a rectangular prism with fraction edges by packing it with cubes of edge 1/2 and counting them, and show it equals the product of the edge lengths.  
   Standards: "6.G.A.2". Keywords: (none new).
3. `03-volume-formulas.md` -- Use V = lwh and V = bh to find the volume of a rectangular prism with fraction or decimal edges, such as 2 1/2 by 1 by 1 1/2 is 3 3/4 cubic units.  
   Standards: "6.G.A.2". Keywords: (none new).
4. `04-volume-problems.md` -- Solve real-world volume problems with fraction edges, including finding a missing edge by dividing, such as the height of a box with volume 6 cubic feet and base 2 1/2 square feet.  
   Standards: "6.G.A.2". Keywords: (none new).

## 04-surface-area/ -- Nets and surface area

Represent prisms and pyramids with nets of rectangles and triangles, and use the nets to find surface areas. Standards: 6.G.A.4, 6.G.A.2, 6.EE.A.2c.

1. `01-nets.md` -- Tell whether a flat pattern of rectangles is a net that folds into a given rectangular prism or cube, and draw a net for one.  
   Standards: "6.G.A.4". Keywords: "net (of a solid)".
2. `02-prisms-and-pyramids.md` -- Name triangular prisms and pyramids with square and triangular bases, and match each one with its net of rectangles and triangles.  
   Standards: "6.G.A.4". Keywords: "triangular prism", "pyramid (solid)".
3. `03-surface-area.md` -- Find the surface area of a rectangular prism by adding the areas of the faces in its net, and of a cube as 6s^2.  
   Standards: "6.G.A.4", "6.EE.A.2c". Keywords: "surface area".
4. `04-surface-area-triangles.md` -- Find the surface area of a triangular prism and of a pyramid from a net with every length given, such as a square pyramid with base 4 and triangles of height 5.  
   Standards: "6.G.A.4". Keywords: (none new).
5. `05-surface-or-volume.md` -- Decide whether a real-world problem needs surface area or volume, such as wrapping a box or filling it, and solve it with the right units.  
   Standards: "6.G.A.4", "6.G.A.2". Keywords: (none new).

## 05-data/ -- Statistical questions and distributions

Recognize statistical questions, describe a data set, show it in a dot plot, and describe its distribution by center, spread and shape. Standards: 6.SP.A.1, 6.SP.A.2, 6.SP.B.4, 6.SP.B.5a, 6.SP.B.5b, 6.SP.B.5c.

1. `01-statistical-questions.md` -- Tell a statistical question from one with a single answer, such as "How old are the students in my school?" and "How old am I?", by whether the answers vary.  
   Standards: "6.SP.A.1". Keywords: "statistical question", "variability".
2. `02-describing-data.md` -- Describe a data set by the number of observations, what was measured, how it was measured and in which units.  
   Standards: "6.SP.B.5a", "6.SP.B.5b". Keywords: "observation (in data)".
3. `03-dot-plots.md` -- Make and read a dot plot of a data set, with one dot for each value above a number line.  
   Standards: "6.SP.B.4". Keywords: "dot plot".
4. `04-distributions.md` -- Describe the distribution of a data set in a dot plot by where its center is, how spread out it is and its overall shape.  
   Standards: "6.SP.A.2". Keywords: "distribution (of data)".
5. `05-shape.md` -- Describe a distribution's shape with clusters, gaps, peaks and outliers, and tell symmetric from skewed distributions.  
   Standards: "6.SP.A.2", "6.SP.B.5c". Keywords: "cluster (in data)", "outlier", "symmetric (distribution)", "skewed".

## 06-center/ -- Measures of center

Find and interpret the median and the mean of a data set, and choose the better measure of center. Standards: 6.SP.A.3, 6.SP.B.5c, 6.SP.B.5d.

1. `01-median.md` -- Explain a measure of center as one number that sums up a data set, and find the median of a data set with an odd number of values.  
   Standards: "6.SP.A.3", "6.SP.B.5c". Keywords: "measure of center", "median".
2. `02-mean.md` -- Find the mean as the sum of the values divided by their number, as sharing equally, and find the median of a data set with an even number of values.  
   Standards: "6.SP.A.3", "6.SP.B.5c". Keywords: "mean (of data)".
3. `03-mean-as-balance.md` -- Explain the mean as the balance point of a dot plot, where the distances of the values below it add up to the distances above it.  
   Standards: "6.SP.B.5c". Keywords: (none new).
4. `04-mean-or-median.md` -- Show how an outlier changes the mean more than the median, and choose the measure of center that fits a data set's shape and context.  
   Standards: "6.SP.B.5d", "6.SP.B.5c". Keywords: (none new).

## 07-variation/ -- Measures of variation and data displays

Find the range, mean absolute deviation and interquartile range, show data in box plots and histograms, and summarize a data set in context. Standards: 6.SP.A.3, 6.SP.B.4, 6.SP.B.5c, 6.SP.B.5d.

1. `01-range.md` -- Explain a measure of variation as one number that tells how much the values vary, and find the range as the greatest value minus the least.  
   Standards: "6.SP.A.3". Keywords: "measure of variation", "range (of data)".
2. `02-mean-absolute-deviation.md` -- Find the mean absolute deviation as the mean of the distances of the values from the mean, and explain what a greater one says about the data.  
   Standards: "6.SP.B.5c". Keywords: "mean absolute deviation".
3. `03-quartiles.md` -- Find the lower and upper quartiles as the medians of the two halves of the data, leaving out the median when the count is odd, and the interquartile range between them.  
   Standards: "6.SP.B.5c". Keywords: "quartile", "interquartile range".
4. `04-box-plots.md` -- Make and read a box plot from a five-number summary, and read the median, the quartiles, the range and the interquartile range from it.  
   Standards: "6.SP.B.4". Keywords: "box plot", "five-number summary".
5. `05-histograms.md` -- Make and read a histogram with equal intervals, and say what it shows and what it hides, such as the single values.  
   Standards: "6.SP.B.4". Keywords: "histogram", "frequency (in data)".
6. `06-summarizing-data.md` -- Summarize a data set in context with its number of observations, a measure of center and a measure of variation chosen for its shape, and any striking departures from the pattern.  
   Standards: "6.SP.B.5c", "6.SP.B.5d". Keywords: (none new).

## Skills this part uses from parts 1-3

Parts 1-3 teach these; use them with a one-line reminder, never teach them again:

- From part 1 (`01-ratios-rates`): unit rates and converting units (04-rates/02, 06-converting-units), in 01-area/07, 03-volume/04 and 04-surface-area/05 (such as square feet of paint per can); percent (05-percent), optionally, to describe part of a data set ("40% of the values").
- From part 2 (`02-number-system`): the four quadrants and plotting points with negative and fraction coordinates (06-four-quadrants/01, 02), in 02-coordinate-polygons/01; distances between points with the same x- or y-coordinate from absolute values (06-four-quadrants/04), in 02-coordinate-polygons/02-04; absolute value as a distance (05-ordering-absolute-value/04), in 07-variation/02; dividing fractions (01-dividing-fractions/05, 06), in 03-volume/04; long division and dividing decimals (02-long-division, 03-decimal-operations/03-05), for means and mean absolute deviations.
- From part 3 (`03-expressions-equations`): exponents, "squared" and "cubed" (01-exponents/01, 02), in 03-volume (V = s^3) and 04-surface-area/03 (6s^2); variables and substituting into formulas (02-variables-expressions/01, 06, 07), for A = bh, A = (1/2)bh, V = lwh and V = bh; solving px = q (04-equations/03, 04), in 01-area/06 and 03-volume/04.

## Terms taught later

None: this is the last part of math-6. Grade 7 (math-7) teaches later words; do not use these here: "circumference", "pi", "radius", "diameter" (circles are grade 7), "cylinder", "cone", "sphere", "scale drawing", "scale factor", "proportional", "sample", "population" and "random sample" (in statistics), "probability", "mode" (of data), "slant height", "Pythagorean". Avoid also "improper fraction", "trapezoid", "trapezium", "kite" (as a shape name), "capacity", "repeating decimal", "function", "slope", "linear" and the signs >= and <= anywhere in the course.

## Terms taught before this part

From part 3 of math-6 (`03-expressions-equations`):

- squared, cubed (01-exponents); variable, algebraic expression, coefficient, substitute (a value) (02-variables-expressions); equivalent expressions, like terms (03-equivalent-expressions); solution (of an equation) (04-equations); independent variable, dependent variable (06-two-variables).

From part 2 of math-6 (`02-number-system`):

- reciprocal (01-dividing-fractions); long division (02-long-division); negative number, positive number, integer, opposite (of a number), rational number (04-negative-numbers); inequality, absolute value (05-ordering-absolute-value); reflection (in the plane) (06-four-quadrants).

From part 1 of math-6 (`01-ratios-rates`):

- greatest common factor, least common multiple (01-factors-multiples); ratio, equivalent ratios (02-ratios); ratio table, double number line (03-ratio-tables); rate, unit rate, unit price (of an item), constant speed (04-rates); percent (05-percent).

From math-5 (known; do not teach again):

- Part 1 (`01-place-value-decimals`): power of ten, exponent, thousandth (of a whole), compatible numbers.
- Part 2 (`02-decimal-operations-expressions`): expression (in math), numerical expression, evaluate, brackets (in math), braces (in math).
- Part 3 (`03-fractions`): unlike denominators, scaling.
- Part 4 (`04-measurement-geometry`): millimeter, ton, fluid ounce, pint, quart, gallon, volume, solid figure, unit cube, cubic unit, cubic centimeter, cubic inch, cubic foot, rectangular prism, face (of a solid), edge (of a solid), base (of a prism), coordinate plane, axis (of a graph), origin (of a graph), ordered pair, x-axis, y-axis, coordinate (of a point), x-coordinate, y-coordinate, quadrant, corresponding terms, equilateral triangle, isosceles triangle, scalene triangle, subcategory, hierarchy. (Defined in bold there but not keywords: mile, cup, height.)

From math-4 (known; do not teach again):

- Part 1 (`01-place-value-operations`): standard form, word form, expanded form, standard algorithm, inverse operation, area model, partial product, remainder, partial quotient, multiplicative comparison.
- Part 2 (`02-factors-patterns-fractions`): factor pair, divisible, common factor, common multiple, prime number, composite number, term (of a pattern), fifth (of a whole), tenth (of a whole), twelfth (of a whole), simplest form, benchmark fraction, common denominator, common numerator.
- Part 3 (`03-fractions-decimals`): decompose, like denominators, hundredth (of a whole), decimal, decimal point.
- Part 4 (`04-measurement-geometry`): kilometer, yard (unit of length), milliliter, weight, pound (unit of weight), ounce, formula, eighth inch, line segment, endpoint, ray (in geometry), angle, vertex (of an angle), acute angle, obtuse angle, perpendicular, parallel, degree (of an angle), straight angle, protractor, right triangle, acute triangle, obtuse triangle, parallelogram, line of symmetry. (Defined in bold there but not keywords: point, line, second.)

From math-3 (known; do not teach again):

- Multiplication and division: equal groups, multiplication, multiply, equation, factor (of a product), product (of numbers), array, row (of an array), column (of an array), tape diagram, division, divide, dividend, divisor, quotient, related facts, unknown factor, property (of multiplication), commutative property, associative property, parentheses, distributive property, multiple (of a number), multiplication table, round (a number), estimate, regroup, order of operations.
- Fractions: sixth (of a whole), eighth (of a whole), fraction, unit fraction, numerator, denominator, fraction strip, interval (on a number line), equivalent (fractions), half inch, mixed number, quarter inch.
- Measurement and geometry: a.m., p.m., elapsed time, mass, balance (for mass), gram, kilogram, liquid volume, liter, key (of a graph), scale (of a graph), area, unit square, square unit, square centimeter, square meter, square inch, square foot, side length, rectilinear figure, perimeter, polygon, attribute, right angle, quadrilateral, rhombus, category (of shapes).
