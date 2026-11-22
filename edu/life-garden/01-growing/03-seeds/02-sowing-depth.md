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
