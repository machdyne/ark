# Perimeter

```lesson
(objective "Work out the perimeter of a room, for example for a baseboard or a fence.")
(minutes 20)
(keywords "perimeter")
```

You can work out the distance all the way around a room or a yard.

The **perimeter** of a shape is the total length of its edges: the distance all the way around. You need it to buy a fence, a baseboard (the strip along the foot of a wall), or edging for a garden bed.

For a rectangle, the opposite sides are equal, so add all 4 sides:

$$ 5 + 4 + 5 + 4 = 18 $$

```figure
(nu2-room 70 50 200 160 "5 m" "4 m" #f)
(text 280 134 "4 m" 'small)
(text 170 228 "5 m" 'centre 'small)
```

```check
(number
  (ask "What is the perimeter of this 5 m by 4 m room, in meters?")
  (answer 18) (unit "m") (from "2 * (5 + 4)")
  (wrong-if 9 "That is only 2 sides. A room has 4 sides: 5 + 4 + 5 + 4.")
  (wrong-if 20 "That multiplies 5 * 4, which is about the floor space, not the edges. The perimeter adds the sides.")
  (hint "Add all 4 sides.")
  (hint "5 + 4 + 5 + 4."))
```

---

## A shortcut

Since the sides come in pairs, add the length and the width, then double:

$$ 2 * (5 + 4) = 18 $$

```check
(number
  (ask "A yard is 30 ft long and 22 ft wide. How many feet of fence go all the way around?")
  (answer 104) (unit "feet") (from "2 * (30 + 22)")
  (wrong-if 52 "That is one length and one width. Double it for the other two sides.")
  (wrong-if 660 "That is 30 * 22, which is about the ground inside. A fence goes along the edges, so add them.")
  (hint "Add the length and the width, then double."))
```

---

## Same units first

Both sides must be in the same unit before you add. A room 4 m by 350 cm: change 350 cm to 3.5 m first.

```check
(number
  (ask "A room is 4 m by 350 cm. What is its perimeter in meters?")
  (answer 15) (unit "m") (from "2 * (4 + 3.5)")
  (wrong-if 708 "4 and 350 are in different units. Change 350 cm to 3.5 m first.")
  (hint "350 cm is how many meters?")
  (hint "Then 2 * (4 + 3.5)."))
```

---

## Leaving out a door

A baseboard does not run across a doorway. Work out the perimeter, then take away the width of each door.

```example
(example
  (problem "A room is 4 m by 3 m with one door 0.9 m wide. How much baseboard do you need?")
  (step "Perimeter: 2 * (4 + 3) = 14 m.")
  (step "Take away the door: 14 - 0.9 = 13.1 m.")
  (answer "13.1 m of baseboard (and buy a little extra for cutting)."))
```

```check
(number
  (ask "Now you: a room is 12 ft by 10 ft with one 3 ft door. How many feet of baseboard?")
  (answer 41) (unit "feet") (from "2 * (12 + 10) - 3")
  (wrong-if 44 "That is the whole perimeter. Take away the 3 ft door.")
  (wrong-if 38 "Take the door away once, not twice: 44 - 3 = 41.")
  (hint "The perimeter is 2 * (12 + 10)."))
```

---

## Practice

```check
(number
  (ask "A square table is 1.2 m on each side. What is its perimeter, in meters?")
  (answer 4.8) (unit "m") (from "4 * 1.2")
  (wrong-if 2.4 "A square has 4 equal sides, not 2. 4 * 1.2.")
  (wrong-if 1.44 "That is 1.2 * 1.2, which is about the table top's space. For the perimeter, add the 4 sides.")
  (hint "A square has 4 equal sides."))
```

```check
(choice
  (ask "Which job needs the perimeter, not the floor space?")
  (right "Putting a border of tape around the edge of a floor")
  (wrong "Buying carpet to cover the floor"
    "Carpet covers the whole floor, so it needs the floor space, not the distance around it.")
  (wrong "Buying tiles for a floor"
    "Tiles fill the floor. That needs the floor space, which the next lesson teaches.")
  (hint "Which one goes only along the edges?"))
```

The perimeter is the distance around: for a rectangle, add the length and width and double.

# Lecture

## All the way around

The perimeter of a shape is the total length of its edges: the
distance all the way around it.

You need it whenever something runs along the edges. A fence around a
yard. A baseboard, the strip along the foot of a wall. Edging for a
garden bed.

```figure
(still (nu2-room 70 40 180 144 #f #f #f))
(define d (* 648 (/ (modulo (seconds) 8) 8)))
(define pts
  (if (< d 180) (list 70 40 (+ 70 d) 40)
    (if (< d 324) (list 70 40 250 40 250 (+ 40 (- d 180)))
      (if (< d 504) (list 70 40 250 40 250 184 (- 250 (- d 324)) 184)
        (list 70 40 250 40 250 184 70 184 70 (- 184 (- d 504)))))))
(path pts 'warm 4)
(text 160 105 "the distance around" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 135 "fence, baseboard, edging" 'centre 'small))
```

---

## Add every side

Take a room 5 meters long and 4 meters wide. Its opposite sides are
equal, so it has two sides of 5 and two of 4.

Walk around it: 5, then 4, then 5, then 4 again. That is 5 plus 4
plus 5 plus 4: 18 meters.

```figure
(still
  (nu2-room 70 40 180 144 "5 m" "4 m" #f)
  (text 258 116 "4 m" 'left 'small)
  (text 160 204 "5 m" 'centre 'small))
(define k (modulo (floor (/ (seconds) 1.2)) 5))
(if (>= (said) 1)
  (begin
    (if (>= k 1) (line 70 40 250 40 'warm 4))
    (if (>= k 2) (line 250 40 250 184 'warm 4))
    (if (>= k 3) (line 250 184 70 184 'warm 4))
    (if (>= k 4) (line 70 184 70 40 'warm 4))
    (text 160 118
      (string-append "so far: "
        (if (= k 0) "0" (if (= k 1) "5" (if (= k 2) "9" (if (= k 3) "14" "18")))) " m")
      'centre 'body 'bold)))
```

---

## A shortcut

Since the sides come in pairs, there is a shortcut. Add one length and
one width, then double: $2 * (5 + 4) = 18$.

```say
(say "Since the sides come in pairs, there is a shortcut. Add one length and one width, then double: two times, five plus four, is eighteen.")
```

Add first, then double. Doubling only the 5, then adding 4, gives 14:
that leaves out a whole side.

```figure
(still
  (nu2-room 70 40 180 144 "5 m" "4 m" #f)
  (text 258 116 "4 m" 'left 'small)
  (text 160 204 "5 m" 'centre 'small)
  (line 70 40 250 40 'warm 4)
  (line 70 40 70 184 'warm 4)
  (text 160 90 "5 + 4 = 9" 'centre 'body)
  (text 160 115 "9 x 2 = 18 m" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 150 "not 2 x 5 + 4 = 14" 'centre 'small))
```

---

## Edges, not floor

A common slip is to multiply: 5 times 4 is 20. That number is about
the floor space inside, which the next lesson is about.

The perimeter runs only along the edges. A fence or a baseboard is a
long strip, measured in meters, so you add up the sides it runs along.

```figure
(still
  (nu2-room 85 55 150 120 "5 m" "4 m" #f))
(if (= (said) 0)
  (begin
    (grid 85 55 5 4 30 'grey)
    (text 160 205 "5 x 4 = 20: the floor inside" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (frame 85 55 150 120 'warm 5)
    (text 160 205 "the edges: 18 m of strip" 'centre 'small 'bold)))
```

---

## Same units first

Before you add, every side must be in the same unit.

Say a room is 4 meters by 350 centimeters. Change the centimeters
first: 350 centimeters is 3.5 meters. Then 4 plus 3.5 is 7.5, and
doubled, 15 meters.

Add 4 and 350 as they stand, double, and you get 708. Seven hundred
and eight what? The number means nothing.

```figure
(still (frame 88 50 144 126 'ink 2) (text 160 44 "4 m" 'centre 'small))
(text 82 117 (if (>= (said) 1) "3.5 m" "350 cm") 'right 'small 'bold)
(if (>= (said) 1) (text 160 120 "2 x (4 + 3.5) = 15 m" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 205 "2 x (4 + 350) = 708 ?" 'centre 'small))
```

---

## In feet, too

The units can be anything, as long as they match. Your answer comes
out in the same unit as the sides.

A garden bed is 12 feet long and 3 feet wide. To edge it, add 12 and
3 to get 15, then double: 30 feet of edging.

```figure
(still
  (rect 70 90 200 50 'plant)
  (frame 70 90 200 50 'ink 2)
  (text 170 84 "12 ft" 'centre 'small)
  (text 64 119 "3 ft" 'right 'small))
(if (>= (said) 1)
  (begin
    (text 160 185 "2 x (12 + 3) = 30 feet" 'centre 'body 'bold)))
```

---

## An example, slowly

A room is 5 meters by 3.5 meters, with one door 0.8 meters wide. How
much baseboard do you need? It does not run across the doorway.

First the perimeter: 5 plus 3.5 is 8.5, and doubled, 17 meters.

Then take away the door: 17 take away 0.8 is 16.2 meters. With two
doors, you would take away each one.

Buy a little extra. Some is lost in cutting the corners.

```figure
(still
  (frame 70 40 180 126 'ink 2)
  (rect 190 162 28.8 8 'paper)
  (line 190 158 190 170 'ink 2)
  (line 218.8 158 218.8 170 'ink 2)
  (text 160 34 "5 m" 'centre 'small)
  (text 64 107 "3.5 m" 'right 'small)
  (text 204 188 "door 0.8 m" 'centre 'small))
(if (>= (said) 1) (text 160 85 "2 x (5 + 3.5) = 17 m" 'centre 'small))
(if (>= (said) 2) (text 160 110 "17 - 0.8 = 16.2 m" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 135 "and a little extra" 'centre 'small))
```

---

## Other shapes

A square has four equal sides, so its perimeter is 4 times one side. A
square table 1.5 meters on each side needs 6 meters of trim.

For any other shape, walk around it and add every edge. This L-shaped
room has edges of 4, 2, 2, 2, 6 and 4 meters: 20 meters in all.

```figure
(still
  (frame 40 80 60 60 'ink 2)
  (text 70 74 "1.5 m" 'centre 'small)
  (text 70 168 "4 x 1.5 = 6 m" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (path '(140 70 220 70 220 110 260 110 260 150 140 150 140 70) 'ink 2)
    (text 180 64 "4" 'centre 'small)
    (text 226 94 "2" 'left 'small)
    (text 240 104 "2" 'centre 'small)
    (text 266 134 "2" 'left 'small)
    (text 200 168 "6" 'centre 'small)
    (text 134 114 "4" 'right 'small)
    (text 200 195 "4 + 2 + 2 + 2 + 6 + 4 = 20" 'centre 'small 'bold)))
```

---

## In short

The perimeter is the distance all the way around. For a rectangle, add
the length and the width, then double.

Put the sides in the same unit first, and take away any doorway the
strip does not cross.

Next, the practice: you will work out some perimeters yourself.

```figure
(still
  (nu2-room 90 50 140 90 #f #f #f)
  (frame 90 50 140 90 'warm 4)
  (text 160 175 "2 x (length + width)" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 200 "same units; leave out doors" 'centre 'small))
```
