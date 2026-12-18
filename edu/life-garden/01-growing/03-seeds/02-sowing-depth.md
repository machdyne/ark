# How deep to sow

```lesson
(objective "Sow a seed at about 2 to 3 times its width deep, as seed packets say.")
(minutes 20)
(keywords "sow")
```

You can work out how deep to plant a seed.

To **sow** is to put seeds in soil so they grow. You can sow in the garden or in pots.

First, read the seed packet. It tells you how deep to sow, how far apart, and when. Always follow it.

```check
(choice
  (ask "Where is the best place to find how deep to sow your seeds?")
  (right "On the seed packet")
  (wrong "Every seed goes 1 inch deep"
    "Seeds are very different sizes, so they go at different depths. The packet tells you.")
  (wrong "As deep as your hand"
    "That is far too deep for most seeds. The packet tells you the depth for that seed.")
  (hint "What comes with the seeds when you buy them?"))
```

---

## The rule of thumb

When there is no packet, there is a rule of thumb. Sow a seed about 2 to 3 times as deep as the seed is wide.

A bean about 1/2 inch (about 1 cm) wide goes about 1 to 1 1/2 inches (2.5 to 4 cm) deep.

Move the slider to sow the bean.

```figure
(define d (slider 'depth 0 3 0.5 "Depth (inches)" 0.25))
(define u 36)
(define gy 70)
(gd-ground 0 gy 320 150)
(for-range 0 4 (lambda (i)
  (gd-ln 40 (+ gy (* i u)) 56 (+ gy (* i u)) 1)
  (gd-tag 62 (+ gy (* i u) 5) (fmt i 0))))
(gd-ln 40 gy 40 (+ gy (* 3 u)) 1)
(gd-seed 160 (+ gy (* d u)) 9 6)
(text 16 30 (string-append "Depth: " (fmt d 2) " inches") 'body)
(text 16 52 (if (< d 1) "too shallow: it may dry out" (if (<= d 1.5) "about right" (if (<= d 2) "a little deep" "too deep: its food may run out"))) 'body 'bold)
(caption "A bean 1/2 inch wide (inches on the left)")
```

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "A seed is 1/2 inch wide. About how deep should it go?")
  (right "About 1 to 1 1/2 inches" (true "2 * 1/2 = 1") (true "3 * 1/2 = 1 1/2"))
  (wrong "About 1/2 inch"
    "That is only as deep as the seed is wide. The rule is 2 to 3 times its width.")
  (wrong "About 3 inches"
    "That is 6 times its width. The seed's stored food may run out before the shoot reaches the light.")
  (hint "Work out 2 times 1/2 and 3 times 1/2."))
```

---

## Too deep, too shallow

A seed's shoot grows on its stored food until it reaches the light. Sown too deep, it can run out of food on the way up.

Sown too shallow, a seed can dry out, wash away or be eaten by birds.

```check
(choice
  (ask "Why can a seed sown too deep fail?")
  (right "Its stored food runs out before the shoot reaches the light")
  (wrong "It gets too much water"
    "Depth does not decide the water much. The trouble is the long way up on a small store of food.")
  (wrong "Roots cannot grow deep"
    "Roots grow down easily. It is the shoot that must reach the light before the food runs out.")
  (hint "What does the shoot live on before it has leaves?"))
```

---

## Tiny seeds

Some seeds, like lettuce seeds, are tiny. They go only just under the surface. Many packets say to cover them very lightly, or to press them onto the soil.

```check
(choice
  (ask "Lettuce seeds are tiny, much smaller than a grain of rice. How should you sow them?")
  (right "Barely covered, near the surface")
  (wrong "2 inches deep, like big seeds"
    "A tiny seed has very little stored food. Its shoot could never climb up 2 inches of soil.")
  (wrong "In a deep hole, so birds cannot find them"
    "Too deep and they will not come up at all. Tiny seeds go just under the surface.")
  (hint "2 to 3 times a tiny width is still tiny."))
```

---

## A worked example

```example
(example
  (problem "A pea is about 1/4 inch wide. About how deep should you sow it, by the rule of thumb?")
  (step "The rule: 2 to 3 times as deep as the seed is wide.")
  (step "2 times 1/4 inch is 1/2 inch.")
  (step "3 times 1/4 inch is 3/4 inch.")
  (answer "About 1/2 to 3/4 inch deep."))
```

---

## Now you finish one

```check
(number
  (ask "A squash seed is about 1/2 inch wide. Sow it 3 times as deep as it is wide. How deep is that, in inches?")
  (answer 1.5) (from "3 * 1/2") (unit "inches")
  (wrong-if 3 "3 is the times, not the depth. 3 times 1/2 inch is 1 1/2 inches.")
  (wrong-if 1 "1 inch is 2 times its width. The question asks for 3 times.")
  (hint "3 halves of an inch.")
  (hint "1/2 + 1/2 + 1/2"))
```

---

## Practice

```check
(number
  (ask "A seed is 1/8 inch wide. How deep is 2 times its width, in inches? (Type a fraction or a decimal.)")
  (answer 0.25) (from "2 * 1/8") (unit "inches")
  (wrong-if 0.125 "That is as deep as the seed is wide. Double it.")
  (hint "Double 1/8."))
```

```check
(choice
  (ask "A packet says to sow carrot seeds 1/4 inch deep. Your rule of thumb gives 1/8 inch. What should you do?")
  (right "Follow the packet: 1/4 inch")
  (wrong "Follow the rule of thumb: 1/8 inch"
    "The rule of thumb is for when you have no packet. The packet is written for that seed.")
  (wrong "Go halfway between"
    "There is no need to guess. The packet gives the depth for that seed.")
  (hint "Which comes first: the packet or the rule of thumb?"))
```

```check
(text
  (ask "Type the word that means to put seeds in soil so they grow.")
  (accept "sow") (accept "sowing") (accept "plant")
  (hint "It sounds like the word for using a needle and thread.")
  (hint "s.w"))
```

Read the packet first; with no packet, sow a seed about 2 to 3 times as deep as it is wide.

# Lecture

## Read the packet

To sow means to put seeds in soil, so they grow. You can sow in the garden, or in pots.

Before you sow, read the seed packet. It tells you how deep to sow, how far apart, and when.

Always follow the packet. It was written for that kind of seed.

```figure
(still
  (rect 100 40 120 160 'paper)
  (frame 100 40 120 160 'ink 2)
  (text 160 70 "SEEDS" 'body 'bold 'centre))
(if (>= (said) 1)
  (begin
    (text 116 110 "how deep" 'small)
    (text 116 136 "how far apart" 'small)
    (text 116 162 "when" 'small)))
(if (>= (said) 2) (text 160 214 "follow it" 'body 'bold 'centre))
```

---

## A rule of thumb

What if you have no packet? Then there is a rule of thumb. Sow a seed about two to three times as deep as the seed is wide.

First, look at how wide the seed is.

Then picture two or three seeds lined up end to end, going down into the soil. The seed goes about that deep.

```figure
(still
  (gd-ground 0 70 320 150)
  (gd-seed 100 88 12 8))
(if (>= (said) 1)
  (begin
    (line 88 104 112 104 'paper 4)
    (line 88 104 112 104 'ink 1.5)
    (gd-tag 130 110 "how wide")))
(if (>= (said) 2)
  (begin
    (gd-seed 220 82 8 12)
    (gd-seed 220 106 8 12)
    (gd-seed 220 130 8 12)
    (gd-tag 130 160 "2 to 3 times")))
```

---

## A bean

Let's try it on a bean. A bean is about half an inch wide. That is about one centimeter.

Two times half an inch is one inch.

Three times half an inch is one and a half inches.

So sow the bean about one to one and a half inches deep. That is about two and a half to four centimeters.

```figure
(define u 36)
(define gy 80)
(still
  (gd-ground 0 gy 320 140)
  (gd-ln 40 gy 40 (+ gy (* 3 u)) 1)
  (for-range 0 4
    (lambda (i)
      (gd-ln 40 (+ gy (* i u)) 56 (+ gy (* i u)) 1)
      (gd-tag 62 (+ gy (* i u) 5) (fmt i 0)))))
(text 300 40 "inches" 'small 'right)
(if (= (said) 0) (gd-seed 160 (+ gy 20) 9 6))
(if (>= (said) 1)
  (begin
    (gd-ln 120 (+ gy u) 200 (+ gy u) 1)
    (gd-tag 210 (+ gy u 5) "2 x 1/2")))
(if (>= (said) 2)
  (begin
    (gd-ln 120 (+ gy (* 1.5 u)) 200 (+ gy (* 1.5 u)) 1)
    (gd-tag 210 (+ gy (* 1.5 u) 18) "3 x 1/2")))
(if (>= (said) 3)
  (begin
    (gd-seed 160 (+ gy (* 1.25 u)) 9 6)
    (text 40 52 "about right" 'body 'bold)))
```

---

## Too deep

Why does depth matter? Until it has leaves, a seedling has no way to make food. Its shoot grows on food stored inside the seed.

Sown too deep, the food can run out before the shoot reaches the light. Then the seedling never comes up.

```figure
(define L (clamp (* 14 (modulo (seconds) 9)) 0 70))
(still (gd-ground 0 60 320 160))
(define (shoot x sy)
  (if (> L 0) (gd-ln x sy x (- sy L) 2))
  (gd-seed x sy 9 6)
  (rect (- x 10) (+ sy 12) (* 20 (- 1 (/ L 70))) 5 'paper))
(shoot 90 100)
(shoot 230 190)
(if (>= L 50)
  (begin
    (gd-leaf 90 (- 100 L) 16 -1 'plant)
    (gd-leaf 90 (- 100 L) 16 1 'plant)))
(gd-tag 40 214 "food in the seed")
(if (>= (said) 1)
  (begin
    (text 230 44 "too deep" 'small 'bold 'centre)
    (if (>= L 70) (gd-tag 190 100 "food ran out"))))
```

---

## Too shallow

Too shallow is a problem too.

A seed lying near the top can dry out in the sun.

Rain can wash it away. And birds can find it and eat it.

```figure
(still
  (gd-ground 0 120 320 100)
  (gd-seed 160 118 9 6))
(if (>= (said) 1)
  (begin
    (circle 60 50 14 'accent)
    (ring 60 50 14 'ink 1.5)
    (text 60 90 "dries out" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (for-range 0 3
      (lambda (i)
        (let ((y (+ 40 (modulo (+ (* 50 (seconds)) (* 25 i)) 70))))
          (line (+ 140 (* 14 i)) y (+ 136 (* 14 i)) (+ y 10) 'ink 1.5))))
    (path '(214 60 226 68 238 60 250 68 262 60) 'ink 2)
    (text 238 100 "birds, rain" 'small 'centre)))
```

---

## Tiny seeds

Some seeds are tiny. A lettuce seed is much smaller than a grain of rice.

Two or three times a tiny width is still tiny. So tiny seeds go only just under the surface.

Many packets say to cover them very lightly, or just to press them onto the soil.

```figure
(still
  (gd-ground 0 120 320 100)
  (text 160 60 "lettuce seeds" 'body 'centre))
(for-each (lambda (x) (circle x 125 3 'paper) (circle x 125 2 'ink)) '(100 140 180 220))
(if (>= (said) 1) (gd-tag 90 170 "just under the top"))
(if (>= (said) 2) (text 160 90 "cover lightly" 'small 'bold 'centre))
```

---

## A pea, slowly

Here is an example. A pea is about a quarter of an inch wide. How deep should you sow it?

Two times a quarter of an inch is half an inch.

Three times a quarter of an inch is three quarters of an inch.

So sow the pea about half to three quarters of an inch deep.

```figure
(define xs '(40 100 160 220 280))
(define ls '("0" "1/4" "1/2" "3/4" "1"))
(still
  (line 40 120 280 120 'ink 1.5)
  (for-range 0 5
    (lambda (i)
      (line (list-ref xs i) 112 (list-ref xs i) 128 'ink 1.5)
      (text (list-ref xs i) 150 (list-ref ls i) 'small 'centre)))
  (text 160 186 "inches deep" 'small 'centre))
(if (= (said) 0) (gd-seed 70 70 28 18))
(if (>= (said) 1)
  (begin
    (arc 70 120 30 0 180 'ink 1.5)
    (arc 130 120 30 0 180 'ink 1.5)))
(if (>= (said) 2) (arc 190 120 30 0 180 'ink 1.5))
(if (>= (said) 3)
  (begin
    (rect 160 116 60 8 'accent)
    (text 190 60 "sow here" 'small 'bold 'centre)))
```

---

## Packet first

What if the packet and the rule of thumb do not agree?

Follow the packet. The rule of thumb is only for when you have no packet. The packet was written for that seed.

```figure
(still
  (rect 40 60 100 120 'paper)
  (frame 40 60 100 120 'ink 2)
  (text 90 90 "packet" 'small 'bold 'centre)
  (frame 180 60 100 120 'ink 1)
  (text 230 90 "rule" 'small 'bold 'centre))
(if (>= (said) 1)
  (begin
    (path '(70 136 84 150 110 116) 'ink 3)
    (text 160 214 "packet first" 'body 'bold 'centre)))
```

---

## In short

Read the seed packet first, and follow it.

With no packet, sow a seed about two to three times as deep as it is wide.

Too deep, and its food runs out on the way up. Too shallow, and it can dry out or be eaten. Tiny seeds go just under the top.

Now the questions. Each time, work out two and three times the width.

```figure
(still (gd-ground 0 150 320 70))
(text 160 50 "packet first" 'body 'bold 'centre)
(if (>= (said) 1)
  (begin
    (text 160 90 "2 to 3 times as deep" 'body 'centre)
    (text 160 112 "as the seed is wide" 'body 'centre)))
(if (>= (said) 2) (gd-seed 160 180 9 6))
```
