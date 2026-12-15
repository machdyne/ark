# Distance problems

```lesson
(objective "Solve word problems about distances with the four operations, showing them on a number line with a measurement scale.")
(standards "4.MD.A.2")
(minutes 25)
```

You can solve distance problems by drawing them on a number line marked in units.

Mia walks 300 meters to the park. Then she walks 500 meters to the library. How far does she walk?

```figure
(number-line 30 290 120 0 1000 100 200)
(nl-jump 0 300 'warm "300 m")
(nl-jump 300 800 'cool "500 m")
(nl-mark 800 'ink)
(caption "Distance in meters")
```

The hops join: $300 + 500 = 800$.

```check
(number
  (ask "How far does Mia walk, in meters?")
  (answer 800) (unit "m") (from "300 + 500")
  (wrong-if 200 "That is the difference. Mia walks both parts, so join them: 300 + 500.")
  (hint "Add the 2 hops."))
```

---

## How much farther?

A bike path is 900 meters long. Leo has ridden 600 meters. How far is left?

```figure
(number-line 30 290 120 0 1000 100 200)
(nl-jump 0 600 'warm "600 m")
(nl-jump 600 900 'cool "?")
(caption "Distance in meters")
```

```check
(number
  (ask "How many meters are left?")
  (answer 300) (unit "m") (from "900 - 600")
  (wrong-if 1500 "That adds. The whole path is 900 m. Take away the part Leo rode.")
  (hint "600 + ? = 900"))
```

---

## Equal parts

A race is 2 km. That is 2,000 meters. The race has 4 equal parts. How long is each part?

```figure
(number-line 30 290 120 0 2000 500 500)
(nl-jump 0 500 'cool)
(nl-jump 500 1000 'cool)
(nl-jump 1000 1500 'cool)
(nl-jump 1500 2000 'cool)
(caption "Distance in meters")
```

```check
(number
  (ask "How long is each part, in meters?")
  (answer 500) (unit "m") (from "2000 / 4")
  (wrong-if 8000 "That multiplies. The 2,000 m is shared into 4 parts: divide.")
  (wrong-if 1996 "That subtracts 4. Share 2,000 into 4 equal parts: 2,000 ÷ 4.")
  (hint "4 × ? = 2,000"))
```

---

## A worked example

```example
(example
  (problem "Sam runs 3 laps of a track. Each lap is 400 m. How far does he run?")
  (step "Each lap is the same: 3 equal hops of 400 on a number line.")
  (step "Multiply: 3 × 400.")
  (step (number (ask "3 × 400 = ?") (answer 1200) (from "3 * 400")
          (wrong-if 403 "Multiply, do not add: 3 laps of 400.")))
  (answer "Sam runs 1,200 m."))
```

---

## Now you finish one

A rope is 12 feet long. Ana cuts it into 3 equal pieces. How long is each piece?

```check
(number
  (ask "How long is each piece, in feet?")
  (answer 4) (unit "ft") (from "12 / 3")
  (wrong-if 9 "That subtracts 3. Share 12 feet into 3 equal pieces: 12 ÷ 3.")
  (wrong-if 36 "That multiplies. Cutting into pieces shares the length: divide.")
  (hint "3 × ? = 12"))
```

---

## Practice

```check
(number
  (ask "A bus goes 25 km in the morning and 18 km in the afternoon. How far does it go?")
  (answer 43) (unit "km") (from "25 + 18")
  (wrong-if 7 "That is the difference. The bus goes both distances in one day: add.")
  (hint "25 + 18 = ?"))
```

```check
(number
  (ask "A kite string is 100 feet long. 35 feet are still on the spool. How many feet are out?")
  (answer 65) (unit "ft") (from "100 - 35")
  (wrong-if 135 "That adds. The 100 feet is all of it: take away the part on the spool.")
  (hint "35 + ? = 100"))
```

---

```check
(number
  (ask "A path is 2 km long. A runner goes along it 3 times. How many meters does she run?")
  (answer 6000) (unit "m") (from "3 * 2 * 1000")
  (wrong-if 6 "6 is in kilometers. The question asks for meters: each km is 1,000 m.")
  (wrong-if 2003 "Multiply: 3 times 2,000 m.")
  (hint "2 km = 2,000 m.")
  (hint "3 × 2,000 = ?"))
```

On a number line marked in units, you can see whether to add, subtract, multiply or divide.

# Lecture

## Draw the trip

Mia walks 300 meters to the park. Then she walks 500 meters more, to
the library. How far does she walk in all?

A good first step is to draw it. Use a number line marked in meters.

Start at 0. Her first hop is 300 meters. Her second hop starts where
the first one ends, and goes 500 more.

```figure
(still (number-line 30 290 120 0 1000 100 200)
  (caption "distance in meters"))
(set! %nl (list 30 290 120 0 1000))
(if (>= (said) 2)
  (begin
    (nl-jump 0 300 'warm "300 m")
    (nl-jump 300 800 'cool "500 m")
    (nl-mark (min 800 (* 100 (modulo (seconds) 10))) 'ink)))
```

---

## Hops that join: add

The two hops join end to end. So you add them.

300 and 500 make 800. Mia walks 800 meters.

Does it make sense? The trip is longer than each part. So the answer
should be bigger than both. It is.

```figure
(still (number-line 30 290 120 0 1000 100 200))
(set! %nl (list 30 290 120 0 1000))
(nl-jump 0 300 'warm "300 m")
(nl-jump 300 800 'cool "500 m")
(if (>= (said) 1)
  (begin
    (nl-mark 800 'ink)
    (text 160 190 "300 + 500 = 800" 'centre 'big 'bold)))
```

---

## A part is missing: subtract

A bike path is 900 meters long. Leo has ridden 600 meters. How far is
left?

Draw the whole path, and the part he rode. The rest is the missing
part.

Count up from 600 to 900: that is 300. Or take away: 900 minus 600
is 300. There are 300 meters left.

```figure
(still (number-line 30 290 120 0 1000 100 200))
(set! %nl (list 30 290 120 0 1000))
(line (nl-x 0) 150 (nl-x 900) 150 'ink 1)
(text (nl-x 450) 168 "900 m path" 'centre 'small)
(nl-jump 0 600 'warm "600 m")
(if (>= (said) 1) (nl-jump 600 900 'cool "?"))
(if (>= (said) 2) (text 160 210 "900 - 600 = 300" 'centre 'big 'bold))
```

---

## The same hop again: multiply

Sam runs 3 laps of a track. Each lap is 400 meters.

On the line, that is 3 hops, all the same size.

Adding the same number again and again is multiplying. 3 times 400
is 1,200. Sam runs 1,200 meters.

```figure
(still (number-line 30 290 120 0 1600 200 400))
(set! %nl (list 30 290 120 0 1600))
(define k (if (>= (said) 1) (min 3 (floor (modulo (seconds) 6))) 1))
(for-range 0 k (lambda (i) (nl-jump (* 400 i) (* 400 (+ i 1)) 'warm "400")))
(if (>= (said) 2) (text 160 200 "3 x 400 = 1,200" 'centre 'big 'bold))
```

---

## Equal parts: divide

A race is 2 kilometers. That is 2,000 meters. The race has 4 equal
parts. How long is each part?

Now the whole is cut into equal hops. You know the whole and how many
parts. You want the size of one part. So divide.

2,000 divided by 4 is 500. Each part is 500 meters. Check it: 4 times
500 is 2,000.

```figure
(still (number-line 30 290 120 0 2000 500 500))
(set! %nl (list 30 290 120 0 2000))
(line (nl-x 0) 150 (nl-x 2000) 150 'ink 1)
(text 160 168 "2,000 m in all" 'centre 'small)
(if (>= (said) 1)
  (for-range 0 4 (lambda (i) (nl-jump (* 500 i) (* 500 (+ i 1)) 'cool "?"))))
(if (>= (said) 2) (text 160 210 "2,000 / 4 = 500" 'centre 'big 'bold))
```

---

## Which one?

So the picture tells you what to do.

Hops that join end to end: add.

The whole, with a part missing: subtract.

The same hop again and again: multiply. A whole cut into equal hops:
divide.

```figure
(still (text 160 30 "what the picture shows" 'centre 'body 'bold))
(if (>= (said) 1) (text 40 80 "hops join: add" 'left 'body))
(if (>= (said) 2) (text 40 120 "a part missing: subtract" 'left 'body))
(if (>= (said) 3)
  (begin
    (text 40 160 "the same hop: multiply" 'left 'body)
    (text 40 200 "equal parts: divide" 'left 'body)))
```

---

## A mistake to watch for

A kite string is 100 feet long. 35 feet are still on the spool. How
many feet are out?

Some people add, and get 135 feet. But the whole string is only 100
feet! A part can not be longer than the whole.

The 100 feet is all of it. Take away the part on the spool. 100 minus
35 is 65 feet.

```figure
(still (number-line 30 290 120 0 100 10 20)
  (caption "feet"))
(set! %nl (list 30 290 120 0 100))
(line (nl-x 0) 150 (nl-x 100) 150 'ink 1)
(text 160 168 "100 ft: all of it" 'centre 'small)
(if (= (said) 1) (text 160 205 "135 ft? longer than all of it!" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (nl-jump 0 65 'warm "65 out")
    (nl-jump 65 100 'cool "35")
    (text 160 205 "100 - 35 = 65" 'centre 'body 'bold)))
```

---

## An example, slowly

Ben's school is 800 meters from his home. He walks there and back.
How far does he walk?

Draw it. There is one hop of 800 meters to school. Then the same hop
back.

The same hop twice: multiply. 2 times 800 is 1,600 meters.

That is more than 1 kilometer. It is 1 kilometer and 600 meters.

```figure
(still (number-line 30 290 120 0 2000 100 500))
(set! %nl (list 30 290 120 0 2000))
(if (>= (said) 1)
  (begin
    (nl-jump 0 800 'warm "800")
    (nl-jump 800 1600 'cool "800")))
(if (>= (said) 2) (text 160 190 "2 x 800 = 1,600 m" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 220 "= 1 km and 600 m" 'centre 'body))
```

---

## In short

For a distance problem, draw a number line marked in units.

Show the trip as hops. The hops tell you to add, subtract, multiply or
divide.

Then check: does the answer make sense on the line?

```figure
(still (number-line 30 290 120 0 1000 100 200))
(set! %nl (list 30 290 120 0 1000))
(if (>= (said) 1)
  (begin
    (nl-jump 0 300 'warm "300")
    (nl-jump 300 800 'cool "500")))
(if (>= (said) 2) (text 160 200 "does it make sense?" 'centre 'body 'bold))
```
