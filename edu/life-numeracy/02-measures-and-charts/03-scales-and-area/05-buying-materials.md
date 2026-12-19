# Buying paint and flooring

```lesson
(objective "Work out how much paint or flooring to buy, rounding up to whole cans or packs.")
(minutes 25)
(keywords "coverage")
```

You can work out how many cans of paint or packs of flooring a job needs.

A can of paint or a pack of flooring says how much area it covers: its **coverage**. Every product is different, so read the label. In this lesson the coverages are made-up examples.

To find how many you need: divide the area by the coverage.

$$ 30 / 10 = 3 $$

So 30 m² of wall, with paint that covers 10 m² a can, needs 3 cans for one coat.

```check
(number
  (ask "A floor is 24 m². A pack of flooring covers 2 m². How many packs?")
  (answer 12) (unit "packs") (from "24 / 2")
  (wrong-if 48 "You multiplied. Each pack covers 2 m², so divide the area among the packs: 24 / 2.")
  (hint "Divide the area by the coverage of one pack."))
```

---

## Round up

You cannot buy part of a can. If the answer is not whole, round up to the next whole number, even if it is only a little over: rounding down leaves part of the job undone.

```check
(number
  (ask "A wall is 23 m². A can covers 10 m². How many cans must you buy?")
  (answer 3) (unit "cans") (from "23 / 10 + 0.7")
  (wrong-if 2 "23 / 10 = 2.3. Two cans cover only 20 m², so 3 m² would be left bare. Round up.")
  (wrong-if 2.3 "You cannot buy 0.3 of a can. Round up to whole cans.")
  (hint "23 / 10 = 2.3.")
  (hint "Round up to a whole can."))
```

---

## Walls

For walls, the area of each wall is its width times its height. A room's 4 walls together: the perimeter times the height. Take away big windows and doors if you like; many people leave them in, which gives a little spare.

```figure
(nu2-room 60 70 110 70 "4 m" "2.5 m" 'grey)
(nu2-room 180 70 82 70 "3 m" #f 'grey)
(text 160 170 "and the same again: 4 m, then 3 m" 'centre 'small)
(text 160 190 "walls side by side: perimeter times height" 'centre 'small)
```

```check
(number
  (ask "A room is 4 m by 3 m, and 2.5 m high. What is the area of its 4 walls, in m²?")
  (answer 35) (unit "m²") (from "2 * (4 + 3) * 2.5")
  (wrong-if 12 "That is the floor, 4 * 3. The walls are the perimeter, 14 m, times the height, 2.5 m.")
  (wrong-if 30 "That uses the area of the floor times 2.5. Use the perimeter: 2 * (4 + 3) = 14 m, then times 2.5.")
  (hint "The perimeter is 2 * (4 + 3) = 14 m.")
  (hint "Times the height, 2.5 m."))
```

---

## Two coats

Paint often needs two coats. Then you need twice the area.

```example
(example
  (problem "35 m² of wall, 2 coats. A can covers 12 m². How many cans?")
  (step "Two coats: 35 * 2 = 70 m².")
  (step "70 / 12 = 5.83...")
  (step "Round up.")
  (answer "6 cans."))
```

```check
(number
  (ask "Now you: 40 m² of wall, 2 coats. A can covers 15 m². How many cans?")
  (answer 6) (unit "cans") (from "40 * 2 / 15 + 2/3")
  (wrong-if 3 "That is for one coat. Two coats need twice the area: 80 m².")
  (wrong-if 5 "80 / 15 = 5.33. Five cans cover only 75 m², so round up to 6.")
  (hint "Double the area for 2 coats.")
  (hint "80 / 15, then round up."))
```

---

## Practice

```check
(number
  (ask "A floor is 14 ft by 10 ft. A box of tiles covers 15 sq ft. How many boxes, with no spare?")
  (answer 10) (unit "boxes") (from "14 * 10 / 15 + 2/3")
  (wrong-if 9 "140 / 15 = 9.33. Nine boxes cover only 135 sq ft. Round up to 10.")
  (hint "The area is 14 * 10 = 140 sq ft.")
  (hint "140 / 15, then round up."))
```

```check
(choice
  (ask "Paint costs \$32 a can. You need 2.2 cans' worth. What do you pay?")
  (right "\$96 for 3 cans" (true "3 * 32 = 96"))
  (wrong "\$70.40"
    "That is 2.2 * \$32. But a store sells whole cans, so you buy 3.")
  (wrong "\$64 for 2 cans"
    "Two cans would leave part of the wall unpainted. Round up to 3 cans.")
  (hint "How many whole cans must you buy?"))
```

Divide the area by the coverage and round up to whole cans or packs; double the area for two coats.

# Lecture

## Coverage

A can of paint or a pack of flooring says how much area it covers.
That is its coverage.

Every product is different, so read the label. The coverages here are
made-up examples.

```figure
(still
  (rect 110 62 100 10 'grey)
  (frame 110 70 100 110 'ink 2)
  (text 160 110 "PAINT" 'centre 'body 'bold)
  (text 160 140 "covers" 'centre 'small)
  (text 160 160 "8 sq m" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 205 "read the label" 'centre 'small))
```

---

## Divide by the coverage

To find how many you need, divide the area by the coverage. Take a
floor of 18 square meters, with packs that each cover 2. It needs 18
divided by 2: that is 9 packs.

Dividing asks how many 2s fit into 18. Watch the packs go down, two
squares at a time.

Multiplying instead, 18 times 2, gives 36 packs: far too many.

```figure
(still (text 160 40 "18 sq m, 2 sq m a pack" 'centre 'small 'bold))
(define k (if (>= (said) 1) (modulo (floor (/ (seconds) 0.7)) 10) 9))
(for-range 0 k
  (lambda (i)
    (begin
      (rect (+ 70 (* 60 (modulo i 3))) (+ 60 (* 30 (floor (/ i 3)))) 60 30 'cool)
      (frame (+ 70 (* 60 (modulo i 3))) (+ 60 (* 30 (floor (/ i 3)))) 60 30 'ink 2))))
(grid 70 60 6 3 30)
(text 160 175 (string-append "packs: " (fmt k 0)) 'centre 'body 'bold)
(if (>= (said) 2) (text 160 205 "not 18 x 2 = 36" 'centre 'small))
```

---

## Always round up

A wall is 26 square meters, and a can covers 8. Then 26 divided by 8
is 3.25 cans.

You cannot buy a quarter of a can. Three cans cover only 24 square
meters, and 2 would be left bare.

So round up, to 4 cans. Usually 3.25 would round down to 3. Here,
rounding down leaves the job unfinished, so you always round up.

```figure
(still
  (frame 50 90 182 40 'ink 2)
  (text 141 82 "wall: 26 sq m" 'centre 'small))
(text 160 40 "26 / 8 = 3.25 cans" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (for-range 0 3 (lambda (i) (begin (rect (+ 50 (* 56 i)) 94 56 32 'cool) (frame (+ 50 (* 56 i)) 94 56 32 'ink 1))))
    (rect 218 94 14 32 'bad)
    (text 160 160 "3 cans: 24 sq m, 2 left bare" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 218 94 56 32 'good 2)
    (text 160 185 "4 cans: 32 sq m, enough" 'centre 'small 'bold)))
```

---

## Walls

Each wall is a rectangle: its width times its height. Take a room 5
meters by 4, and 2.5 meters high.

Unfold the four walls and stand them side by side. Together they are
as long as the perimeter: 5, 4, 5 and 4 make 18 meters.

So the walls are the perimeter times the height. Here, that is 18
times 2.5: 45 square meters.

```figure
(still
  (frame 43 100 65 32.5 'ink 2)
  (frame 108 100 52 32.5 'ink 2)
  (frame 160 100 65 32.5 'ink 2)
  (frame 225 100 52 32.5 'ink 2)
  (text 75 92 "5" 'centre 'small)
  (text 134 92 "4" 'centre 'small)
  (text 192 92 "5" 'centre 'small)
  (text 251 92 "4" 'centre 'small)
  (text 160 50 "the four walls, side by side" 'centre 'small)
  (text 160 152 "2.5 m high" 'centre 'small))
(if (>= (said) 1) (text 160 177 "5 + 4 + 5 + 4 = 18 m" 'centre 'small))
(if (>= (said) 2) (text 160 202 "18 x 2.5 = 45 sq m" 'centre 'body 'bold))
```

---

## Doors and windows

A door or a big window is not painted. You can take it away. A door 2
meters high and 0.8 meters wide is 1.6 square meters, so the walls
become 43.4.

Many people leave them in. The answer is then a little more than
needed, which gives some spare.

```figure
(still
  (frame 43 100 65 32.5 'ink 2)
  (frame 108 100 52 32.5 'ink 2)
  (frame 160 100 65 32.5 'ink 2)
  (frame 225 100 52 32.5 'ink 2)
  (rect 70 106.5 10.4 26 'grey)
  (text 75 80 "door" 'centre 'small))
(text 160 165 "45 - 1.6 = 43.4 sq m" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 190 "or leave it in: some spare" 'centre 'small))
```

---

## Two coats

Paint often needs two coats. Then you are covering the area twice, so
double it: 45 times 2 is 90 square meters.

Say a can covers 12. Then 90 divided by 12 is 7.5. Round up: 8 cans.

Forgetting the second coat would give 45 divided by 12, about 3.75:
just 4 cans, only half the paint you need.

```figure
(still (text 160 40 "two coats" 'centre 'body 'bold))
(text 160 80 "45 x 2 = 90 sq m" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 110 "90 / 12 = 7.5" 'centre 'body)
    (text 160 140 "round up: 8 cans" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 190 "not 45 / 12: 4 cans" 'centre 'small))
```

---

## Check by multiplying back

You can check the number of cans by multiplying back.

Eight cans at 12 square meters each cover 96. That is at least 90, so
eight cans are enough.

Seven cans cover only 84, which is 6 short. So seven are not enough,
and eight is right.

```figure
(still
  (nu2-gauge 40 140 220 0 100 20 10 #f)
  (line 238 100 238 138 'ink 2)
  (text 238 92 "need 90" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (rect 40 116 211.2 14 'good)
    (text 120 108 "8 cans: 96" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (rect 40 116 184.8 14 'cool)
    (text 120 200 "7 cans: 84, 6 short" 'centre 'small)))
```

---

## An example, slowly

A floor is 4.2 meters by 3. A box of flooring covers 2.2 square
meters and costs 30. What will it cost?

The area: 4.2 times 3 is 12.6 square meters.

The boxes: 12.6 divided by 2.2 is about 5.73. Round up: 6 boxes.

The cost: 6 times 30 is 180. You pay for whole boxes, not for 5.73 of
them, so not about 172.

```figure
(still (text 160 40 "floor 4.2 m by 3 m" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 75 "4.2 x 3 = 12.6 sq m" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 105 "12.6 / 2.2 = about 5.73" 'centre 'body)
    (text 160 130 "round up: 6 boxes" 'centre 'body 'bold)))
(if (>= (said) 3)
  (begin
    (text 160 165 "6 x 30 = 180" 'centre 'body 'bold)
    (text 160 192 "whole boxes only" 'centre 'small)))
```

---

## In short

Find the area. Double it for two coats. Divide by the coverage.

Then round up to whole cans or packs, whatever the decimal. Multiply
back to check you have enough.

Next, the practice: you will plan some jobs yourself.

```figure
(still
  (text 160 60 "area / coverage" 'centre 'body 'bold)
  (text 160 85 "(x 2 for two coats)" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 130 "then round up" 'centre 'body 'bold)
    (text 160 155 "multiply back to check" 'centre 'small)))
```
