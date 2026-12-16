# Mass

```lesson
(objective "Explain mass as how much matter an object has, and compare masses with a balance.")
(standards "3.MD.A.2")
(minutes 20)
(keywords "mass" "balance (for mass)")
```

You can tell which of 2 objects has more mass.

Everything is made of matter, or stuff. **Mass** is how much matter an object has. On Earth, an object with more mass is heavier to lift.

A brick and a sponge can be the same size. The brick has much more matter packed in it. So the brick has more mass.

```check
(choice
  (ask "A brick and a sponge are the same size. Which has more mass?")
  (right "The brick")
  (wrong "The sponge"
    "The sponge is full of tiny holes with air in them. The brick has much more matter, so it has more mass.")
  (wrong "The same mass"
    "Being the same size does not mean the same mass. The brick is much heavier to lift, so it has more mass.")
  (hint "Which one is heavier to lift?"))
```

---

## A balance

A **balance** compares 2 masses. It has a bar with a pan at each end. You put an object in each pan.

The side with more mass goes down. The side with less mass goes up.

```figure
(ms-balance "apple" "grape" -1)
(caption "The apple side is down.")
```

```check
(choice
  (ask "On this balance, which has more mass?")
  (right "The apple")
  (wrong "The grape"
    "The grape side is up. The side with more mass goes down, and that is the apple side.")
  (hint "Which side goes down?"))
```

---

## When the balance is level

When the bar is level, the 2 sides have the same mass.

Here 1 box is in each pan. The bar is level.

```figure
(ms-balance "box A" "box B" 0)
(caption "The bar is level.")
```

```check
(choice
  (ask "The bar is level. What do you know about box A and box B?")
  (right "The same mass")
  (wrong "Box A has more mass"
    "If box A had more mass, its side would go down. The bar is level, so the masses are the same.")
  (wrong "They are the same size"
    "A balance shows mass, not size. A small rock and a big pillow can have the same mass.")
  (hint "When does a side go down?"))
```

---

## Big is not always heavy

A bigger object does not always have more mass. A beach ball is big, but it is full of air.

Here a beach ball and a small rock are on the balance.

```figure
(ms-balance "ball" "rock" 1)
(caption "The rock side is down.")
```

```check
(choice
  (ask "Which has more mass: the beach ball or the small rock?")
  (right "The small rock")
  (wrong "The beach ball, because it is bigger"
    "The beach ball is bigger, but it is mostly air. The balance shows the rock side going down.")
  (wrong "You cannot tell"
    "You can tell from the balance. The rock side goes down, so the rock has more mass.")
  (hint "Look at the balance, not at the size."))
```

---

## A worked example

```figure
(ms-balance "pen" "pencil" -1)
(caption "Pen and pencil: the pen side is down.")
```

```example
(example
  (problem "The pen has more mass than the pencil. The pencil has more mass than the crayon. Which has the least mass?")
  (step "The pen is more than the pencil.")
  (step "The pencil is more than the crayon.")
  (step "So the pen is the most and the crayon is the least.")
  (answer "The crayon has the least mass."))
```

---

## Now you finish one

```figure
(ms-balance "cup" "spoon" -1)
(caption "Cup and spoon: the cup side is down.")
```

The cup has more mass than the spoon. On another balance, the spoon and a fork are level.

```check
(choice
  (ask "Which has more mass: the cup or the fork?")
  (right "The cup")
  (wrong "The fork"
    "The fork has the same mass as the spoon. The cup has more mass than the spoon, so it has more than the fork too.")
  (wrong "The same mass"
    "The fork is level with the spoon, not with the cup. The cup is heavier than the spoon.")
  (hint "The fork has the same mass as the spoon."))
```

---

## Practice

```figure
(ms-balance "shoe" "book" 1)
```

```check
(choice
  (ask "Which has less mass?")
  (right "The shoe")
  (wrong "The book"
    "The book side is down, so the book has more mass. The shoe side is up: it has less.")
  (hint "The side with less mass goes up."))
```

---

```check
(choice
  (ask "Which word is about how much matter an object has?")
  (right "Mass")
  (wrong "Size"
    "Size is how much space an object takes up. A big beach ball can have less matter than a small rock.")
  (wrong "Shape"
    "Shape is what an object looks like. Clay rolled into a ball or a snake has the same matter.")
  (hint "A balance compares it."))
```

```check
(choice
  (ask "You put a bracelet in one pan and a toy car in the other. The bar is level. What is true?")
  (right "The same mass")
  (wrong "The toy car has more mass"
    "If the toy car had more mass, its side would go down. A level bar means the masses are the same.")
  (wrong "The bracelet has more mass"
    "If the bracelet had more mass, its side would go down. A level bar means the masses are the same.")
  (hint "What does a level bar show?"))
```

Now you know that mass is how much matter an object has, and a balance shows which has more.

# Lecture

## How much stuff

Everything around you is made of matter. Matter is stuff.

Mass is how much matter an object has. On Earth, a thing with more mass is heavier to lift.

Here are a brick and a sponge. They are the same size. But the sponge is full of tiny holes with air in them. The brick is packed full.

So the brick has more mass.

```figure
(if (>= (said) 2)
  (begin
    (rect 40 80 100 60 'earth)
    (frame 40 80 100 60 'ink 2)
    (text 90 166 "brick" 'centre 'small)
    (rect 180 80 100 60 'accent)
    (frame 180 80 100 60 'ink 2)
    (for-range 0 8
      (lambda (i) (ring (+ 192 (* 11 i)) (+ 95 (* 15 (modulo i 3))) 4 'ink 1)))
    (text 230 166 "sponge" 'centre 'small)))
(if (>= (said) 1) (text 160 46 "mass: how much matter" 'centre 'body 'bold))
(if (>= (said) 3) (text 90 196 "more mass" 'centre 'small 'bold))
```

---

## A balance

A balance compares 2 masses. It has a bar with a pan at each end.

Put an apple in one pan. Put a grape in the other.

The side with more mass goes down. Here the apple side goes down.

So the apple has more mass. The grape side goes up. It has less.

```figure
(define tilt (if (>= (said) 2) -1 0))
(ms-balance (if (>= (said) 1) "apple" #f) (if (>= (said) 1) "grape" #f) tilt)
(if (>= (said) 2) (text 160 220 "down: more mass" 'centre 'small 'bold))
```

---

## Level

Sometimes the bar stays level.

Then the 2 sides have the same mass.

A level bar does not tell you the 2 things are the same size. It tells you they have the same mass.

```figure
(still (ms-balance "box A" "box B" 0))
(if (>= (said) 1) (text 160 36 "level: the same mass" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 220 "not the same size" 'centre 'small))
```

---

## Big is not always heavy

Here is a slip people make. They think a bigger thing always has more mass.

Put a big beach ball on one side. Put a small rock on the other.

The rock side goes down! The ball is big, but it is mostly air.

So look at the balance, not at the size.

```figure
(define tilt (if (>= (said) 2) 1 0))
(if (>= (said) 1) (ms-balance "ball" "rock" tilt) (ms-balance #f #f 0))
(if (>= (said) 2) (text 160 36 "the rock has more mass" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 220 "mass, not size" 'centre 'small))
```

---

## An example, slowly

Here is a puzzle. The pen has more mass than the pencil. The pen side goes down.

On the balance again, the pencil has more mass than the crayon.

So the pen has the most mass. The crayon has the least. You did not need to weigh the pen and the crayon together.

```figure
(if (= (said) 0) (ms-balance "pen" "pencil" -1))
(if (>= (said) 1) (ms-balance "pencil" "crayon" -1))
(if (>= (said) 2)
  (begin
    (text 160 32 "pen, pencil, crayon" 'centre 'small 'bold)
    (text 160 220 "most to least" 'centre 'small)))
```

---

## The same as

One more puzzle. The cup has more mass than the spoon.

On another balance, the spoon and a fork are level. So they have the same mass.

The fork has just as much mass as the spoon. So the cup has more mass than the fork too.

```figure
(if (= (said) 0) (ms-balance "cup" "spoon" -1))
(if (>= (said) 1) (ms-balance "spoon" "fork" 0))
(if (>= (said) 1) (text 160 36 "spoon = fork" 'centre 'body))
(if (>= (said) 2) (text 160 220 "cup: more than the fork" 'centre 'small 'bold))
```

---

## Balances long ago

Balances are very old. People have used them to buy and sell for a very long time.

A seller put food in one pan. In the other pan, the seller put pieces of metal. Each piece had a known mass.

When the bar was level, the food had the same mass as the metal pieces. Then the seller knew how much to charge.

```figure
(define tilt (if (>= (said) 2) 0 -0.6))
(if (>= (said) 1) (ms-balance "food" "metal" tilt) (ms-balance #f #f 0))
(if (>= (said) 2) (text 160 36 "level: the same mass" 'centre 'body 'bold))
```

---

## In short

Mass is how much matter an object has.

A balance compares 2 masses. The side with more mass goes down. A level bar means the same mass.

And a big thing does not always have more mass.

```figure
(still (ms-balance "more" "less" -1))
(if (>= (said) 1) (text 160 36 "down: more mass" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 220 "look at the balance" 'centre 'small))
```
