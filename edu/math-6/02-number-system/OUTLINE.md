# Outline: The number system

Part `02-number-system` of `math-6`, Grade 6 Math: 6 units, 35 lessons. This file has no number, so learn ignores it. Write each lesson with exactly the file name, objective and standards below; the keywords are the terms the lesson teaches, each defined in bold in the step where it first appears. The course `needs` math-5, which needs math-4 and math-3: every term they teach and every term part 1 teaches is known (list at the end) and is not taught again; a one-line reminder is fine.

The four parts of math-6 are written at the same time by four authors. Part 1 is being written tonight too: rely only on the part-1 terms listed at the end and the part-1 skills named under "Skills this part uses from part 1", which part 1's outline promises. Do not use the words that parts 3 and 4 teach (list under "Terms taught later"). Parts 3 and 4 rely on the skills listed under "Skills later parts use from this part": teach each one as its objective says.

## Standards in this part

CCSS grade 6 (codes as the standard numbers them; the meaning in short):

- `6.NS.A.1` -- interpret and compute quotients of fractions, and solve word problems involving division of fractions by fractions, with visual fraction models and equations: (2/3) ÷ (3/4) = 8/9 because 3/4 of 8/9 is 2/3; how many 3/4-cup servings are in 2/3 of a cup of yogurt?
- `6.NS.B.2` -- fluently divide multi-digit numbers using the standard algorithm.
- `6.NS.B.3` -- fluently add, subtract, multiply and divide multi-digit decimals using the standard algorithm for each operation.
- `6.NS.C.5` -- understand that positive and negative numbers are used together to describe quantities having opposite directions or values (temperature above or below zero, elevation above or below sea level, credits and debits, positive and negative electric charge); use them to represent quantities in real-world contexts, explaining the meaning of 0 in each situation.
- `6.NS.C.6` -- understand a rational number as a point on the number line; extend number lines and coordinate axes from earlier grades to show points on the line and in the plane with negative number coordinates.
- `6.NS.C.6a` -- recognize opposite signs of numbers as indicating locations on opposite sides of 0 on the number line; recognize that the opposite of the opposite of a number is the number itself, -(-3) = 3, and that 0 is its own opposite.
- `6.NS.C.6b` -- understand signs of numbers in ordered pairs as indicating locations in quadrants of the coordinate plane; recognize that when two ordered pairs differ only by signs, the locations of the points are related by reflections across one or both axes.
- `6.NS.C.6c` -- find and position integers and other rational numbers on a horizontal or vertical number line; find and position pairs of integers and other rational numbers on a coordinate plane.
- `6.NS.C.7` -- understand ordering and absolute value of rational numbers.
- `6.NS.C.7a` -- interpret statements of inequality as statements about the relative position of two numbers on a number line: -3 > -7 says -3 is to the right of -7 on a number line oriented from left to right.
- `6.NS.C.7b` -- write, interpret and explain statements of order for rational numbers in real-world contexts: -3 °C > -7 °C says -3 °C is warmer than -7 °C.
- `6.NS.C.7c` -- understand the absolute value of a rational number as its distance from 0 on the number line; interpret absolute value as magnitude for a positive or negative quantity in a real-world situation: for an account balance of -30 dollars, |-30| = 30 describes the size of the debt in dollars.
- `6.NS.C.7d` -- distinguish comparisons of absolute value from statements about order: an account balance less than -30 dollars represents a debt greater than 30 dollars.
- `6.NS.C.8` -- solve real-world and mathematical problems by graphing points in all four quadrants of the coordinate plane, including using coordinates and absolute value to find distances between points with the same first coordinate or the same second coordinate.

Scope: fractions with denominators up to 12 (and 100) and mixed numbers. Dividends of up to 5 digits and divisors of up to 3 digits in 02-long-division (most divisors 1 or 2 digits). Decimals to thousandths in 03-decimal-operations; a quotient either ends within 3 decimal places or the question asks to round it to a stated place. Negative numbers are placed, compared, ordered, used as coordinates and measured with absolute value: **never added, subtracted, multiplied or divided** (grade 7). A distance between two points is found from absolute values (same side of 0: subtract them; opposite sides: add them), never by subtracting a negative number.

## Figures

Your own figure procedures go in `lib/m6p2.scm` only, every name starting with `m6p2-`. Keep that file under 6 KB (the course has 24 KB for all four parts). Do not edit the other parts' lib files. You may copy procedures from math-5's `lib/m5p3.scm` (`m5p3-line`, `m5p3-area`, `m5p3-hops`, `m5p3-tape`...), `lib/m5p2.scm` (`m5p2-column`, `m5p2-digits`, `m5p2-line`, `m5p2-n`...) and `lib/m5p4.scm` (`m5p4-plane`...) into yours, renamed with your prefix.

Built-in procedures that suit this part (learn_figures.md, "The library"):

- `frac-bar`, `frac-bar-at` -- "how many 1/8s fit in 3/4", bars of the same whole cut into a common denominator
- `number-line`, `nl-mark`, `nl-jump` -- quotients as jumps; number lines through 0 from -10 to 10 (or -5 to 5 in halves), opposites as two marks at the same distance from 0, absolute value as a jump from 0
- `graph`, `gx`, `gy`, `graph-axes`, `plot-point` -- the coordinate plane in four quadrants (`graph` with xmin and ymin below 0; `graph-axes` draws the axes through 0)
- `grid` -- grid lines of the plane; an area model for dividing fractions
- `line`, `arrow`, `dot` -- a vertical number line (a thermometer, elevations), a distance between two points
- `label`, `caption`

Procedures you may want to write in `lib/m6p2.scm` (suggestions; name them as you like, with the prefix):

- `m6p2-ldiv` -- a long division laid out as US schools write it (divisor left of the bracket, quotient above, each product and difference below), from lists of strings; draw it in `still`
- `m6p2-vline` -- a vertical number line with ticks, numbers and a label for 0 ("sea level", "0 °F")
- `m6p2-plane4` -- a four-quadrant plane from -n to n with grid lines, the axes, quadrant names I-IV in their corners and the numbers every step
- `m6p2-fit` -- a bar of a fraction with copies of another fraction laid along it, a last part copy shaded, for "how many groups"

Every figure is truthful: a number line's ticks are equally spaced and -3 is as far left of 0 as 3 is right of it; a point (-2, 3) is 2 grid lines left of the origin and 3 up; fraction bars of the same whole have the same length.

## Words

- Uses from part 1: greatest common factor, least common multiple (list at the end); the others (ratio, rate, percent...) are allowed but not needed.
- Uses from math-5, math-4 and math-3 (list at the end), in particular: fraction, unit fraction, numerator, denominator, mixed number, equivalent, simplest form, common denominator, like denominators, unlike denominators, scaling, dividend, divisor, quotient, remainder, partial quotient, standard algorithm, inverse operation, estimate, round, regroup, decimal, decimal point, tenth, hundredth, thousandth, power of ten, interval, coordinate plane, axis, origin, ordered pair, x-axis, y-axis, coordinate, x-coordinate, y-coordinate, quadrant, line of symmetry, area, side length.
- Everyday words, not keywords: temperature, degree (of temperature), above, below, zero, sea level, elevation, deposit, withdrawal, debt, owe, balance (of an account: say "account balance" every time, because "balance" is the math-3 term for a scale), credit, debit, gain, loss, left, right, up, down, distance.
- **Sign** is an everyday word ("equal sign"): say "the negative sign" and "the positive sign" in plain words; do not list "sign" as a keyword.
- A term is used only after the lesson that teaches it, also inside this part: do not say "reciprocal" before 01-dividing-fractions/04, "long division" before 02-long-division/01, "negative number", "positive number" or "negative" before 04-negative-numbers/01 (unit 01-03 numbers are all 0 or greater), "integer" before 04-negative-numbers/02, "opposite" in any sense before 04-negative-numbers/03 (in 01 and 02 say "the other side of 0", "the other way"), "rational number" before 04-negative-numbers/06, "inequality" before 05-ordering-absolute-value/01, "absolute value" before 05-ordering-absolute-value/04, "reflection" or "reflect" before 06-four-quadrants/03.
- **Dividing fractions**: teach each quotient with a model first ("how many 1/8s are in 3/4?", "how much is in 1 group?"), then common denominators ((a/n) ÷ (b/n) = a ÷ b), then multiplying by the reciprocal with its reason (a quotient is checked by multiplying: (2/3) ÷ (3/4) = 8/9 because (8/9) x (3/4) = 2/3). Do not say "keep, change, flip", "invert" or "flip" as the reason; "reciprocal" is the word. 0 has no reciprocal, and you cannot divide by 0: say so in 01-dividing-fractions/04. Never say that dividing always gives a smaller number.
- **Long division** (6.NS.B.2 calls it "the standard algorithm" for dividing): the layout is the one US schools use; say once that other countries write the same steps in a different layout. Each step is divide, multiply, subtract, bring down the next digit; estimate each digit of the quotient, and change a guess that is too big or too small. Remainders in prose as "201 R 9" or "201 remainder 9", never inside `$...$`; prove them with `(true "4230 = 21 * 201 + 9")`.
- **Decimal quotients that do not end**: say "the digits keep going" and round to the place the question asks; do not say "repeating decimal" or "terminating decimal" (grade 7) and do not use a bar over digits.
- **Negative numbers**: write -5 with the hyphen-minus in prose and in formulas; read it "negative 5", not "minus 5" (minus is the operation). In formulas put a negative number after an operator or a comparison in brackets where learn needs it (`$3 > (-7)$` or `$-3 > -7$`): look at how the preview draws both and use what reads right. A temperature is "-5 °F" or "5 degrees below zero" in prose; Fahrenheit and Celsius both appear, each named.
- **0 is neither positive nor negative**; the opposite of 0 is 0. Integers are the whole numbers and their opposites. A **rational number** is a number that can be written as a fraction a/b of two integers with b not 0: whole numbers, fractions, mixed numbers, decimals that end, and their opposites are all rational. Do not say that every decimal is rational or that every number is rational (grade 8 meets numbers that are not).
- **Absolute value** is a distance from 0, so it is never negative. In formulas write `abs(-30)` and check in the preview how learn draws it; in prose you may write |-30| (never at the start of a line, where a "|" starts a table). Do not say "absolute value makes a number positive" without "0 stays 0".
- **Inequality** (05-ordering-absolute-value/01): a statement that one number is greater than (>) or less than (<) another. On a horizontal number line, the greater number is to the right; on a vertical one, it is higher. Do not teach the signs >= and <= (grade 7).
- **Quadrants**: name them Quadrant I, II, III, IV, counterclockwise from the upper right, as US books do (say once that the Roman numerals are the usual names). A point on an axis is in no quadrant. Signs: I (+, +), II (-, +), III (-, -), IV (+, -).
- **Reflections**: (3, 2) and (-3, 2) are reflections of each other across the y-axis; (3, 2) and (3, -2) across the x-axis; (3, 2) and (-3, -2) across both axes, one after the other. Do not say "symmetric" (part 4 teaches it for data); "line of symmetry" (math-4) is fine.
- **Ordered pairs** in prose, "(-3, 5)", never inside `$...$`. Ask for a point's coordinates with two `number` checks or as a choice; if a `text` check, accept "(-3, 5)", "(-3,5)" and "-3, 5".
- **Typed answers**: negative answers accept "-5" and every minus form learn takes (look at the preview); decimals as `text` checks accepting "0.75" and ".75" (and "0.750" where trailing zeros are not wrong), one string per `(accept ...)`, at most 8; fractions as in math-5 (`fraction` with `(equivalent)` where any equal fraction is right; say "in simplest form" where only that is).
- **Formulas**: write `$(2/3) ÷ (3/4) = 8/9$` with brackets round each fraction; `$5 * (3/4)$`, not `5 * 3/4`; mixed numbers `$2 1/4$`. No commas in numbers inside formulas, `(from ...)`, `(true ...)` and `(answer ...)`. Use ÷ for dividing; never `a / b` for dividing whole numbers.
- **Money**: `\$3.45` or "3.45 dollars" in prose; an amount owed is a negative account balance only in 04 and 05, with the account named.
- **Facts about places** (elevations, record temperatures) need a source (USGS, NOAA, the National Park Service) or must be left out; made-up situations need no source but must be plausible.
- Grade 6 words: sentences of 20 words or fewer, one new term a step, "you", present tense, numbers as digits, US spelling and units.

## 01-dividing-fractions/ -- Dividing fractions by fractions

Interpret and compute quotients of fractions with models, common denominators and reciprocals, and solve word problems with them. Standards: 6.NS.A.1.

1. `01-how-many-groups.md` -- Divide a fraction by a fraction as "how many groups", with fraction bars and a number line, such as (3/4) ÷ (1/8) = 6 because six 1/8s fit in 3/4.  
   Standards: "6.NS.A.1". Keywords: (none new).
2. `02-common-denominators.md` -- Divide fractions by writing them with a common denominator and dividing the numerators, such as (3/4) ÷ (1/2) = (3/4) ÷ (2/4) = 3/2, and explain the 1/2 of a group in the answer.  
   Standards: "6.NS.A.1". Keywords: (none new).
3. `03-how-much-in-one-group.md` -- Divide as "how much in 1 group", such as 3/4 of a container holds 2/3 liter, so 1 container holds (2/3) ÷ (3/4) = 8/9 liter, and check by multiplying.  
   Standards: "6.NS.A.1". Keywords: (none new).
4. `04-reciprocals.md` -- Find the reciprocal of a fraction, a whole number and a mixed number, and show that a number times its reciprocal is 1.  
   Standards: "6.NS.A.1". Keywords: "reciprocal".
5. `05-dividing-by-multiplying.md` -- Divide by a fraction by multiplying by its reciprocal, and explain why with "how many groups", such as (2/3) ÷ (3/4) = (2/3) x (4/3) = 8/9.  
   Standards: "6.NS.A.1". Keywords: (none new).
6. `06-mixed-numbers.md` -- Divide mixed numbers and whole numbers by fractions by first writing each mixed number as a fraction greater than 1, such as 2 1/2 ÷ (3/4) = 10/3 = 3 1/3.  
   Standards: "6.NS.A.1". Keywords: (none new).
7. `07-fraction-division-problems.md` -- Solve word problems that divide fractions, such as how many 3/4-cup servings are in 2/3 of a cup, or how wide a strip of land with length 3/4 mile and area 1/2 square mile is.  
   Standards: "6.NS.A.1". Keywords: (none new).

## 02-long-division/ -- Long division

Divide multi-digit whole numbers fluently with the standard algorithm, and write remainders in different ways. Standards: 6.NS.B.2.

1. `01-long-division.md` -- Divide a multi-digit number by a one-digit number with long division: divide, multiply, subtract and bring down the next digit.  
   Standards: "6.NS.B.2". Keywords: "long division".
2. `02-two-digit-divisors.md` -- Divide by a two-digit number with long division, estimating each digit of the quotient and fixing a guess that is too big or too small, such as 7,848 ÷ 24 = 327.  
   Standards: "6.NS.B.2". Keywords: (none new).
3. `03-zeros-in-quotients.md` -- Divide when the quotient has a zero in it, and divide 5-digit numbers and by 3-digit numbers, such as 20,604 ÷ 34 = 606.  
   Standards: "6.NS.B.2". Keywords: (none new).
4. `04-remainders.md` -- Write a remainder as a whole number, as a fraction and as a decimal by writing zeros after the decimal point and dividing on, such as 47 ÷ 4 = 11 R 3 = 11 3/4 = 11.75.  
   Standards: "6.NS.B.2". Keywords: (none new).
5. `05-division-problems.md` -- Solve word problems with long division, decide what the remainder means in each one, and check the quotient by multiplying.  
   Standards: "6.NS.B.2". Keywords: (none new).

## 03-decimal-operations/ -- Operations with decimals

Add, subtract, multiply and divide multi-digit decimals fluently with the standard algorithm for each operation. Standards: 6.NS.B.3, 6.NS.B.2.

1. `01-adding-subtracting.md` -- Add and subtract multi-digit decimals to thousandths by lining up the decimal points, such as 34.07 + 5.916 = 39.986 and 12 - 3.457 = 8.543.  
   Standards: "6.NS.B.3". Keywords: (none new).
2. `02-multiplying.md` -- Multiply multi-digit decimals with the standard algorithm and place the decimal point by the places in the factors, checking with an estimate, such as 3.42 x 1.6 = 5.472.  
   Standards: "6.NS.B.3". Keywords: (none new).
3. `03-dividing-by-whole-numbers.md` -- Divide a decimal by a whole number with long division, keeping the decimal point of the quotient above the decimal point of the dividend, such as 45.36 ÷ 12 = 3.78.  
   Standards: "6.NS.B.3". Keywords: (none new).
4. `04-dividing-by-decimals.md` -- Divide by a decimal by multiplying the dividend and the divisor by the same power of ten, then using long division, such as 8.64 ÷ 0.36 = 864 ÷ 36 = 24.  
   Standards: "6.NS.B.3". Keywords: (none new).
5. `05-rounding-quotients.md` -- Divide to a stated place and round the quotient when the digits keep going, such as 10 ÷ 3 to the nearest hundredth, 3.33.  
   Standards: "6.NS.B.3", "6.NS.B.2". Keywords: (none new).
6. `06-decimal-problems.md` -- Solve multi-step word problems with all four operations on decimals, such as the cost per liter of a 2.5-liter bottle, and check with estimates.  
   Standards: "6.NS.B.3". Keywords: (none new).

## 04-negative-numbers/ -- Negative numbers

Use positive and negative numbers for quantities in opposite directions, and place integers and other rational numbers on number lines. Standards: 6.NS.C.5, 6.NS.C.6, 6.NS.C.6a, 6.NS.C.6c.

1. `01-negative-numbers.md` -- Use negative numbers for amounts less than 0, such as a temperature of 5 degrees below zero, -5 °F, and read them on a number line that goes past 0 to the left.  
   Standards: "6.NS.C.5", "6.NS.C.6". Keywords: "negative number", "positive number".
2. `02-integers.md` -- Find and place integers on a horizontal number line, and name the integer at a marked point.  
   Standards: "6.NS.C.6c". Keywords: "integer".
3. `03-opposites.md` -- Find the opposite of a number as the number the same distance from 0 on the other side, and explain why -(-3) = 3 and the opposite of 0 is 0.  
   Standards: "6.NS.C.6a". Keywords: "opposite (of a number)".
4. `04-zero-in-context.md` -- Use positive and negative numbers for quantities in opposite directions, such as a deposit and a withdrawal or a gain and a loss, and say what 0 stands for in each situation.  
   Standards: "6.NS.C.5". Keywords: (none new).
5. `05-vertical-number-lines.md` -- Place and read numbers on a vertical number line, such as a thermometer or elevations above and below sea level.  
   Standards: "6.NS.C.6c", "6.NS.C.5". Keywords: (none new).
6. `06-rational-numbers.md` -- Place fractions, mixed numbers and decimals and their opposites on a number line, such as -2.5 and -3/4, and call them rational numbers.  
   Standards: "6.NS.C.6", "6.NS.C.6c". Keywords: "rational number".

## 05-ordering-absolute-value/ -- Order and absolute value

Compare and order rational numbers on a number line and in context, and use absolute value as distance from 0 and as size. Standards: 6.NS.C.7, 6.NS.C.7a, 6.NS.C.7b, 6.NS.C.7c, 6.NS.C.7d.

1. `01-comparing.md` -- Read and write an inequality as a statement about positions on a number line, such as -3 > -7 because -3 is to the right of -7.  
   Standards: "6.NS.C.7a". Keywords: "inequality".
2. `02-ordering.md` -- Order three to five rational numbers, including negative fractions and decimals, from least to greatest, such as -2.5 < -1 3/4 < 0 < 0.6.  
   Standards: "6.NS.C.7a", "6.NS.C.7". Keywords: (none new).
3. `03-order-in-context.md` -- Write and explain inequalities about real-world quantities, such as -3 °C > -7 °C because -3 °C is warmer.  
   Standards: "6.NS.C.7b". Keywords: (none new).
4. `04-absolute-value.md` -- Find the absolute value of a rational number as its distance from 0, such as |-6| = 6, |6| = 6 and |0| = 0.  
   Standards: "6.NS.C.7c". Keywords: "absolute value".
5. `05-absolute-value-in-context.md` -- Use absolute value for the size of a quantity, such as an account balance of -30 dollars being a debt of |-30| = 30 dollars, or a depth of 40 feet below sea level.  
   Standards: "6.NS.C.7c". Keywords: (none new).
6. `06-size-or-order.md` -- Tell statements about absolute value from statements about order, such as an account balance less than -30 dollars being a debt greater than 30 dollars.  
   Standards: "6.NS.C.7d". Keywords: (none new).

## 06-four-quadrants/ -- The coordinate plane in four quadrants

Plot and read points in all four quadrants, relate points that differ only in signs, and find distances between points that share a coordinate. Standards: 6.NS.C.6, 6.NS.C.6b, 6.NS.C.6c, 6.NS.C.8.

1. `01-four-quadrants.md` -- Extend both axes past 0 to make four quadrants, name them I to IV, and tell a point's quadrant from the signs of its coordinates.  
   Standards: "6.NS.C.6", "6.NS.C.6b". Keywords: (none new).
2. `02-plotting-points.md` -- Plot and read points with integer, fraction and decimal coordinates in all four quadrants and on the axes, such as (-3, 2) and (1.5, -2.5).  
   Standards: "6.NS.C.6c". Keywords: (none new).
3. `03-reflections.md` -- Explain that points whose coordinates differ only in signs are reflections across one or both axes, such as (4, 1) and (4, -1) across the x-axis.  
   Standards: "6.NS.C.6b". Keywords: "reflection (in the plane)".
4. `04-distances.md` -- Find the distance between two points with the same x-coordinate or the same y-coordinate with absolute values, such as (2, -3) and (2, 5) are 3 + 5 = 8 units apart.  
   Standards: "6.NS.C.8". Keywords: (none new).
5. `05-plane-problems.md` -- Solve real-world problems by graphing points in all four quadrants, such as places on a map around a town square, and find distances along a street.  
   Standards: "6.NS.C.8". Keywords: (none new).

## Skills this part uses from part 1

Part 1 (`01-ratios-rates`) teaches these; use them with a one-line reminder, never teach them again:

- The greatest common factor (01-factors-multiples/01), optionally, to write a quotient in simplest form in 01-dividing-fractions.
- The least common multiple (01-factors-multiples/03), optionally, to find a common denominator in 01-dividing-fractions/02 (the product of the denominators always works too, as in math-5).

Nothing else in this part needs part 1. Do not build lessons on ratios, rates or percents.

## Skills later parts use from this part

- Part 3 uses: dividing fractions by fractions and the reciprocal (01-dividing-fractions/04, 05) in 04-equations/04 ((2/3)x = 4, so x = 4 ÷ (2/3) = 6); long division and decimal operations (02-long-division, 03-decimal-operations) in equations with decimals; negative numbers, integers and rational numbers on a horizontal number line (04-negative-numbers/01, 02, 06) and inequalities with > and < (05-ordering-absolute-value/01) in 05-inequalities, such as graphing x < -2.
- Part 4 uses: the four quadrants and plotting points with negative coordinates (06-four-quadrants/01, 02) in 02-coordinate-polygons; distances between points with the same x- or y-coordinate (06-four-quadrants/04) for side lengths; absolute value as a distance (05-ordering-absolute-value/04) for the mean absolute deviation; dividing fractions (01-dividing-fractions) for a missing edge of a prism; long division and decimal division (02-long-division, 03-decimal-operations) for means.

## Terms taught later (do not use them in this part)

- Part 3 (`03-expressions-equations`): squared, cubed, variable, algebraic expression, coefficient, substitute (a value), equivalent expressions, like terms, solution (of an equation), independent variable, dependent variable.
- Part 4 (`04-geometry-statistics`): composite figure, net (of a solid), triangular prism, pyramid (solid), surface area, statistical question, variability, observation (in data), dot plot, distribution (of data), cluster (in data), outlier, symmetric (distribution), skewed, measure of center, median, mean (of data), measure of variation, range (of data), mean absolute deviation, quartile, interquartile range, box plot, five-number summary, histogram, frequency (in data).

Terms with a bracketed note are checked only inside math-6, so avoid the everyday word too in this part: no "substitute", "solution", "net" ("net worth", "net change"), "pyramid", "observation", "distribution", "cluster", "symmetric", "frequency", "range" (say "from -5 to 5", not "a range of"), and above all **no "mean" or "means"** ("this means" becomes "so" or "that is"; "meaning" and "meant" are fine). Do not say "variable" (say "letter" or "unknown number"), "squared" or "cubed" (square miles and cubic units are fine), "average", or "solve an inequality".

Avoid anywhere in the course: "improper fraction" (say "a fraction greater than 1"), "trapezoid", "trapezium", "kite" (as a shape name), "capacity", "proportional" and "proportion", "constant of proportionality", "scale factor", "repeating decimal", "terminating decimal", "additive inverse", "probability", "sample" and "population" (in statistics), "mode" (of data), "keep, change, flip", the signs >= and <= and the words for them.

## Terms taught before this part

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
