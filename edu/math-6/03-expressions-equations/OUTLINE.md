# Outline: Expressions and equations

Part `03-expressions-equations` of `math-6`, Grade 6 Math: 6 units, 35 lessons. This file has no number, so learn ignores it. Write each lesson with exactly the file name, objective and standards below; the keywords are the terms the lesson teaches, each defined in bold in the step where it first appears. The course `needs` math-5, which needs math-4 and math-3: every term they teach and every term parts 1 and 2 teach is known (list at the end) and is not taught again; a one-line reminder is fine.

The four parts of math-6 are written at the same time by four authors. Parts 1 and 2 are being written tonight too: rely only on the terms listed at the end and the skills named under "Skills this part uses from parts 1 and 2", which their outlines promise. Do not use the words that part 4 teaches (list under "Terms taught later"). Part 4 relies on the skills listed under "Skills later parts use from this part": teach each one as its objective says.

## Standards in this part

CCSS grade 6 (codes as the standard numbers them; the meaning in short):

- `6.EE.A.1` -- write and evaluate numerical expressions involving whole-number exponents.
- `6.EE.A.2` -- write, read and evaluate expressions in which letters stand for numbers.
- `6.EE.A.2a` -- write expressions that record operations with numbers and with letters standing for numbers: "subtract y from 5" as 5 - y.
- `6.EE.A.2b` -- identify parts of an expression using mathematical terms (sum, term, product, factor, quotient, coefficient); view one or more parts of an expression as a single entity: 2(8 + 7) is a product of two factors, and (8 + 7) is both a single entity and a sum of two terms.
- `6.EE.A.2c` -- evaluate expressions at specific values of their variables, including expressions from formulas used in real-world problems; perform arithmetic, including whole-number exponents, in the conventional order when there are no parentheses (order of operations): use V = s^3 to find the volume of a cube with sides of length s = 1/2.
- `6.EE.A.3` -- apply the properties of operations to generate equivalent expressions: 3(2 + x) = 6 + 3x; 24x + 18y = 6(4x + 3y); y + y + y = 3y.
- `6.EE.A.4` -- identify when two expressions are equivalent, that is, when they name the same number whatever value is substituted into them: y + y + y and 3y.
- `6.EE.B.5` -- understand solving an equation or inequality as answering a question: which values from a specified set, if any, make it true? Use substitution to decide whether a given number in a set makes an equation or inequality true.
- `6.EE.B.6` -- use variables to represent numbers and write expressions when solving a real-world or mathematical problem; understand that a variable can represent an unknown number or, depending on the purpose, any number in a specified set.
- `6.EE.B.7` -- solve real-world and mathematical problems by writing and solving equations of the form x + p = q and px = q in which p, q and x are all nonnegative rational numbers.
- `6.EE.B.8` -- write an inequality of the form x > c or x < c to represent a constraint or condition in a real-world or mathematical problem; recognize that such inequalities have infinitely many solutions, and represent the solutions on number line diagrams.
- `6.EE.C.9` -- use variables for two quantities in a real-world problem that change in relationship to one another; write an equation that expresses one quantity, the dependent variable, in terms of the other, the independent variable; analyze the relationship with graphs and tables and relate them to the equation: d = 65t for distance and time at constant speed.

Scope: exponents are whole numbers from 1 to 6 (no exponent 0, no negative exponents); bases are whole numbers, fractions or decimals, never negative. Expressions and equations use numbers 0 or greater: no operations on negative numbers (grade 7). Equations have only the forms x + p = q and px = q (also written q = x + p, p + x = q, q = px), with p, q and x 0 or greater; p may be a fraction or a decimal. Negative numbers appear only in 05-inequalities, as the c of x > c or x < c and on number lines (part 2 teaches them). Inequalities use only > and <. Graphs in 06-two-variables are in the first quadrant.

## Figures

Your own figure procedures go in `lib/m6p3.scm` only, every name starting with `m6p3-`. Keep that file under 6 KB (the course has 24 KB for all four parts). Do not edit the other parts' lib files. You may copy procedures from math-5's `lib/m5p2.scm` (`m5p2-tape`, `m5p2-area`, `m5p2-n`...), `lib/m5p3.scm` (`m5p3-tape`...) and `lib/m5p4.scm` (`m5p4-plane`, `m5p4-table`, `m5p4-box`...) into yours, renamed with your prefix.

Built-in procedures that suit this part (learn_figures.md, "The library"):

- `grid` -- a square of side 5 as 5^2 unit squares; an area model for 3(2 + x)
- `dot-array` -- repeated multiplication, 2^3 as groups of groups
- `frac-bar-at` -- tape diagrams for x + p = q and px = q
- `number-line`, `nl-mark` -- solutions of inequalities (an open circle and an arrow; draw the circle with `circle` or `ring` so it is plainly open, not filled), testing values from a set
- `graph`, `gx`, `gy`, `graph-axes`, `plot-point`, `plot` -- graphs of two variables in the first quadrant (`plot` only for a relationship where every value between the points makes sense, such as distance and time; points alone for counts such as tickets)
- `label`, `caption`

Procedures you may want to write in `lib/m6p3.scm` (suggestions; name them as you like, with the prefix):

- `m6p3-balance` -- a pan balance (math-3's "balance") with x-blocks and unit weights on each side, level when the two sides are equal; one side's blocks taken away in a slider
- `m6p3-algtiles` -- area-model rectangles for 3(2 + x): a 3 by 2 part and a 3 by x part, x drawn as a long side labelled "x" and noted "not to scale"
- `m6p3-ineq` -- a number line with an open circle at c and a thick arrow to the left or right
- `m6p3-table` -- a two-row table for x and y, with names and a "?" cell

Every figure is truthful: a balance tips toward the heavier side and is level only for a solution; a graph is to scale; a length labelled "x" that can be any number is captioned "not to scale".

## Words

- Uses from parts 1 and 2 (list at the end), in particular greatest common factor, rate, unit rate, unit price, constant speed, ratio table, percent; reciprocal, negative number, integer, rational number, inequality.
- Uses from math-5, math-4 and math-3 (list at the end), in particular expression, numerical expression, evaluate, exponent, power of ten, parentheses, brackets, order of operations, equation, formula, factor, product, quotient, sum (everyday), distributive property, commutative property, associative property, inverse operation, unknown factor, balance (for mass), tape diagram, area, side length, volume, unit cube, coordinate plane, ordered pair, x-axis, y-axis, corresponding terms.
- Everyday words, not keywords: letter, unknown, value, solve, check, true, false, sum, difference, more than, less than, times, twice, set (of numbers), relationship, change, depend.
- **Base, power and term are everyday words or earlier keywords** ("base" of a prism, math-5; "term" of a pattern, math-4). Define them in bold where this part gives them a new meaning -- the **base** and the **power** in 01-exponents/01 (in 3^4, 3 is the base and 3^4 is a power of 3), a **term** of an expression in 02-variables-expressions/03 -- but **do not list them as keywords**.
- **The times sign**: from this part on, x is a letter. Never write "x" for times in prose. Write products in formulas (`$3 * 4$`, drawn as a times sign), in words ("3 times 4"), or with the raised dot · in plain text (a Latin-9 character; "3 · 4"), as in the objectives below. In a formula, `3x` and `3n` mean 3 times the number; a run of letters is several letters multiplied (`xy` is x times y), so every variable is one letter. Say once that 3x means 3 times x and that the times sign is left out between a number and a letter. Avoid the letters l, I and O as variables (they look like 1 and 0); prefer n, x, y, t, d, c, p, w, s, h.
- **Dividing** with a variable: write `$n ÷ 4$` or the fraction `$n/4$`; say once that both mean n divided by 4.
- A term is used only after the lesson that teaches it, also inside this part: do not say "squared" or "cubed" before 01-exponents/02, "variable" before 02-variables-expressions/01, "algebraic expression" before 02-variables-expressions/02, "coefficient" before 02-variables-expressions/03, "substitute" before 02-variables-expressions/06 (say "put 3 in place of n"), "equivalent expressions" before 03-equivalent-expressions/01, "like terms" before 03-equivalent-expressions/02, "solution" before 04-equations/01, "independent variable" or "dependent variable" before 06-two-variables/01.
- **Order of operations** (math-3, here with exponents): parentheses first, then exponents, then multiplying and dividing from left to right, then adding and subtracting from left to right. Do not teach a memory word (PEMDAS, BODMAS and others differ between countries and mislead about left to right).
- **Exponents**: `$3^4$` in a formula; in prose "3 to the 4th power". 3^4 is not 3 times 4: use 12 as a distractor with feedback. 5^2 is read "5 squared" because a square with side length 5 has an area of 5^2 square units; 2^3 "2 cubed" because a cube with edge length 2 has a volume of 2^3 cubic units.
- **Equivalent expressions** name the same number for every value of the variable. Checking one value can show two expressions are not equivalent, but never proves they are: say so in 03-equivalent-expressions/06, and prove equivalence with the properties.
- **Solving**: a solution of an equation is a value of the variable that makes it true. Solve x + p = q by subtracting p from both sides and px = q by dividing both sides by p (p not 0), shown first with a balance or a tape diagram; check every solution by putting it back into the equation. Some equations in a set have no solution in that set: say so once (6.EE.B.5 "if any").
- **Inequalities**: write them only from conditions that say "more than", "less than", "fewer than", "greater than", "over" or "under" (x > c, x < c). Never "at least", "at most", "no more than" or "no less than" (they need >= and <=, grade 7). x > 3 has infinitely many solutions -- more than you could ever list, with no end -- and 3 is not one of them: show the open circle at 3. The solutions are all numbers on the arrow side, not only whole numbers, unless the problem says the values are counts (then say so).
- **Dependent and independent**: the dependent variable depends on the independent one; graph the independent variable along the horizontal axis (the usual way: say so). Do not use "function", "slope", "linear", "input" or "output" as terms.
- **Ordered pairs** in prose, "(2, 130)", never inside `$...$`.
- **Typed answers**: an expression answer is a `text` check accepting the forms learn can take ("3n+2", "3n + 2", "2+3n", "2 + 3n"...), at most 8, one string per `(accept ...)`; prefer a `choice` for expressions where the forms are too many. Decimal answers as `text` checks accepting "0.75" and ".75"; fractions as in math-5; whole numbers as `number` checks.
- **Numbers**: commas in prose for 4 or more digits; no commas inside formulas, `(from ...)`, `(true ...)` and `(answer ...)`. `$5 * (3/4)$`, not `5 * 3/4`; `$(2/3)^2$` with brackets. Check every claim with python3 (fractions.Fraction).
- **Money**: `\$3.45` or "3.45 dollars" in prose.
- Grade 6 words: sentences of 20 words or fewer, one new term a step, "you", present tense, numbers as digits, US spelling and units.

## 01-exponents/ -- Exponents

Write and evaluate numerical expressions with whole-number exponents, with the order of operations. Standards: 6.EE.A.1.

1. `01-exponents.md` -- Write a product of equal factors with an exponent and back for any whole-number base, such as 3^4 = 3 · 3 · 3 · 3 = 81, and name the base and the power.  
   Standards: "6.EE.A.1". Keywords: (none new).
2. `02-squared-and-cubed.md` -- Read 5^2 as "5 squared" and 2^3 as "2 cubed", and explain the names with the area of a square and the volume of a cube.  
   Standards: "6.EE.A.1". Keywords: "squared", "cubed".
3. `03-fraction-decimal-bases.md` -- Evaluate powers of fractions and decimals, such as (2/3)^2 = 4/9 and 0.5^3 = 0.125.  
   Standards: "6.EE.A.1". Keywords: (none new).
4. `04-order-of-operations.md` -- Evaluate numerical expressions with exponents in the order of operations, such as 2 + 3 · 4^2 = 50, and see that (2 + 3)^2 is not 2^2 + 3^2.  
   Standards: "6.EE.A.1". Keywords: (none new).
5. `05-exponent-expressions.md` -- Write numerical expressions with exponents for products and problems, such as 72 = 2^3 · 3^2 as a product of prime numbers, or a number doubled 5 times.  
   Standards: "6.EE.A.1". Keywords: (none new).

## 02-variables-expressions/ -- Variables and expressions

Write, read and evaluate expressions in which letters stand for numbers, and name their parts. Standards: 6.EE.A.2, 6.EE.A.2a, 6.EE.A.2b, 6.EE.A.2c, 6.EE.B.6.

1. `01-variables.md` -- Use a letter as a variable for a number that is unknown or can change, such as n for a number of tickets, and read n + 4 and 3n in words.  
   Standards: "6.EE.A.2", "6.EE.B.6". Keywords: "variable".
2. `02-writing-expressions.md` -- Write algebraic expressions from words, such as "subtract y from 5" as 5 - y and "3 times the sum of n and 2" as 3(n + 2).  
   Standards: "6.EE.A.2a". Keywords: "algebraic expression".
3. `03-parts-of-expressions.md` -- Name the parts of an expression with the words sum, term, product, factor, quotient and coefficient, such as the 2 terms of 4x + 7 and the coefficient 4.  
   Standards: "6.EE.A.2b". Keywords: "coefficient".
4. `04-parts-as-one.md` -- View part of an expression as a single quantity, such as 2(8 + 7) as a product of two factors and (8 + 7) as one factor that is also a sum of two terms.  
   Standards: "6.EE.A.2b". Keywords: (none new).
5. `05-expressions-for-situations.md` -- Write an expression with a variable for a real-world quantity, such as the cost of t tickets at 7.50 dollars each plus a 3-dollar fee, 7.5t + 3.  
   Standards: "6.EE.B.6", "6.EE.A.2a". Keywords: (none new).
6. `06-evaluating.md` -- Evaluate an expression by substituting a value for its variable, including fractions and decimals, such as 3n + 2 for n = 1/3 is 3.  
   Standards: "6.EE.A.2c". Keywords: "substitute (a value)".
7. `07-formulas.md` -- Evaluate real-world formulas with the order of operations, such as V = s^3 for s = 1/2, P = 4s and d = 65t.  
   Standards: "6.EE.A.2c". Keywords: (none new).

## 03-equivalent-expressions/ -- Equivalent expressions

Use the properties of operations to write equivalent expressions, and tell whether two expressions are equivalent. Standards: 6.EE.A.3, 6.EE.A.4.

1. `01-equivalent-expressions.md` -- Explain that two expressions are equivalent when they have the same value for every value of the variable, such as y + y + y and 3y.  
   Standards: "6.EE.A.4". Keywords: "equivalent expressions".
2. `02-like-terms.md` -- Combine like terms to write a shorter equivalent expression, such as 4x + 3x = 7x and 2a + 5 + a = 3a + 5.  
   Standards: "6.EE.A.3". Keywords: "like terms".
3. `03-distributing.md` -- Use the distributive property to multiply out an expression, such as 3(2 + x) = 6 + 3x, and show it with an area model.  
   Standards: "6.EE.A.3". Keywords: (none new).
4. `04-factoring.md` -- Use the distributive property and the greatest common factor to write a sum as a product, such as 24x + 18y = 6(4x + 3y).  
   Standards: "6.EE.A.3". Keywords: (none new).
5. `05-using-properties.md` -- Use the commutative and associative properties with like terms to rewrite expressions, such as 5 + 2n + 3 = 2n + 8.  
   Standards: "6.EE.A.3". Keywords: (none new).
6. `06-equivalent-or-not.md` -- Decide whether two expressions are equivalent, proving it with properties or showing one value that makes them differ, such as 2(x + 3) and 2x + 3.  
   Standards: "6.EE.A.4", "6.EE.A.3". Keywords: (none new).

## 04-equations/ -- One-step equations

Find solutions of equations by substitution, and solve equations of the forms x + p = q and px = q. Standards: 6.EE.B.5, 6.EE.B.6, 6.EE.B.7.

1. `01-solutions.md` -- Decide which values from a given set make an equation true by substituting each one, such as which of 3, 4 and 5 is a solution of 2n + 1 = 9.  
   Standards: "6.EE.B.5". Keywords: "solution (of an equation)".
2. `02-addition-equations.md` -- Solve equations of the form x + p = q with a balance or a tape diagram and by subtracting p from both sides, such as x + 7 = 15, and check the solution.  
   Standards: "6.EE.B.7". Keywords: (none new).
3. `03-multiplication-equations.md` -- Solve equations of the form px = q by dividing both sides by p, such as 4x = 28, and check the solution.  
   Standards: "6.EE.B.7". Keywords: (none new).
4. `04-fraction-decimal-equations.md` -- Solve x + p = q and px = q with fractions and decimals, such as x + 2.35 = 7.1 and (2/3)x = 4, so x = 4 ÷ (2/3) = 6.  
   Standards: "6.EE.B.7". Keywords: (none new).
5. `05-writing-equations.md` -- Write an equation for a word problem, saying what the variable stands for, and solve it, such as 4 equal boxes hold 36 pens: 4b = 36.  
   Standards: "6.EE.B.6", "6.EE.B.7". Keywords: (none new).
6. `06-unknown-or-any-number.md` -- Tell when a variable stands for one unknown number (in an equation such as n + 5 = 12) and when it can be any number in a set (in an expression or a formula such as P = 4s).  
   Standards: "6.EE.B.6". Keywords: (none new).
7. `07-equation-problems.md` -- Solve real-world problems with one-step equations, such as finding a price from a total or a time from a distance at a constant speed.  
   Standards: "6.EE.B.7". Keywords: (none new).

## 05-inequalities/ -- Inequalities

Find which values make an inequality true, write inequalities x > c and x < c for conditions, and show their solutions on a number line. Standards: 6.EE.B.5, 6.EE.B.8.

1. `01-inequality-solutions.md` -- Decide which values from a given set make an inequality true by substituting each one, such as which of 2, 5 and 8 make n + 3 > 7 true.  
   Standards: "6.EE.B.5". Keywords: (none new).
2. `02-writing-inequalities.md` -- Write an inequality x > c or x < c for a condition, such as "riders must be taller than 48 inches" as h > 48.  
   Standards: "6.EE.B.8". Keywords: (none new).
3. `03-many-solutions.md` -- Explain why x > 3 has infinitely many solutions, including fractions and decimals such as 3.1 and 3 1/2, and why 3 is not one of them.  
   Standards: "6.EE.B.8". Keywords: (none new).
4. `04-graphing-inequalities.md` -- Show the solutions of x > c and x < c on a number line with an open circle and an arrow, including a negative c, such as x < -2.  
   Standards: "6.EE.B.8". Keywords: (none new).
5. `05-inequality-problems.md` -- Write and graph an inequality for a real-world condition, and decide whether given values meet it, such as temperatures below -5 °F.  
   Standards: "6.EE.B.8", "6.EE.B.5". Keywords: (none new).

## 06-two-variables/ -- Two variables that change together

Write an equation for a dependent variable in terms of an independent variable, and relate it to a table and a graph. Standards: 6.EE.C.9.

1. `01-independent-dependent.md` -- Tell the independent variable from the dependent variable in a situation where two quantities change together, such as the hours you work and the dollars you earn.  
   Standards: "6.EE.C.9". Keywords: "independent variable", "dependent variable".
2. `02-tables-from-equations.md` -- Make a table of values from an equation, such as y = 4x or y = x + 3, by substituting values of the independent variable.  
   Standards: "6.EE.C.9". Keywords: (none new).
3. `03-equations-from-tables.md` -- Write an equation for the dependent variable from a table or from words, such as d = 65t for a car at a constant speed of 65 miles per hour.  
   Standards: "6.EE.C.9". Keywords: (none new).
4. `04-graphing-relationships.md` -- Graph the pairs of a table in the first quadrant, the independent variable along the horizontal axis, and read values from the graph.  
   Standards: "6.EE.C.9". Keywords: (none new).
5. `05-tables-graphs-equations.md` -- Relate a table, a graph and an equation for one situation, and use any of them to answer questions, such as reading from the table or the graph when a plant 3 centimeters tall that grows 2 centimeters a week reaches 15 centimeters.  
   Standards: "6.EE.C.9". Keywords: (none new).

## Skills this part uses from parts 1 and 2

Parts 1 and 2 teach these; use them with a one-line reminder, never teach them again:

- From part 1 (`01-ratios-rates`): the greatest common factor and factoring a sum with the distributive property (01-factors-multiples/01, 05), in 03-equivalent-expressions/04; rates, unit rates, unit prices and constant speed (04-rates/01-04), in 02-variables-expressions/05, 04-equations/07 and 06-two-variables (d = 65t); ratio tables and graphing their pairs in the first quadrant (03-ratio-tables/01, 05), in 06-two-variables/02 and 04; percent (05-percent), only if a word problem needs it.
- From part 2 (`02-number-system`): dividing fractions by fractions and reciprocals (01-dividing-fractions/04, 05), in 04-equations/04; long division and the four operations on decimals (02-long-division, 03-decimal-operations), in 04-equations and 02-variables-expressions/06; negative numbers, integers and rational numbers on a horizontal number line (04-negative-numbers/01, 02, 06), in 05-inequalities/04 and 05; the term "inequality" and comparing rational numbers with > and < (05-ordering-absolute-value/01, 02), in 05-inequalities.

## Skills later parts use from this part

- Part 4 uses: exponents, "squared" and "cubed" (01-exponents/01-02), for V = s^3, the area of a square s^2 and the surface area of a cube 6s^2; variables, algebraic expressions, substituting into formulas (02-variables-expressions/01, 02, 06, 07), for A = bh, A = (1/2)bh, V = lwh, V = bh; solving px = q (04-equations/03, 04), to find a missing height, base or edge.

## Terms taught later (do not use them in this part)

- Part 4 (`04-geometry-statistics`): composite figure, net (of a solid), triangular prism, pyramid (solid), surface area, statistical question, variability, observation (in data), dot plot, distribution (of data), cluster (in data), outlier, symmetric (distribution), skewed, measure of center, median, mean (of data), measure of variation, range (of data), mean absolute deviation, quartile, interquartile range, box plot, five-number summary, histogram, frequency (in data).

Terms with a bracketed note are checked only inside math-6, so avoid the everyday word too in this part: no "net", "pyramid", "observation", "distribution", "cluster", "symmetric", "frequency", "range" (say "any number from 2 to 5"), and above all **no "mean" or "means"** ("3x means 3 times x" becomes "3x stands for 3 times x"; "meaning" and "meant" are fine). Do not say "surface area" (CCSS's example A = 6s^2 waits for part 4), "average" or "prism" alone ("rectangular prism" is known and fine).

Avoid anywhere in the course: "improper fraction" (say "a fraction greater than 1"), "trapezoid", "trapezium", "kite" (as a shape name), "capacity", "proportional" and "proportion", "constant of proportionality", "scale factor", "repeating decimal", "probability", "sample" and "population" (in statistics), "mode" (of data), "function", "slope", "linear", the signs >= and <= and the words for them ("at least", "at most").

## Terms taught before this part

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
