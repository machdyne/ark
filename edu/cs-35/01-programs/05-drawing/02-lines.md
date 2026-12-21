# Lines

```lesson
(objective "Draw lines between two points, and shapes made of lines.")
(standards "1B-AP-10")
(minutes 20)
```

In this lesson you draw lines and shapes.

`LINE` draws a straight line from one point to another. It takes 4
numbers: x and y of the start, then x and y of the end.

```basic
10 CLS
20 LINE 0, 0, 319, 239
```

This draws a line from the top left corner to the bottom right corner.

```figure
(cs1-screen)
(cs1-line 0 0 319 239)
(text 44 208 "start: 0, 0" 'small)
(text 280 208 "end: 319, 239" 'small 'right)
```

```check
(choice
  (ask "Which line goes straight across the middle of the screen?")
  (right "LINE 0, 120, 319, 120")
  (wrong "LINE 120, 0, 120, 239"
    "Here x stays 120 and y goes from 0 to 239. That line goes straight down.")
  (wrong "LINE 0, 0, 319, 120"
    "This starts at the top left and ends half way down, so it slopes.")
  (hint "Across means y stays the same at both ends."))
```

```sources
(source "docs/basic_app.md, Beyond BASIC 1: LINE")
```

---

## A triangle

3 lines make a triangle. Each line starts where the last one ended.

```basic
10 CLS
20 LINE 160, 40, 60, 200
30 LINE 60, 200, 260, 200
40 LINE 260, 200, 160, 40
```

```figure
(cs1-screen)
(cs1-line 160 40 60 200)
(cs1-line 60 200 260 200)
(cs1-line 260 200 160 40)
(caption "3 lines make a triangle")
```

```check
(choice
  (ask "Which of the 3 lines is the flat bottom of the triangle?")
  (right "Line 30")
  (wrong "Line 20"
    "Line 20 goes from y = 40 to y = 200, so it slopes up to the top point.")
  (wrong "Line 40"
    "Line 40 goes from y = 200 back up to y = 40, so it slopes.")
  (hint "A flat line has the same y at both ends."))
```

---

## A shape that does not close

If one line ends somewhere else, the shape has a gap. Look for the
mistake here:

```basic
10 CLS
20 LINE 100, 50, 200, 50
30 LINE 200, 50, 200, 150
40 LINE 200, 150, 100, 150
50 LINE 100, 150, 100, 60
```

```figure
(cs1-screen)
(cs1-line 100 50 200 50)
(cs1-line 200 50 200 150)
(cs1-line 200 150 100 150)
(cs1-line 100 150 100 60)
(caption "A square with a gap")
```

```check
(choice
  (ask "How do you fix line 50 so the square closes?")
  (right "50 LINE 100, 150, 100, 50")
  (wrong "50 LINE 100, 150, 100, 150"
    "This line starts and ends at the same point, so it is just a dot. The side must go up to y = 50.")
  (wrong "50 LINE 100, 60, 100, 150"
    "This is the same line, drawn the other way. It still stops at y = 60.")
  (hint "The last line must end where the first line started: 100, 50."))
```

---

## Worked example

```example
(example
  (problem "Draw a line straight down the middle of the screen.")
  (step "Down the middle means x stays 160, half of 320.")
  (step "It starts at the top, y = 0, and ends at the bottom, y = 239.")
  (step "LINE 160, 0, 160, 239")
  (answer "LINE 160, 0, 160, 239"))
```

```example
(example
  (problem "Draw a big X across the whole screen.")
  (step "One line from the top left to the bottom right: LINE 0, 0, 319, 239.")
  (step (choice (ask "What is the other line?")
    (right "LINE 319, 0, 0, 239")
    (wrong "LINE 0, 239, 0, 0" "This goes straight up the left edge. The other line of the X goes from the top right to the bottom left.")
    (wrong "LINE 0, 0, 319, 239" "That is the first line again.")))
  (answer "LINE 0, 0, 319, 239 and LINE 319, 0, 0, 239"))
```

---

## Practice

```check
(number
  (ask "How many numbers does a LINE need?")
  (answer 4)
  (wrong-if 2 "2 numbers find one point. A line needs 2 points: x and y of the start, and x and y of the end.")
  (hint "A start point and an end point, each with x and y."))
```

```try
(try (app "basic")
  (task "In BASIC, type NEW. Type the triangle program and run it. Then add a line 50 that draws a line from the top point straight down to the bottom. Come back.")
  (check (choice
    (ask "Which line did you add?")
    (right "50 LINE 160, 40, 160, 200")
    (wrong "50 LINE 40, 160, 200, 160" "x comes first. The top point is x = 160, y = 40.")
    (wrong "50 LINE 160, 40, 260, 200" "That is the right side of the triangle, which is there already.")
    (hint "x stays 160. y goes from 40 to 200."))))
```

So: LINE draws from one point to another, and lines that meet end to end make shapes.

# Lecture

## From a point to a line

With PLOT, you light one pixel at a time. To draw a line that way, you would need a lot of PLOTs.

LINE does it all at once. It draws a straight line from one point to another.

A point needs two numbers, x and y. A line needs two points. So LINE takes 4 numbers.

```figure
(still (cs1-screen))
(for-range 0 11 (lambda (i) (circle (cs1-sx (+ 40 (* 24 i))) (cs1-sy (- 200 (* 16 i))) 1.5 'ink)))
(if (>= (said) 1) (cs1-line 40 200 280 40))
(if (>= (said) 2) (text 160 212 "2 points, 2 numbers each: 4 numbers" 'centre 'small 'bold))
```

---

## Four numbers

Here is a line: LINE 0, 0, 319, 239.

The first two numbers are the start: x 0, y 0. That is the top left corner.

The last two numbers are the end: x 319, y 239. That is the bottom right corner.

So the line goes from corner to corner, right across the screen.

```figure
(still
  (cs1-screen)
  (cs1-line 0 0 319 239)
  (text 160 212 "LINE 0, 0, 319, 239" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (circle (cs1-sx 0) (cs1-sy 0) 3 'ink)
    (text 52 36 "start: 0, 0" 'small)))
(if (>= (said) 2)
  (begin
    (circle (cs1-sx 319) (cs1-sy 239) 3 'ink)
    (text 268 180 "end: 319, 239" 'right 'small)))
(define f (clamp (/ (modulo (seconds) 3) 2.5) 0 1))
(if (>= (said) 3) (circle (cs1-sx (* f 319)) (cs1-sy (* f 239)) 4 'warm))
```

---

## Across and down

To go straight across, keep y the same at both ends. LINE 0, 120, 319, 120 goes across the middle.

To go straight down, keep x the same. LINE 160, 0, 160, 239 goes down the middle.

Half of 320 is 160, and half of 240 is 120. So the two lines cross in the middle.

```figure
(still
  (cs1-screen)
  (cs1-line 0 120 319 120)
  (text 200 98 "y stays 120" 'small 'bold))
(if (>= (said) 1)
  (begin
    (cs1-line 160 0 160 239)
    (text 166 40 "x stays 160" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (circle (cs1-sx 160) (cs1-sy 120) 3.5 'warm)
    (text 160 212 "they cross at 160, 120" 'centre 'body)))
```

---

## A mix-up

Here is a common mistake. You want a line across the middle. But you type LINE 120, 0, 120, 239.

Now x stays 120, and y goes from 0 to 239. So the line goes straight down, not across!

Remember: in each point, x comes first, and then y.

```figure
(still
  (cs1-screen)
  (line (cs1-sx 0) (cs1-sy 120) (cs1-sx 319) (cs1-sy 120) 'grey 1)
  (text 270 98 "you wanted" 'right 'small)
  (text 160 212 "LINE 120, 0, 120, 239" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (cs1-line 120 0 120 239)
    (text 138 60 "down, not across" 'small 'bold)))
(if (>= (said) 2) (text 220 170 "x first, then y" 'centre 'small 'bold))
```

---

## A triangle

Lines that meet end to end make shapes. Three lines make a triangle.

Line twenty goes from 160, 40 down to 60, 200.

Line thirty starts where that one ended, at 60, 200. It goes across to 260, 200.

Line forty goes from 260, 200 back up to 160, 40. That is where we began, so the triangle is closed.

```figure
(still
  (cs1-screen)
  (line (cs1-sx 160) (cs1-sy 40) (cs1-sx 60) (cs1-sy 200) 'grey 1)
  (line (cs1-sx 60) (cs1-sy 200) (cs1-sx 260) (cs1-sy 200) 'grey 1)
  (line (cs1-sx 260) (cs1-sy 200) (cs1-sx 160) (cs1-sy 40) 'grey 1)
  (text 168 40 "160, 40" 'small)
  (text 85 182 "60, 200" 'centre 'small)
  (text 235 182 "260, 200" 'centre 'small))
(if (>= (said) 1) (cs1-line 160 40 60 200))
(if (>= (said) 2) (cs1-line 60 200 260 200))
(if (>= (said) 3) (cs1-line 260 200 160 40))
(if (= (said) 0) (text 160 212 "3 lines" 'centre 'body 'bold))
(if (= (said) 1) (text 160 212 "20 LINE 160, 40, 60, 200" 'centre 'body))
(if (= (said) 2) (text 160 212 "30 LINE 60, 200, 260, 200" 'centre 'body))
(if (= (said) 3) (text 160 212 "40 LINE 260, 200, 160, 40" 'centre 'body))
```

---

## Which side is flat?

Which line is the flat bottom? Look at the y numbers.

Line thirty goes from y 200 to y 200. The same y at both ends means it is flat.

Lines twenty and forty go between y 40 and y 200. So they slope.

```figure
(still
  (cs1-screen)
  (cs1-line 160 40 60 200)
  (cs1-line 60 200 260 200)
  (cs1-line 260 200 160 40))
(if (>= (said) 1)
  (begin
    (line (cs1-sx 60) (cs1-sy 200) (cs1-sx 260) (cs1-sy 200) 'ink 3.5)
    (text 160 212 "line 30: y is 200 at both ends" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 104 104 "slopes" 'right 'small)
    (text 216 104 "slopes" 'small)))
```

---

## A gap

Here is a square with a mistake. Four lines should make it, each one starting where the last one ended.

Look at line fifty. It goes from 100, 150 up to 100, 60. But the square started at 100, 50.

So the line stops 10 pixels short. There is a gap at the top left corner.

To fix it, end line fifty at 100, 50. Now the last line ends where the first line began.

```figure
(still
  (cs1-screen)
  (cs1-line 100 50 200 50)
  (cs1-line 200 50 200 150)
  (cs1-line 200 150 100 150)
  (cs1-line 100 150 100 60))
(if (= (said) 1) (text 160 212 "50 LINE 100, 150, 100, 60" 'centre 'body))
(if (and (>= (said) 1) (< (said) 3)) (ring (cs1-sx 100) (cs1-sy 55) 10 'ink 1.5))
(if (= (said) 2) (text 98 54 "gap" 'right 'small 'bold))
(if (>= (said) 3)
  (begin
    (cs1-line 100 60 100 50)
    (text 160 212 "50 LINE 100, 150, 100, 50" 'centre 'body 'bold)))
```

---

## An example, slowly

Let's draw a big X across the whole screen together.

The first line goes from the top left corner to the bottom right. That is LINE 0, 0, 319, 239.

The other line goes from the top right corner to the bottom left. The top right is 319, 0. The bottom left is 0, 239.

So the second line is LINE 319, 0, 0, 239. Two lines, and the X is done.

```figure
(still (cs1-screen))
(if (>= (said) 1) (cs1-line 0 0 319 239))
(if (= (said) 1) (text 160 212 "LINE 0, 0, 319, 239" 'centre 'body))
(if (>= (said) 2)
  (begin
    (circle (cs1-sx 319) (cs1-sy 0) 3 'ink)
    (text 268 36 "319, 0" 'right 'small 'bold)
    (circle (cs1-sx 0) (cs1-sy 239) 3 'ink)
    (text 52 180 "0, 239" 'small 'bold)))
(if (>= (said) 3)
  (begin
    (cs1-line 319 0 0 239)
    (text 160 212 "LINE 319, 0, 0, 239" 'centre 'body 'bold)))
```

---

## Pictures from lines

Many pictures are made only of lines. A square with a triangle on top makes a house.

Even a letter can be lines. An A is two slanted lines, and one line across.

```figure
(still
  (cs1-screen)
  (cs1-line 60 110 160 110)
  (cs1-line 160 110 160 200)
  (cs1-line 160 200 60 200)
  (cs1-line 60 200 60 110)
  (cs1-line 60 110 110 50)
  (cs1-line 110 50 160 110))
(if (>= (said) 1)
  (begin
    (cs1-line 210 200 245 90)
    (cs1-line 245 90 280 200)
    (cs1-line 226 150 264 150)))
```

---

## In short

LINE draws a straight line between two points. It takes 4 numbers: x and y of the start, then x and y of the end.

The same y at both ends goes across. The same x at both ends goes down.

Lines that meet end to end make shapes. Next, you will draw some yourself.

```figure
(still (text 160 50 "LINE x, y, x, y" 'centre 'big 'bold))
(text 155 76 "start" 'centre 'small)
(text 215 76 "end" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 120 "same y: across" 'centre 'body)
    (text 160 144 "same x: down" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (line 160 160 120 205 'ink 1.5)
    (line 120 205 200 205 'ink 1.5)
    (line 200 205 160 160 'ink 1.5)))
```
