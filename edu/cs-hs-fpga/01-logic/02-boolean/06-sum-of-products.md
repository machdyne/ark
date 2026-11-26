# From a table to a circuit

```lesson
(objective "Write an expression from a truth table as a sum of products, and draw it as AND gates into an OR.")
(minutes 25)
(keywords "sum of products" "product term")
```

Often you know what a circuit must do as a truth table, and you need
the gates. There is a method that always works.

A **product term** is an AND of letters, each plain or primed, such
as `A'B` or `AB'C`. A product term with every input in it is 1 in
exactly one row of the table.

For the row A = 0, B = 1: put a prime on each letter that is 0. That
gives `A'B`, which is 1 only when A = 0 and B = 1.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.2, sum-of-products form")
```

```check
(choice
  (ask "Which product term is 1 only in the row A = 1, B = 0, C = 1?")
  (right "`AB'C`")
  (wrong "`A'BC'`"
    "That primes the letters that are 1. Prime the letters that are 0, so that each one becomes 1 in that row.")
  (wrong "`AC`"
    "AC is also 1 in the row 111. To pick out exactly one row, every input must be in the term.")
  (hint "Put a prime on each letter that is 0 in the row."))
```

---

## OR the rows together

Write a product term for every row where the output is 1, and OR them
together. The result is a **sum of products**: "sum" because + is OR,
"products" because each term is an AND.

Here is XOR. Its output is 1 in rows 01 and 10, so:

`Y = A'B + AB'`

```figure
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(define na (- 1 a)) (define nb (- 1 b))
(define p (* na b)) (define q (* a nb)) (define y (max p q))
(text 10 45 "A" 'small 'bold) (text 10 85 "B" 'small 'bold)
(fp1-wire 22 40 70 40 a) (dot 40 40) (fp1-wire 40 40 40 150 a)
(fp1-wire 22 80 70 80 b) (dot 56 80) (fp1-wire 56 80 56 110 b)
(fp1-gate 'not 70 20) (fp1-gate 'not 70 60)
(fp1-wire 128 40 140 40 na) (fp1-wire 140 40 140 70 na) (fp1-wire 140 70 160 70 na)
(fp1-wire 56 110 140 110 b) (fp1-wire 140 110 140 90 b) (fp1-wire 140 90 160 90 b)
(fp1-wire 40 150 160 150 a)
(fp1-wire 128 80 134 80 nb) (fp1-wire 134 80 134 170 nb) (fp1-wire 134 170 160 170 nb)
(fp1-gate 'and 160 60) (fp1-gate 'and 160 140)
(fp1-wire 210 80 225 80 p) (fp1-wire 225 80 225 110 p) (fp1-wire 225 110 (fp1-ix 'or 240) 110 p)
(fp1-wire 210 160 225 160 q) (fp1-wire 225 160 225 130 q) (fp1-wire 225 130 (fp1-ix 'or 240) 130 q)
(fp1-gate 'or 240 100)
(fp1-wire 290 120 300 120 y) (fp1-lamp 308 120 y)
(text 185 55 "A'B" 'centre 'small) (text 185 205 "AB'" 'centre 'small)
(caption "Y = A'B + AB': two ANDs into an OR")
```

```check
(choice
  (ask "A table has output 1 in the rows 00 and 11 only. What is its sum of products?")
  (right "`A'B' + AB`")
  (wrong "`A'B + AB'`"
    "That picks out the rows 01 and 10, where the output is 0. Write a term for each row where the output is 1.")
  (wrong "`A' + B`"
    "A sum of products has one full term per 1 row. Row 00 gives `A'B'` and row 11 gives AB.")
  (hint "Row 00 gives `A'B'`. What does row 11 give?"))
```

---

## A worked example

```example
(example
  (problem "The vote circuit's output is 1 for the rows 011, 101, 110 and 111. Write its sum of products.")
  (step "Row 011 gives `A'BC`. Row 101 gives `AB'C`.")
  (step "Row 110 gives `ABC'`. Row 111 gives ABC.")
  (step "OR them: four 3-input ANDs into a 4-input OR.")
  (answer "`Y = A'BC + AB'C + ABC' + ABC`"))
```

A sum of products is right, but often not small. With the laws of the
last lesson, this one simplifies to `AB + AC + BC`.

```check
(number
  (ask "Check that `AB + AC + BC` gives the vote for the row A = 1, B = 0, C = 1. What does it give?")
  (answer 1)
  (wrong-if 0 "AB is 0 and BC is 0, but AC is 1 · 1 = 1, and OR needs just one term at 1.")
  (hint "Work out AB, AC and BC."))
```

---

## Practice

```check
(choice
  (ask "A 2-input table has output 1 only in row 10. Which expression is it?")
  (right "`AB'`")
  (wrong "`A'B`"
    "That is row 01. In row 10, A is 1 (plain) and B is 0 (primed).")
  (wrong "`A + B'`"
    "That is a sum, and it is 1 in rows 00, 10 and 11. One row needs one product term.")
  (hint "Prime the letter that is 0."))
```

```check
(number
  (ask "A 3-input table has output 1 in 5 of its rows. How many product terms has its sum of products?")
  (answer 5)
  (wrong-if 3 "3 is the number of inputs, but terms are not counted by inputs. There is one term for each row where the output is 1.")
  (wrong-if 8 "Only the rows with output 1 get a term. Rows with 0 give none.")
  (hint "One term per 1 in the output column."))
```

---

```check
(choice
  (ask "In a sum-of-products circuit, which gates come first, next to the inputs (after any NOT gates)?")
  (right "AND gates, one per product term")
  (wrong "OR gates"
    "The OR comes last: it joins the product terms. Each product term is an AND.")
  (hint "Products are ANDs, sums are ORs. Which is worked out first?"))
```

So: write a product term for each row where the output is 1 and OR
them together; that always works, and the laws can then make it
smaller.
