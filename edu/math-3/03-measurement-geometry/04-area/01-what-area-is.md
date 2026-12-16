# What area is

```lesson
(objective "Explain area as the amount of flat space a shape covers.")
(standards "3.MD.C.5a")
(minutes 15)
(keywords "area")
```

You can tell which flat shape covers more space.

The **area** of a flat shape is how much space it covers. A big rug has more area than a small mat. It covers more of the floor.

```figure
(rect 30 40 170 120 'cool)
(frame 30 40 170 120 'ink 2)
(rect 220 120 70 50 'warm)
(frame 220 120 70 50 'ink 2)
(label 115 180 "rug" 'body 'bold)
(label 255 190 "mat" 'body 'bold)
(caption "A rug and a mat on a floor")
```

```check
(choice
  (ask "Which has more area?")
  (right "The rug")
  (wrong "The mat"
    "The mat is smaller. It covers less of the floor, so it has less area.")
  (wrong "The same area"
    "The rug covers much more of the floor than the mat. So their areas are not the same.")
  (hint "Which one covers more of the floor?"))
```

---

## Area is the inside

Area is the space inside a shape, not the line around it. When you paint a wall, you paint its area.

```figure
(rect 60 40 200 140 'grey)
(frame 60 40 200 140 'ink 3)
(rect 70 100 180 22 'paper)
(label 160 115 "area: all of the inside" 'small 'bold)
(caption "The shaded inside is the area.")
```

```check
(choice
  (ask "You cover a table top with paper. What are you covering?")
  (right "Its area")
  (wrong "Only its edge"
    "The paper covers the whole top, not just the edge. The space it covers is the area.")
  (wrong "Its height"
    "Height is how tall the table is. The paper lies flat on top: it covers the area.")
  (hint "Is the paper on the inside of the top, or only around it?"))
```

---

## Compare by putting one on the other

To compare 2 areas, you can lay one shape on the other. If one fits inside the other with space left, it has less area.

```figure
(define s (toggle 'on "Lay the card on the book" #f))
(rect 40 50 150 110 'cool)
(frame 40 50 150 110 'ink 2)
(label 115 40 "book cover" 'small)
(if s
    (begin (rect 50 60 90 70 'warm) (frame 50 60 90 70 'ink 2) (label 95 145 "card" 'small))
    (begin (rect 220 80 90 70 'warm) (frame 220 80 90 70 'ink 2) (label 265 170 "card" 'small)))
```

```check
(choice
  (ask "The card fits inside the book cover, with space left over. What does that tell you?")
  (right "The card has less area than the book cover")
  (wrong "The card has more area"
    "If the card had more area, it would stick out past the book cover. It fits inside with space left.")
  (wrong "The same area"
    "Same area would cover it exactly. Here part of the book cover is still showing.")
  (hint "Is any of the book cover still showing?"))
```

---

## Different shapes, same area

Two shapes can look different and still cover the same space. These shapes are each made of the same 4 squares, put in different places.

```figure
(ms-tiles 30 60 4 1 30 'warm)
(ms-tiles 200 45 2 2 30 'warm)
(caption "4 squares in a line; 4 squares in a block")
```

```check
(choice
  (ask "A long strip and a block are each made of the same 4 squares. Which has more area?")
  (right "The same area")
  (wrong "The long strip"
    "The strip is longer, but it is thinner. It still covers just 4 squares.")
  (wrong "The block"
    "The block is wider, but it is shorter. It covers 4 squares, the same as the strip.")
  (hint "Count the squares in each shape."))
```

---

## A worked example

```example
(example
  (problem "A blanket and a towel lie on a bed. The towel fits on the blanket, and the blanket still shows all around it. Which has more area?")
  (step "Area is how much flat space each one covers.")
  (step "The towel fits on top of the blanket with space left over.")
  (step "So the towel covers less space.")
  (answer "The blanket has more area."))
```

---

## Now you finish one

You lay a sticker on a postcard. The sticker fits on it, and the postcard shows all around the sticker.

```check
(choice
  (ask "Which has more area?")
  (right "The postcard")
  (wrong "The sticker"
    "The sticker fits on the postcard with space around it. So it covers less space.")
  (wrong "You cannot tell without a ruler"
    "You can tell by laying one on the other. The one that fits inside has less area.")
  (hint "Which one fits on the other?"))
```

---

## Practice

```check
(choice
  (ask "Shape A is made of 6 squares. Shape B is made of the same 6 squares, put in a different way. Which has more area?")
  (right "The same area")
  (wrong "The one that is longer"
    "Moving the squares changes the shape, not the space they cover. Both cover 6 squares.")
  (wrong "The one that is taller"
    "Moving the squares changes the shape, not the space they cover. Both cover 6 squares.")
  (hint "Do both shapes cover the same squares?"))
```

---

```check
(choice
  (ask "Which of these is about area?")
  (right "How much paper you need to cover a book")
  (wrong "How heavy a book is"
    "How heavy something is is about mass. Area is about how much flat space is covered.")
  (wrong "How long a pencil is"
    "That is a length. Area is about how much flat space a shape covers.")
  (hint "Area is about covering flat space."))
```

```check
(choice
  (ask "Square A fits inside square B with room to spare. Which has less area?")
  (right "Square A")
  (wrong "Square B"
    "B is the one with room to spare around A. So B covers more and A covers less.")
  (hint "Which one fits inside the other?"))
```

Now you know that area is how much flat space a shape covers.

# Lecture

## A rug and a mat

Look at the floor. Here is a big rug and a small mat.

The rug covers more of the floor than the mat.

How much flat space a shape covers is called its area. The rug has more area.

```figure
(still
  (rect 40 40 160 120 'cool)
  (frame 40 40 160 120 'ink 2)
  (rect 220 110 70 50 'warm)
  (frame 220 110 70 50 'ink 2)
  (label 120 182 "rug" 'body 'bold)
  (label 255 182 "mat" 'body 'bold))
(if (>= (said) 1) (text 160 210 "the rug covers more" 'centre 'small))
(if (>= (said) 2) (text 255 70 "area" 'centre 'big 'bold))
```

---

## Area is the inside

Area is the space inside a shape. It is not the line around it.

The line around it is the edge. The area is all of the inside.

When you paint a wall, you paint its area. You cover all of it.

```figure
(define w (if (>= (said) 2) (* 200 (/ (modulo (seconds) 4) 4)) 200))
(if (= (said) 1) (rect 60 40 200 140 'grey))
(if (>= (said) 2) (rect 60 40 w 140 'cool))
(frame 60 40 200 140 'ink 3)
(if (<= (said) 1) (text 160 28 "edge" 'centre 'body))
(if (= (said) 1)
  (begin
    (rect 80 100 160 22 'paper)
    (text 160 115 "area: all of the inside" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 210 "painting the area" 'centre 'small))
```

---

## Lay one on the other

How can you tell which shape has more area? One way is to lay one on the other.

Here is a card and a book cover. Lay the card on the book cover.

The card fits inside, with space left over. So the card has less area than the book cover.

```figure
(still
  (rect 40 50 150 110 'cool)
  (frame 40 50 150 110 'ink 2)
  (label 115 40 "book cover" 'small))
(if (>= (said) 1)
  (begin (rect 50 60 90 70 'warm) (frame 50 60 90 70 'ink 2) (label 95 148 "card" 'small))
  (begin (rect 210 80 80 60 'warm) (frame 210 80 80 60 'ink 2) (label 250 160 "card" 'small)))
(if (>= (said) 2) (text 160 200 "the card has less area" 'centre 'body 'bold))
```

---

## Same squares, new shape

Two shapes can look different and still have the same area.

This strip is made of 4 squares in a row.

Now watch the same 4 squares move into a block.

Both shapes cover 4 squares. So they have the same area.

```figure
(define t (if (>= (said) 2) (/ (clamp (- (modulo (seconds) 5) 1) 0 2) 2) 0))
(if (>= (said) 2) (grid 200 50 2 2 30 'grey))
(for-range 0 4
  (lambda (i)
    (let ((x (lerp (+ 40 (* 30 i)) (+ 200 (* 30 (modulo i 2))) t))
          (y (lerp 80 (+ 50 (* 30 (quotient i 2))) t)))
      (begin
        (rect (+ x 2) (+ y 2) 26 26 'warm)
        (frame x y 30 30 'ink 1.5)))))
(if (>= (said) 1) (text 100 140 "a strip" 'centre 'small))
(if (>= (said) 2) (text 230 140 "a block" 'centre 'small))
(if (>= (said) 3) (text 160 200 "4 squares each: the same area" 'centre 'small 'bold))
```

---

## A slip to watch for

Here is a slip people make. They think the longer shape has more area.

The strip is longer. But it is thinner too.

Count the squares. Each shape covers 4. So their areas are the same.

```figure
(still
  (ms-tiles 40 80 4 1 30 'warm)
  (ms-tiles 200 65 2 2 30 'warm))
(if (>= (said) 1)
  (begin
    (text 100 136 "longer, thinner" 'centre 'small)
    (text 230 150 "shorter, wider" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "4 squares and 4 squares" 'centre 'body 'bold))
```

---

## An example, slowly

A blanket and a towel lie on a bed. Which has more area?

Lay the towel on the blanket.

The towel fits. And the blanket still shows all around it.

So the towel covers less space. The blanket has more area.

```figure
(still
  (rect 50 40 220 140 'cool)
  (frame 50 40 220 140 'ink 2)
  (label 160 200 "blanket" 'small))
(if (>= (said) 1)
  (begin
    (rect 110 80 100 60 'warm)
    (frame 110 80 100 60 'ink 2)
    (label 160 114 "towel" 'small)))
(if (>= (said) 3) (text 160 218 "the blanket has more area" 'centre 'small 'bold))
```

---

## Covering things

You use area whenever you cover something flat.

How much paper do you need to cover a book? That depends on the area of the book.

How much carpet do you need for a room? That is the area of the floor.

Area is not how heavy, and not how long. It is how much flat space a shape covers.

```figure
(if (>= (said) 1)
  (begin
    (rect 40 60 90 110 'accent)
    (frame 40 60 90 110 'ink 2)
    (text 85 194 "book" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (ms-tiles 170 60 4 4 27 'grey)
    (text 224 194 "floor" 'centre 'small)))
```

---

## In short

Area is how much flat space a shape covers. It is all of the inside.

To compare 2 areas, you can lay one shape on the other.

Shapes can look different and still have the same area.

```figure
(still
  (rect 40 50 150 110 'cool)
  (frame 40 50 150 110 'ink 2))
(if (>= (said) 1) (begin (rect 50 60 90 70 'warm) (frame 50 60 90 70 'ink 2)))
(if (>= (said) 2)
  (begin
    (ms-tiles 220 60 1 4 25 'warm)
    (ms-tiles 250 160 2 2 25 'warm)))
(text 115 194 "area: the inside" 'centre 'small 'bold)
```
