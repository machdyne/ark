# Outline: Ratios and rates

Part `01-ratios-rates` of `math-6`, Grade 6 Math: 6 units, 35 lessons. This file has no number, so learn ignores it. Write each lesson with exactly the file name, objective and standards below; the keywords are the terms the lesson teaches, each defined in bold in the step where it first appears. The course `needs` math-5, which needs math-4 and math-3: every term they teach is known (list at the end) and is not taught again; a one-line reminder is fine.

The four parts of math-6 are written at the same time by four authors. This part is the first: it uses nothing from the other parts of math-6, and it must not use the words they teach (list under "Terms taught later"). Parts 2, 3 and 4 rely on the skills listed under "Skills later parts use from this part": teach each one as its objective says.

## Standards in this part

CCSS grade 6 (codes as the standard numbers them; the meaning in short):

- `6.NS.B.4` -- find the greatest common factor of two whole numbers less than or equal to 100 and the least common multiple of two whole numbers less than or equal to 12; use the distributive property to express a sum of two whole numbers 1-100 with a common factor as a multiple of a sum of two whole numbers with no common factor, such as 36 + 8 = 4 x (9 + 2).
- `6.RP.A.1` -- understand the concept of a ratio and use ratio language to describe a ratio relationship between two quantities ("for every vote candidate A received, candidate C received nearly three votes").
- `6.RP.A.2` -- understand the concept of a unit rate a/b associated with a ratio a : b with b not 0, and use rate language in the context of a ratio relationship ("3/4 cup of flour for each cup of sugar"; "5 dollars per hamburger"). The standard's note: unit rates in grade 6 are limited to non-complex fractions.
- `6.RP.A.3` -- use ratio and rate reasoning to solve real-world and mathematical problems, by reasoning about tables of equivalent ratios, tape diagrams, double number line diagrams or equations.
- `6.RP.A.3a` -- make tables of equivalent ratios relating quantities with whole-number measurements, find missing values in the tables, and plot the pairs of values on the coordinate plane; use tables to compare ratios.
- `6.RP.A.3b` -- solve unit rate problems, including unit pricing and constant speed ("if it took 7 hours to mow 4 lawns, how many lawns could be mowed in 35 hours? At what rate were lawns being mowed?").
- `6.RP.A.3c` -- find a percent of a quantity as a rate per 100 (30% of a quantity means 30/100 times the quantity); solve problems that find the whole, given a part and the percent.
- `6.RP.A.3d` -- use ratio reasoning to convert measurement units; manipulate and transform units appropriately when multiplying or dividing quantities.

Scope: every number in this part is 0 or greater (negative numbers are part 2). The quantities in a ratio are whole numbers, or simple fractions and decimals in unit rates and conversions. A unit rate is a/b with whole numbers a and b (or decimals of money), never a fraction divided by a fraction (dividing fractions by fractions is part 2, 6.NS.A.1; "complex" unit rates are grade 7). Greatest common factors of whole numbers up to 100; least common multiples of whole numbers up to 12 (the standard's limits). Percents from 0% to 100%. Graphs in the first quadrant only (math-5). Converting may cross between US and metric units only with a stated ratio (1 inch = 2.54 centimeters exactly).

## Figures

Your own figure procedures go in `lib/m6p1.scm` only, every name starting with `m6p1-`. Keep that file under 6 KB (the course has 24 KB for all four parts). Do not edit the other parts' lib files. You may copy procedures from math-5's `lib/m5p2.scm` (`m5p2-hund`, `m5p2-tape`, `m5p2-line`...), `lib/m5p3.scm` (`m5p3-tape`, `m5p3-line`...) and `lib/m5p4.scm` (`m5p4-plane`, `m5p4-table`...) into yours, renamed with your prefix.

Built-in procedures that suit this part (learn_figures.md, "The library"):

- `frac-bar-at` -- tape diagrams: one bar per quantity, all parts the same size (a ratio 2 : 3 is a bar of 2 parts above a bar of 3 parts of the same size)
- `number-line`, `nl-mark`, `nl-jump` -- the two lines of a double number line (call `number-line` twice, at two heights, with ticks that line up), percent lines from 0% to 100%, jumps of equal size
- `grid` -- a 10 by 10 square for percents (each small square is 1%)
- `dot-array` -- ratios as groups of objects ("for every 2 circles, 3 squares")
- `graph`, `gx`, `gy`, `graph-axes`, `plot-point` -- pairs from a ratio table in the first quadrant
- `bar-chart` -- comparing unit prices or speeds
- `label`, `caption`

Procedures you may want to write in `lib/m6p1.scm` (suggestions; name them as you like, with the prefix):

- `m6p1-dnl` -- a double number line: two parallel lines with ticks at the same places, the quantities named at the left end, numbers on each tick
- `m6p1-table` -- a ratio table: two rows (or columns) with names, cells of values, a "?" for a missing one, and optional arrows "x 3" between columns
- `m6p1-tapes` -- two or three tape diagrams of equal-sized parts, one above the other, a brace and a total
- `m6p1-hund` -- a 10 by 10 square with the first n squares shaded, for n%
- `m6p1-groups` -- n groups of a circles and b squares, for ratio language

Every figure is truthful: the parts of a tape diagram are equal; the two lines of a double number line keep the ratio at every tick (0 lines up with 0); a ratio graph is to scale.

## Words

- Uses from math-5, math-4 and math-3 (list at the end), in particular: factor, multiple, common factor, common multiple, prime number, composite number, factor pair, divisible, distributive property, parentheses, expression, evaluate, fraction, equivalent, simplest form, decimal, hundredth, thousandth, tape diagram, coordinate plane, ordered pair, x-axis, y-axis, coordinate, origin, quadrant (the first quadrant only), corresponding terms, term (of a pattern), formula, unit cube, volume, the units (kilometer, millimeter, yard, mile, pound, ounce, ton, fluid ounce, cup, pint, quart, gallon, liter, milliliter, gram, kilogram).
- Everyday words, not keywords: for every, for each, per, to (as in "3 to 2"), part, whole, total, price, cost, speed, distance, time, recipe, mixture, best buy.
- **Speed** is an everyday word: define it in bold in 04-rates/04 ("distance traveled per unit of time") without listing it as a keyword (earlier courses used it). "Constant speed" is the keyword.
- A term is used only after the lesson that teaches it, also inside this part: do not say "greatest common factor" before 01-factors-multiples/01 or "least common multiple" before 01-factors-multiples/03; do not say "ratio" in any sense before 02-ratios/01, "equivalent ratios" before 02-ratios/04, "ratio table" before 03-ratio-tables/01, "double number line" before 03-ratio-tables/03, "rate" before 04-rates/01, "unit rate" before 04-rates/02, "unit price" before 04-rates/03, "constant speed" before 04-rates/04, "percent" or "%" before 05-percent/01.
- GCF and LCM: define the full names; the short forms GCF and LCM may follow in brackets once the full name is defined.
- **Ratio notation**: write a ratio as "3 : 2" (with spaces), "3 to 2", or "3 for every 2" in prose, never inside `$...$` (a colon is not a formula sign); a ratio may be compared with the fraction 3/2 only where the lesson says what that fraction means (02-ratios/03, 04-rates/02). Write in the order the question names the quantities, and say that the order matters.
- **Ratios and fractions are not the same thing**: a part-to-part ratio 2 : 3 (boys to girls) does not say 2/3 of the class are boys; the boys are 2/5 of the class. Teach this in 02-ratios/03 and give it as a distractor elsewhere.
- **Equivalent ratios**: two ratios are equivalent when you get one by multiplying (or dividing) both quantities of the other by the same number. Adding the same number to both is a real misconception: use it as a distractor with feedback (2 : 3 is not equivalent to 4 : 5). Adding two columns of a ratio table does give an equivalent ratio (2 : 3 and 4 : 6 give 6 : 9): show why.
- **Unit rate** (CCSS): for the ratio a : b with b not 0, the unit rate is a/b of the first quantity for 1 of the second. Each ratio has two unit rates (a/b and b/a); say which quantity is "per 1". "Per" means "for each".
- **Constant speed**: distance = speed x time holds only when the speed stays the same; say "at a constant speed" in every speed problem. Do not use "average speed" or "average" in any sense (part 4 teaches the mean).
- **Percent** means "per 100" (out of 100): 30% = 30/100 = 0.30. In formulas learn reads `30%` as 30/100, so `(true "30% * 40 = 12")` works; check every claim with python3. Do not teach tax, tips, discounts, markups, interest or percent increase and decrease (grade 7, math-7).
- **Converting units**: a conversion is a ratio (1 foot : 12 inches); multiplying by "12 inches per foot" turns feet into inches. When you show units cancelling, do it in words or a table, not with units inside a formula. Unit facts as math-5 gave them (NIST Handbook 44, Appendix C, is a source); add 1 inch = 2.54 centimeters, which is exact (same source). Any other cross-system figure (1 kilogram is about 2.2 pounds, 1 mile is about 1.6 kilometers) is "about" and needs a source.
- **Graphs of ratio tables**: the points of a table of equivalent ratios lie on a straight line through (0, 0). Say it as what you see; do not use "proportional", "proportional relationship" or "constant of proportionality" (grade 7).
- **Ordered pairs** in prose, "(3, 6)", never inside `$...$` (a comma inside a formula is an error).
- **Times sign**: write products in formulas (`$3 * 4$`, drawn as a times sign); in prose "x" for times is allowed in this part, as in math-5 (part 3 stops it because x becomes a variable).
- **Numbers**: commas in prose for 4 or more digits; no commas inside formulas, `(from ...)`, `(true ...)` and `(answer ...)`. Write a fraction times a number with brackets: `$(3/4) * 12$`. Use ÷ for dividing in prose and formulas; never `a / b` for dividing whole numbers (learn draws a fraction).
- **Typed answers**: decimals as `text` checks accepting "0.75" and ".75" (and "0.750" where trailing zeros are not wrong), one string per `(accept ...)`, at most 8; whole numbers as `number` checks; fractions as in math-5 (`fraction` with `(equivalent)` where any equal fraction is right). A percent answer is a `number` check with `(unit "%")`. A ratio answer: ask for its two numbers with two `number` checks, or as a choice; if a `text` check, accept "3:2", "3 : 2" and "3 to 2".
- **Money**: `\$3.45` or "3.45 dollars" in prose (a bare dollar sign starts a formula); answers to the cent accept "8.40" and "8.4".
- Grade 6 words: sentences of 20 words or fewer, one new term a step, "you", present tense, numbers as digits, US spelling and units (meter, liter), metric alongside where it fits.

## 01-factors-multiples/ -- Greatest common factor and least common multiple

Find greatest common factors and least common multiples, and use the distributive property to factor a sum. Standards: 6.NS.B.4.

1. `01-greatest-common-factor.md` -- Find the greatest common factor of two whole numbers up to 100 by listing the factors of each, such as 12 for 36 and 48.  
   Standards: "6.NS.B.4". Keywords: "greatest common factor".
2. `02-gcf-problems.md` -- Solve problems that need a greatest common factor, such as the most identical gift bags you can make from 24 pens and 36 pencils with none left over.  
   Standards: "6.NS.B.4". Keywords: (none new).
3. `03-least-common-multiple.md` -- Find the least common multiple of two whole numbers up to 12 by listing multiples, such as 24 for 8 and 6.  
   Standards: "6.NS.B.4". Keywords: "least common multiple".
4. `04-lcm-problems.md` -- Solve problems that need a least common multiple, such as the fewest packs of 8 buns and 6 rolls to have the same number of each.  
   Standards: "6.NS.B.4". Keywords: (none new).
5. `05-factoring-sums.md` -- Use the distributive property to write a sum of two whole numbers with a common factor as a multiple of a sum with no common factor, such as 36 + 8 = 4 x (9 + 2).  
   Standards: "6.NS.B.4". Keywords: (none new).
6. `06-gcf-or-lcm.md` -- Decide whether a word problem needs the greatest common factor or the least common multiple, and solve it.  
   Standards: "6.NS.B.4". Keywords: (none new).

Truth notes: the greatest common factor of two numbers is at least 1; numbers whose greatest common factor is 1 still have common multiples. The product of two numbers is always a common multiple but not always the least (6 x 8 = 48; the least is 24). In 05, factor out the greatest common factor so that the sum left has no common factor (36 + 8 = 4 x (9 + 2), not 2 x (18 + 4)), and say why the second is also true but not what the standard asks.

## 02-ratios/ -- Ratios

Describe ratio relationships with ratio language, and find and simplify equivalent ratios. Standards: 6.RP.A.1, 6.RP.A.3.

1. `01-ratios.md` -- Describe a ratio relationship between two quantities with ratio language, such as "for every 2 cats there are 3 dogs", and write it as 2 : 3 or 2 to 3.  
   Standards: "6.RP.A.1". Keywords: "ratio".
2. `02-order-matters.md` -- Write a ratio in the order the words name the quantities, and explain why 2 : 3 and 3 : 2 describe different situations.  
   Standards: "6.RP.A.1". Keywords: (none new).
3. `03-part-and-whole.md` -- Write part-to-part and part-to-whole ratios for one situation, and find what fraction of the whole each part is, such as boys to girls 2 : 3, so the boys are 2/5 of the class.  
   Standards: "6.RP.A.1". Keywords: (none new).
4. `04-equivalent-ratios.md` -- Make equivalent ratios by multiplying or dividing both quantities by the same number, and explain with a picture why 2 : 3 and 6 : 9 describe the same mixture.  
   Standards: "6.RP.A.1", "6.RP.A.3". Keywords: "equivalent ratios".
5. `05-simplest-form.md` -- Write a ratio of whole numbers in simplest form by dividing both quantities by their greatest common factor, such as 18 : 24 = 3 : 4.  
   Standards: "6.RP.A.3". Keywords: (none new).
6. `06-tape-diagrams.md` -- Solve ratio problems with tape diagrams when the total or the difference is known, such as red to blue beads 2 : 3 with 30 beads in all.  
   Standards: "6.RP.A.3". Keywords: (none new).

## 03-ratio-tables/ -- Ratio tables, double number lines and graphs

Use tables of equivalent ratios, double number lines and graphs to find missing values and compare ratios. Standards: 6.RP.A.3, 6.RP.A.3a.

1. `01-ratio-tables.md` -- Make a table of equivalent ratios by multiplying both quantities by the same number and by adding columns.  
   Standards: "6.RP.A.3a". Keywords: "ratio table".
2. `02-missing-values.md` -- Find a missing value in a ratio table by finding the number that multiplies one quantity and using it on the other.  
   Standards: "6.RP.A.3a". Keywords: (none new).
3. `03-double-number-lines.md` -- Show equivalent ratios on a double number line and use it to find a missing value, such as the cost of 5 pounds at 3 dollars for 2 pounds.  
   Standards: "6.RP.A.3". Keywords: "double number line".
4. `04-comparing-ratios.md` -- Compare two ratios with tables by finding equivalent ratios with the same value for one quantity, such as which juice mix is stronger.  
   Standards: "6.RP.A.3a". Keywords: (none new).
5. `05-graphing-ratios.md` -- Plot the pairs of a ratio table as ordered pairs in the first quadrant, and see that the points lie on a straight line through (0, 0).  
   Standards: "6.RP.A.3a". Keywords: (none new).
6. `06-ratio-problems.md` -- Choose a ratio table, a tape diagram or a double number line to solve a ratio word problem, and solve it.  
   Standards: "6.RP.A.3". Keywords: (none new).

## 04-rates/ -- Rates and unit rates

Find unit rates and use them to solve problems about prices and constant speed. Standards: 6.RP.A.2, 6.RP.A.3, 6.RP.A.3b.

1. `01-rates.md` -- Describe a rate as a ratio of two quantities in different units, with rate language such as "60 miles per 2 hours" and "5 dollars per hamburger".  
   Standards: "6.RP.A.2". Keywords: "rate".
2. `02-unit-rates.md` -- Find the unit rate a/b of a ratio a : b, such as 3 cups of flour for 4 cups of sugar is 3/4 cup of flour per cup of sugar, and find the other unit rate, b/a.  
   Standards: "6.RP.A.2". Keywords: "unit rate".
3. `03-unit-prices.md` -- Find unit prices and use them to decide which of two packages is the better buy.  
   Standards: "6.RP.A.3b". Keywords: "unit price (of an item)".
4. `04-constant-speed.md` -- Find a constant speed as a unit rate, such as 150 miles in 3 hours is 50 miles per hour, and use it to find distances and times.  
   Standards: "6.RP.A.3b". Keywords: "constant speed".
5. `05-rate-tables.md` -- Use a unit rate to fill a table and answer questions, such as 7 hours to mow 4 lawns: how many lawns in 35 hours, and at what rate?  
   Standards: "6.RP.A.3b", "6.RP.A.3". Keywords: (none new).
6. `06-rate-problems.md` -- Solve multi-step word problems with rates and unit rates, and check that the answer has the right units.  
   Standards: "6.RP.A.3b". Keywords: (none new).

## 05-percent/ -- Percent

Understand a percent as a rate per 100, find a percent of a quantity, and find the whole from a part and a percent. Standards: 6.RP.A.3c.

1. `01-percent.md` -- Explain a percent as a rate per 100, and show percents on a 10 by 10 square, such as 30% as 30 of 100 small squares.  
   Standards: "6.RP.A.3c". Keywords: "percent".
2. `02-fractions-decimals-percents.md` -- Write a percent as a fraction and a decimal and back, such as 35% = 35/100 = 0.35 and 1/4 = 25/100 = 25%.  
   Standards: "6.RP.A.3c". Keywords: (none new).
3. `03-benchmark-percents.md` -- Find 50%, 25%, 10% and 1% of a quantity with a double number line, and build other percents from them, such as 30% of 80 from 10% of 80.  
   Standards: "6.RP.A.3c". Keywords: (none new).
4. `04-percent-of-a-quantity.md` -- Find a percent of a quantity by multiplying, such as 30% of 40 = (30/100) x 40 = 12.  
   Standards: "6.RP.A.3c". Keywords: (none new).
5. `05-finding-the-whole.md` -- Find the whole when a part and its percent are known, such as 12 is 30% of what number, with a double number line or a ratio table.  
   Standards: "6.RP.A.3c". Keywords: (none new).
6. `06-percent-problems.md` -- Solve word problems that find a part, a whole or a percent, such as 18 of 24 seeds sprouted: what percent sprouted?  
   Standards: "6.RP.A.3c". Keywords: (none new).

## 06-converting-units/ -- Converting units with ratios

Use ratios and unit rates to convert measurement units, and convert rates. Standards: 6.RP.A.3d, 6.RP.A.3b.

1. `01-units-as-ratios.md` -- Write a conversion as a ratio, such as 1 foot : 12 inches, and convert with a ratio table or a double number line.  
   Standards: "6.RP.A.3d". Keywords: (none new).
2. `02-multiply-or-divide.md` -- Convert by multiplying or dividing by a unit rate, such as 12 inches per foot, and check that a smaller unit gives a greater number.  
   Standards: "6.RP.A.3d". Keywords: (none new).
3. `03-between-systems.md` -- Convert between inches and centimeters with the exact ratio 1 inch = 2.54 centimeters, both ways.  
   Standards: "6.RP.A.3d". Keywords: (none new).
4. `04-converting-rates.md` -- Convert a rate to other units, such as 60 miles per hour = 1 mile per minute, or 3 dollars per pound to cents per ounce.  
   Standards: "6.RP.A.3d", "6.RP.A.3b". Keywords: (none new).
5. `05-conversion-problems.md` -- Solve multi-step real-world problems that convert units and use rates, such as how many liters a tank fills in 1 hour at 250 milliliters per second.  
   Standards: "6.RP.A.3d". Keywords: (none new).

## Skills later parts use from this part

Parts 2-4 are written at the same time as this one and rely on these lessons, so teach each one as its objective says:

- Part 2 uses: the greatest common factor and the least common multiple (01-factors-multiples/01, 03), only as an optional way to simplify a fraction quotient or find a common denominator in 01-dividing-fractions.
- Part 3 uses: the greatest common factor and factoring a sum with the distributive property (01-factors-multiples/01, 05) in 03-equivalent-expressions/04 (24x + 18y = 6(4x + 3y)); rates, unit rates, unit prices and constant speed (04-rates) in 02-variables-expressions and 06-two-variables (d = 65t); ratio tables and graphing their pairs (03-ratio-tables/01, 05) in 06-two-variables; percent of a quantity (05-percent/04) in word problems.
- Part 4 uses: unit rates and converting units (04-rates, 06-converting-units) in area, volume and surface-area problems; percent (05-percent) only if a statistics lesson describes part of a data set as a percent.

## Terms taught later (do not use them in this part)

- Part 2 (`02-number-system`): reciprocal, long division, negative number, positive number, integer, opposite (of a number), rational number, inequality, absolute value, reflection (in the plane).
- Part 3 (`03-expressions-equations`): squared, cubed, variable, algebraic expression, coefficient, substitute (a value), equivalent expressions, like terms, solution (of an equation), independent variable, dependent variable.
- Part 4 (`04-geometry-statistics`): composite figure, net (of a solid), triangular prism, pyramid (solid), surface area, statistical question, variability, observation (in data), dot plot, distribution (of data), cluster (in data), outlier, symmetric (distribution), skewed, measure of center, median, mean (of data), measure of variation, range (of data), mean absolute deviation, quartile, interquartile range, box plot, five-number summary, histogram, frequency (in data).

Terms with a bracketed note are checked only inside math-6, so avoid the everyday word too in this part: no "opposite" (say "the other way"), "reflection", "substitute", "solution" (also not a "salt solution": say "mixture"), "net" (not even "net weight": say "the weight of the food"), "pyramid", "observation", "distribution", "cluster", "symmetric", "frequency", "range" ("from 2 to 5", not "a range of"), and above all **no "mean" or "means"** ("this means" becomes "so" or "that is"; "meaning" and "meant" are fine). Do not say "negative", "inequality" (say "comparison"), "variable" (say "letter" or "unknown number"), "squared" (square feet are fine) or "average".

Avoid anywhere in the course: "improper fraction" (say "a fraction greater than 1"), "trapezoid", "trapezium", "kite" (as a shape name), "capacity", "proportional" and "proportion", "constant of proportionality", "scale factor", "repeating decimal", "probability", "sample" and "population" (in statistics), "mode" (of data), the signs >= and <= and the words for them.

## Terms taught before this part

From earlier parts of math-6: none (this is the first part).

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
