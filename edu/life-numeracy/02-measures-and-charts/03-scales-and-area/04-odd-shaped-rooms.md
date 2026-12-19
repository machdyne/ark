# L-shaped rooms

```lesson
(objective "Work out the area of an L-shaped room by cutting it into rectangles.")
(minutes 25)
(keywords "compound shape")
```

You can find the area of a room that is not a plain rectangle.

A **compound shape** is a shape made of simpler shapes put together. An L-shaped room is two rectangles. Cut it into two, find each area, and add.

```figure
(path '(60 40 260 40 260 115 160 115 160 190 60 190 60 40) 'ink 2)
(line 160 40 160 115 'ink 1)
(text 160 32 "8 m" 'centre 'small)
(text 266 82 "3 m" 'small)
(text 52 119 "6 m" 'right 'small)
(text 110 206 "4 m" 'centre 'small)
(text 110 119 "A" 'centre 'body 'bold)
(text 210 82 "B" 'centre 'body 'bold)
(caption "Cut into A (4 m by 6 m) and B (4 m by 3 m)")
```

```check
(number
  (ask "Part A is 4 m by 6 m. Part B is 4 m by 3 m. What is the area of the whole room, in m²?")
  (answer 36) (unit "m²") (from "4 * 6 + 4 * 3")
  (wrong-if 48 "That is 8 * 6, a full rectangle. The corner at the bottom right is not part of the room.")
  (wrong-if 24 "That is part A alone. Add part B too: 4 * 3 = 12.")
  (hint "Area of A: 4 * 6.")
  (hint "Area of B: 4 * 3. Add them."))
```

---

## Finding a missing side

Plans do not always give every side. Use the sides you have. Above, the whole room is 8 m across and part A is 4 m across, so part B is 8 - 4 = 4 m across. The whole room is 6 m tall and B is 3 m tall, so the gap under B is 3 m.

```check
(number
  (ask "An L-shaped room is 10 ft across the top. The narrow part at the bottom is 6 ft across. How wide is the cut-out corner?")
  (answer 4) (unit "ft") (from "10 - 6")
  (wrong-if 16 "The corner is what is left over, so take away: 10 - 6.")
  (hint "The top is the narrow part plus the corner."))
```

---

## Or take away

Another way: work out the full rectangle, then take away the missing corner.

Above: the full rectangle is 8 * 6 = 48 m². The missing corner is 4 * 3 = 12 m². 48 - 12 = 36 m², the same answer.

```check
(choice
  (ask "Why do both ways give the same area?")
  (right "Both count the same floor, just cut up in a different way")
  (wrong "It is a lucky coincidence"
    "It is not luck. The floor is the same whichever way you cut it, so its area must be the same.")
  (wrong "Because the room is a square"
    "The room is not a square. Any way of cutting the same floor gives the same area.")
  (hint "Is the floor any different when you cut it another way?"))
```

---

## A worked example

```figure
(poly '(60 40 168 40 168 112 276 112 276 184 60 184) 'grey)
(path '(60 40 168 40 168 112 276 112 276 184 60 184 60 40) 'ink 2)
(line 60 112 168 112 'ink 1)
(text 114 32 "9 ft" 'centre 'small)
(text 52 116 "12 ft" 'right 'small)
(text 168 200 "18 ft" 'centre 'small)
(text 282 152 "6 ft" 'small)
(caption "A kitchen, cut into a top and a bottom part")
```

```example
(example
  (problem "Find the area of this kitchen.")
  (step "Bottom part: 18 ft by 6 ft, so 18 * 6 = 108 sq ft.")
  (step "Top part: 9 ft wide. Its height is 12 - 6 = 6 ft.")
  (step "Top part: 9 * 6 = 54 sq ft.")
  (answer "108 + 54 = 162 sq ft."))
```

```check
(number
  (ask "Now you: work out the same kitchen by taking away. Full rectangle 18 ft by 12 ft, minus the missing corner 9 ft by 6 ft. Area in sq ft?")
  (answer 162) (unit "sq ft") (from "18 * 12 - 9 * 6")
  (wrong-if 216 "That is the full rectangle. Take away the missing corner, 9 * 6 = 54.")
  (hint "18 * 12 = 216.")
  (hint "Take away 9 * 6."))
```

---

## Practice

```check
(number
  (ask "A room is two rectangles: 5 m by 4 m and 2 m by 3 m. What is its area, in m²?")
  (answer 26) (unit "m²") (from "5 * 4 + 2 * 3")
  (wrong-if 14 "That adds all the side lengths. Find each area and add: 20 + 6.")
  (hint "5 * 4 and 2 * 3, then add."))
```

```check
(number
  (ask "A yard is 20 m by 15 m. A shed in one corner is 3 m by 2 m. What area of grass is left, in m²?")
  (answer 294) (unit "m²") (from "20 * 15 - 3 * 2")
  (wrong-if 306 "Take the shed away, don't add it: 300 - 6.")
  (hint "Full yard minus the shed."))
```

For a compound shape, cut it into rectangles and add their areas, or take the missing part away from a full rectangle.

# Lecture

## Not a rectangle

Many rooms are not plain rectangles. This one is L-shaped: a corner is
missing.

Length times width does not work at once. Which length? Which width?

The trick is to see it as a compound shape: simpler shapes put
together. An L is two rectangles.

```figure
(still
  (path '(50 40 162 40 162 96 246 96 246 180 50 180 50 40) 'ink 2)
  (text 106 32 "4 m" 'centre 'small)
  (text 44 114 "5 m" 'right 'small)
  (text 148 198 "7 m" 'centre 'small)
  (text 252 142 "3 m" 'left 'small))
(if (= (said) 1) (text 120 125 "which length?" 'centre 'small 'bold))
(if (>= (said) 2) (line 162 96 162 180 'warm 3))
```

---

## Cut it in two

Draw a line to cut the room into two rectangles. Here the cut runs
straight down from the inner corner.

Part A, on the left, is 4 meters wide and 5 meters tall. Part B, on
the right, is 3 meters tall. But how wide is B? The plan does not say.

```figure
(still
  (path '(50 40 162 40 162 96 246 96 246 180 50 180 50 40) 'ink 2)
  (line 162 96 162 180 'ink 1.5)
  (text 106 32 "4 m" 'centre 'small)
  (text 44 114 "5 m" 'right 'small)
  (text 148 198 "7 m" 'centre 'small)
  (text 252 142 "3 m" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 106 114 "A" 'centre 'big 'bold)
    (text 204 145 "B" 'centre 'big 'bold)
    (text 204 88 "?" 'centre 'body 'bold)))
```

---

## A missing side

Use the sides you have. The whole room is 7 meters across the bottom.
Part A takes 4 of them, so B is 7 take away 4: 3 meters wide.

In the same way, the room is 5 meters tall and B is 3, so the missing
corner is 2 meters deep.

Take away, don't add. A missing side is what is left over.

```figure
(still
  (path '(50 40 162 40 162 96 246 96 246 180 50 180 50 40) 'ink 2)
  (line 162 96 162 180 'ink 1.5)
  (text 106 32 "4 m" 'centre 'small)
  (text 44 114 "5 m" 'right 'small)
  (text 148 198 "7 m" 'centre 'small)
  (text 252 142 "3 m" 'left 'small))
(text 204 84 "7 - 4 = 3 m" 'centre 'small 'bold)
(if (>= (said) 1) (text 204 62 "5 - 3 = 2 m" 'centre 'small 'bold))
(if (>= (said) 2) (text 106 114 "not 7 + 4" 'centre 'small))
```

---

## Add the parts

Now each part is a plain rectangle. Part A is 4 by 5: 20 square
meters. Part B is 3 by 3: 9 square meters.

Add them: 20 plus 9 is 29 square meters for the whole room.

```figure
(still
  (path '(50 40 162 40 162 96 246 96 246 180 50 180 50 40) 'ink 2)
  (line 162 96 162 180 'ink 1.5)
  (text 106 32 "4 m" 'centre 'small)
  (text 44 114 "5 m" 'right 'small)
  (text 148 198 "7 m" 'centre 'small)
  (text 252 142 "3 m" 'left 'small)
  (text 106 114 "4 x 5 = 20" 'centre 'small)
  (text 204 142 "3 x 3 = 9" 'centre 'small))
(if (>= (said) 1) (text 204 70 "20 + 9 = 29 sq m" 'centre 'small 'bold))
```

---

## Cut the other way

You could cut it across instead. The bottom part is 7 by 3: 21. The
top part is 4 by 2: 8. And 21 plus 8 is 29 again.

Of course it is. The floor is the same however you cut it, so its
area must be the same. That gives you a check: work it out both ways.

```figure
(still
  (path '(50 40 162 40 162 96 246 96 246 180 50 180 50 40) 'ink 2)
  (line 50 96 162 96 'ink 1.5)
  (text 106 32 "4 m" 'centre 'small)
  (text 44 114 "5 m" 'right 'small)
  (text 148 198 "7 m" 'centre 'small)
  (text 252 142 "3 m" 'left 'small)
  (text 106 72 "4 x 2 = 8" 'centre 'small)
  (text 148 142 "7 x 3 = 21" 'centre 'small)
  (text 204 70 "8 + 21 = 29" 'centre 'small 'bold))
(if (>= (said) 1) (text 148 165 "the same floor" 'centre 'small))
```

---

## Or take away

There is a third way. Work out the full rectangle, as if the corner
were there: 7 by 5 is 35.

Then take away the missing corner, 3 by 2, which is 6. And 35 take
away 6 is 29, the same answer.

```figure
(still
  (path '(50 40 162 40 162 96 246 96 246 180 50 180 50 40) 'ink 2)
  (frame 162 40 84 56 'grey 1.5)
  (text 44 114 "5 m" 'right 'small)
  (text 148 198 "7 m" 'centre 'small))
(text 148 130 "7 x 5 = 35" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 204 72 "3 x 2 = 6" 'centre 'small)
    (text 148 152 "35 - 6 = 29" 'centre 'small 'bold)))
```

---

## Three slips

Three slips are common. Multiplying the two longest sides, 7 by 5,
counts the missing corner as floor.

Finding one part and forgetting the other gives only 20.

And cutting pieces that overlap counts some floor twice. The tall part
A and the whole bottom strip share a block 4 by 3. So 20 plus 21 makes
41: far too much.

```figure
(still
  (path '(50 40 162 40 162 96 246 96 246 180 50 180 50 40) 'ink 2))
(if (= (said) 0)
  (begin
    (frame 162 40 84 56 'bad 1.5)
    (text 204 72 "not floor" 'centre 'small)))
(if (= (said) 1) (text 106 114 "A only: 20" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (rect 50 96 112 84 'warm)
    (frame 50 96 112 84 'ink 1.5)
    (text 106 70 "counted twice" 'centre 'small)
    (arrow 106 76 106 92 'ink 1)
    (text 148 205 "20 + 21 = 41: too much" 'centre 'small 'bold)))
```

---

## A yard and a patio

A yard is 12 meters by 8. A patio fills one corner, 4 meters by 3. How
much is grass?

The whole yard is 12 times 8: 96 square meters.

The patio is 4 times 3: 12. Take it away, and 84 square meters are
grass.

Check by cutting. The part beside the patio is 8 by 8, which is 64.
The part under the patio is 4 by 5, which is 20. Together, 84.

```figure
(still
  (frame 60 34 216 144 'ink 2)
  (rect 204 34 72 54 'grey)
  (frame 204 34 72 54 'ink 1.5)
  (text 168 28 "12 m" 'centre 'small)
  (text 54 110 "8 m" 'right 'small)
  (text 240 58 "patio" 'centre 'small)
  (text 240 76 "4 x 3" 'centre 'small))
(if (>= (said) 1) (text 132 110 "12 x 8 = 96" 'centre 'small))
(if (>= (said) 2) (text 132 135 "96 - 12 = 84 sq m" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (line 204 88 204 178 'warm 2)
    (text 168 205 "64 + 20 = 84" 'centre 'small 'bold)))
```

---

## In short

A compound shape is simpler shapes put together. Cut it into
rectangles, find any missing side by taking away, and add the areas.

Or work out the full rectangle and take away the missing part. Both
ways give the same area, so one checks the other.

Next, the practice: you will find some areas of your own.

```figure
(still
  (path '(50 40 162 40 162 96 246 96 246 180 50 180 50 40) 'ink 2)
  (line 162 96 162 180 'ink 1.5)
  (text 106 114 "20" 'centre 'body 'bold)
  (text 204 142 "9" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 162 40 84 56 'grey 1.5)
    (text 148 205 "20 + 9 = 35 - 6 = 29" 'centre 'small 'bold)))
```
