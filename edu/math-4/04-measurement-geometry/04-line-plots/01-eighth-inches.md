# Eighth inches

```lesson
(objective "Measure a length to the nearest eighth inch with a ruler.")
(standards "4.MD.B.4")
(minutes 20)
(keywords "eighth inch")
```

You can measure a length to the nearest eighth of an inch with a ruler.

You know half inches and quarter inches from grade 3. Now cut each inch into 8 equal parts.

An **eighth inch** is 1 of 8 equal parts of an inch. The shortest marks on this ruler are eighth inches.

```figure
(m4p4-ruler8 25 90 3 90)
(text 160 60 "Each inch: 8 equal parts" 'centre 'body 'bold)
(caption "Longest marks: inches. Then halves, quarters, eighths.")
```

```check
(number
  (ask "How many eighth inches make 1 inch?")
  (answer 8) (from "8")
  (wrong-if 4 "4 parts make quarter inches. Eighth inches are smaller: 8 of them make an inch.")
  (hint "The name tells you: eighth."))
```

---

## Reading the marks

Count the small marks after the last whole inch. Each one is 1/8 inch.

The strip below ends 3 marks after 1 inch. So it is $1 3/8$ inches long.

```figure
(rect 25 70 (* 90 (+ 1 (/ 3 8))) 16 'warm)
(frame 25 70 (* 90 (+ 1 (/ 3 8))) 16 'ink 1)
(m4p4-ruler8 25 90 3 90)
```

```check
(choice
  (ask "A strip ends 5 eighth-inch marks after 2 inches. How long is it?")
  (right "2 5/8 inches")
  (wrong "2 5/4 inches" "Each small mark is an eighth, not a quarter. 5 marks are 5/8.")
  (wrong "5/8 inch" "Do not forget the 2 whole inches before the marks.")
  (hint "2 whole inches, then 5 eighths."))
```

---

## Measure it

Move the slider to change the strip. Read its length to the eighth inch.

```figure
(define e (slider 'e 1 23 11 "Eighths" 1))
(rect 25 70 (* 90 (/ e 8)) 16 'warm)
(frame 25 70 (* 90 (/ e 8)) 16 'ink 1)
(m4p4-ruler8 25 90 3 90)
(math 160 180 (m4p4-lab e 8) 22)
(caption "Length of the strip, in inches")
```

The strip starts at 0. It is 11 eighths long: 1 inch and 3 eighths.

```check
(number
  (ask "A strip is 13 eighth inches long. How long is that in inches? Write a mixed number.")
  (answer 1.625) (unit "in") (from "1 + 5/8")
  (wrong-if 13 "That is the count of eighths. 8 eighths make 1 inch, and 5 eighths are left.")
  (wrong-if 1.3 "13 eighths is not 1.3. 8 eighths make 1 inch; 5/8 is left: 1 5/8.")
  (hint "8 eighths = 1 inch.")
  (hint "13 - 8 = 5 eighths left."))
```

---

## The nearest mark

An end may fall between 2 marks. Then read the mark it is closest to. That is the nearest eighth inch.

```check
(choice
  (ask "A pencil ends just past the mark for 4 2/8 inches, close to it. What is its length to the nearest eighth inch?")
  (right "4 2/8 inches")
  (wrong "4 3/8 inches" "The end is close to 4 2/8, not 4 3/8. Read the mark it is nearest to.")
  (wrong "4 inches" "The nearest eighth is a small mark, not the whole inch.")
  (hint "Which mark is it closest to?"))
```

---

## Same length, other names

4/8 inch is the same as 1/2 inch. 2/8 inch is the same as 1/4 inch. 6/8 inch is the same as 3/4 inch.

```check
(choice
  (ask "A bug is 6/8 inch long. Which length is the same?")
  (right "3/4 inch" (true "6/8 = 3/4"))
  (wrong "6/4 inch" (false "6/8 = 6/4") "6/4 is more than 1 inch. 6/8 is less than 1 inch: it is 3/4.")
  (wrong "1/6 inch" (false "6/8 = 1/6") "6/8 is 6 of 8 parts: most of an inch. That is 3/4.")
  (hint "Look where 6/8 is on the ruler: on the 3/4 mark."))
```

---

## Practice

```check
(number
  (ask "A leaf ends 7 eighth marks after 2 inches. How long is it, in inches?")
  (answer 2.875) (unit "in") (from "2 + 7/8")
  (wrong-if 2.7 "7 eighths is 7/8, not 7 tenths. Write 2 7/8.")
  (hint "2 inches and 7 eighths."))
```

```check
(number
  (ask "A ribbon is 3 eighth inches past 1 inch. How long is it, in inches?")
  (answer 1.375) (unit "in") (from "1 + 3/8")
  (wrong-if 3 "That is the count of marks. Add the whole inch first: 1 3/8.")
  (hint "1 inch and 3 eighths."))
```

The shortest marks on an inch ruler are eighth inches; count them after the last whole inch.

# Lecture

## Cutting an inch

Here is one inch, made big so you can see it. It has a long mark at
each end.

Cut the inch in half. Now you have half inches.

Cut each half in half again. Now you have quarter inches.

Cut each quarter in half one more time. Now the inch has 8 equal
parts. Each part is an eighth inch.

```figure
(define lv (min 3 (said)))
(still
  (line 40 100 280 100 'ink 2)
  (line 40 100 40 50 'ink 2)
  (line 280 100 280 50 'ink 2)
  (text 40 120 "0" 'centre 'small)
  (text 280 120 "1 inch" 'centre 'small))
(for-range 1 8
  (lambda (k)
    (let ((h (cond ((= k 4) 1) ((even? k) 2) (else 3))))
      (if (>= lv h)
          (line (+ 40 (* 30 k)) 100 (+ 40 (* 30 k)) (- 100 (cond ((= h 1) 38) ((= h 2) 28) (else 18))) 'ink 1.5)))))
(if (>= (said) 3)
  (begin
    (for-range 0 8 (lambda (k) (text (+ 55 (* 30 k)) 160 (fmt (+ k 1) 0) 'centre 'small)))
    (text 160 200 "8 eighths in 1 inch" 'centre 'body 'bold)))
```

---

## Long and short marks

A real ruler has all these marks, so they come in sizes.

The longest marks are the whole inches. The next longest are the
halves. Then the quarters.

The shortest marks of all are the eighth inches.

```figure
(still (m4p4-ruler8 25 90 3 90))
(if (>= (said) 1) (text 160 60 "longest: inches" 'centre 'small))
(if (>= (said) 2)
  (begin
    (arrow 36 170 36 98 'warm 1.5)
    (text 36 185 "1/8" 'centre 'small 'bold)
    (text 160 200 "shortest: eighths" 'centre 'small)))
```

---

## Reading a length

Put the start of a strip at 0. Then look at where it ends.

This strip ends after the 1 inch mark. So it is 1 whole inch, and a
bit more.

Count the small marks after the 1: one, two, three. Each one is an
eighth.

So the strip is 1 and 3 eighths inches long.

```figure
(still (m4p4-ruler8 25 90 3 90))
(rect 25 66 (* 90 (+ 1 (/ 3 8))) 18 'warm)
(frame 25 66 (* 90 (+ 1 (/ 3 8))) 18 'ink 1)
(if (>= (said) 1) (arrow 115 150 115 128 'ink 1.5))
(if (>= (said) 2)
  (for-range 1 4
    (lambda (k) (text (+ 115 (* 11.25 k)) 60 (fmt k 0) 'centre 'tiny 'bold))))
(if (>= (said) 3) (begin (math 130 190 "1 3/8" 22) (text 162 190 "inches" 'body 'bold)))
```

---

## Count up in eighths

Watch the strip grow, one eighth at a time.

Each time it passes a whole inch, start counting eighths again from
there.

8 eighths make 1 inch. So 11 eighths is 1 inch and 3 eighths.

```figure
(still (m4p4-ruler8 25 90 3 90))
(define e (+ 1 (floor (modulo (* 1.5 (seconds)) 23))))
(rect 25 66 (* 90 (/ e 8)) 18 'warm)
(frame 25 66 (* 90 (/ e 8)) 18 'ink 1)
(text 160 40 (string-append (fmt e 0) (if (= e 1) " eighth" " eighths")) 'centre 'small)
(math 160 180
  (let ((w (quotient e 8)) (r (modulo e 8)))
    (cond ((= r 0) (fmt w 0))
          ((= w 0) (string-append (fmt r 0) "/8"))
          (else (string-append (fmt w 0) " " (fmt r 0) "/8"))))
  22)
(if (>= (said) 2) (text 160 220 "8 eighths = 1 inch" 'centre 'small 'bold))
```

---

## The nearest mark

Things do not always end right on a mark. This strip ends between two
marks.

Look at which mark it is closest to. Here, it is closer to 2 and 2
eighths.

So to the nearest eighth inch, the strip is 2 and 2 eighths inches.

```figure
(still (m4p4-ruler8 25 90 3 90))
(define x1 (+ 25 (* 90 (+ 2 (/ 2.3 8)))))
(rect 25 66 (- x1 25) 18 'warm)
(frame 25 66 (- x1 25) 18 'ink 1)
(if (>= (said) 1)
  (begin
    (arrow (+ 25 (* 90 2.25)) 160 (+ 25 (* 90 2.25)) 130 'good 2)
    (text 160 180 "closer to this mark" 'centre 'small)))
(if (>= (said) 2) (begin (math 130 210 "2 2/8" 22) (text 162 210 "inches" 'body 'bold)))
```

---

## Other names

Some marks have more than one name.

2 eighths is the same as 1 quarter. They are on the same mark.

4 eighths is the same as 1 half. And 6 eighths is the same as 3
quarters.

```figure
(still
  (line 40 100 280 100 'ink 2)
  (line 40 100 40 50 'ink 2)
  (line 280 100 280 50 'ink 2)
  (for-range 1 8
    (lambda (k)
      (line (+ 40 (* 30 k)) 100 (+ 40 (* 30 k)) (- 100 (cond ((= k 4) 38) ((even? k) 28) (else 18))) 'ink 1.5)))
  (for-range 1 8 (lambda (k) (math (+ 40 (* 30 k)) 124 (m4p3-s k 8) 13))))
(if (>= (said) 1) (begin (math 100 40 "1/4" 16) (arrow 100 48 100 68 'warm 1.5)))
(if (>= (said) 2)
  (begin
    (math 160 30 "1/2" 16) (arrow 160 38 160 58 'warm 1.5)
    (math 220 40 "3/4" 16) (arrow 220 48 220 68 'warm 1.5)
    (text 160 190 "same marks, other names" 'centre 'small 'bold)))
```

---

## A mistake to watch for

A strip is 13 eighths long. Some people write 1.3. But that is a
decimal, in tenths. These parts are eighths.

Others just write 13 inches. That is the number of marks, not inches.

Take out 8 eighths for 1 whole inch. 13 take away 8 leaves 5. So it
is 1 and 5 eighths inches.

```figure
(still (m4p4-ruler8 25 90 3 90))
(rect 25 66 (* 90 (/ 13 8)) 18 'warm)
(frame 25 66 (* 90 (/ 13 8)) 18 'ink 1)
(if (>= (said) 0) (text 160 165 "1.3? no: not tenths" 'centre 'small))
(if (>= (said) 1) (text 160 185 "13 inches? no" 'centre 'small))
(if (>= (said) 2) (math 160 218 "13/8 = 1 5/8" 22))
```

---

## An example, slowly

A leaf is lined up with 0. Its tip ends past the 2 inch mark.

So start with 2 whole inches.

Now count the eighth marks after the 2. There are 7.

So the leaf is 2 and 7 eighths inches long. That is just short of 3
inches.

```figure
(still (m4p4-ruler8 25 90 3 90))
(define x1 (+ 25 (* 90 (+ 2 (/ 7 8)))))
(poly (list 25 72 (/ (+ 25 x1) 2) 56 x1 72 (/ (+ 25 x1) 2) 86) 'plant)
(line 25 72 x1 72 'ink 1)
(if (>= (said) 1) (arrow 205 160 205 128 'ink 1.5))
(if (>= (said) 2) (text 100 160 "7 eighths after 2" 'centre 'small 'bold))
(if (>= (said) 3) (begin (math 130 195 "2 7/8" 22) (text 162 195 "inches" 'body 'bold)))
```

---

## In short

An eighth inch is 1 of 8 equal parts of an inch. Its marks are the
shortest on the ruler.

To measure, start at 0. Read the last whole inch, then count the
eighths after it.

If the end falls between marks, choose the nearest one.

```figure
(still (m4p4-ruler8 25 90 3 90))
(if (>= (said) 1)
  (begin
    (rect 25 66 (* 90 (+ 1 (/ 3 8))) 18 'warm)
    (frame 25 66 (* 90 (+ 1 (/ 3 8))) 18 'ink 1)
    (math 130 180 "1 3/8" 22)
    (text 162 180 "inches" 'body 'bold)))
(if (>= (said) 2) (text 160 220 "between marks: the nearest one" 'centre 'small))
```
