# Pests

```lesson
(objective "Find common pests and remove them by hand-picking or a jet of water.")
(minutes 20)
(keywords "pest" "aphid" "hand-picking")
```

You can find the animals eating your crops and get rid of them without poisons.

A **pest** is an animal that harms crops. Some insects, slugs and snails, birds and rabbits can all be pests.

Most insects in a garden are not pests. Many do no harm, and some help.

```check
(choice
  (ask "You see an insect on your beans. Is it a pest?")
  (right "Not always: only if it harms the crops")
  (wrong "Yes: every insect in a garden is a pest"
    "Most garden insects do no harm, and some, like bees, help. A pest is one that harms the crops.")
  (wrong "No: insects never harm plants"
    "Some insects do harm plants, by chewing leaves or sucking their juice. Those are pests.")
  (hint "What makes an animal a pest?"))
```

---

## Look closely

Walk round your garden often and look closely, under the leaves too. Signs of pests:

- holes chewed in leaves;
- leaves that curl, or feel sticky;
- slimy silver trails: slugs or snails;
- the pests themselves.

Slugs and snails feed mostly at night or in wet weather. Look for them in the evening with a flashlight.

```check
(choice
  (ask "Something chews holes in your lettuce at night. In the morning there are slimy silver trails. What is the likely pest?")
  (right "Slugs or snails")
  (wrong "Bees"
    "Bees visit flowers for food. They do not chew leaves or leave slimy trails.")
  (wrong "Birds"
    "Birds feed by day and leave no slime. Slimy silver trails are left by slugs and snails.")
  (hint "Which animals leave slimy trails?"))
```

---

## Aphids

An **aphid** is a tiny, soft insect, smaller than a grain of rice. Aphids live in crowds on new shoots and under leaves. They suck the plant's juice.

Leaves with many aphids can curl and feel sticky. Aphids may be green, black, gray or other colors.

```sources
(source "University of Minnesota Extension, yard and garden insects: aphids")
```

```check
(choice
  (ask "Where should you look for aphids?")
  (right "On new shoots and under the leaves")
  (wrong "Deep in the soil"
    "Aphids feed on the plant's juice above the ground. Look on new shoots and under leaves.")
  (wrong "Only on the flowers"
    "They can be on flowers, but most crowd on new shoots and under leaves.")
  (hint "They suck juice from tender parts of the plant."))
```

---

## Hand-picking

**Hand-picking** means removing pests from plants by hand. It works for big pests you can see: caterpillars, beetles, slugs and snails.

Pick them off and drop them into a container with a lid. Then take them well away from the garden.

```note
(note "Some caterpillars have hairs that sting. Wear gloves, or use a stick or a leaf to move them.")
```

For aphids, a strong jet of water from a hose knocks them off. Many cannot find their way back.

```sources
(source "University of Minnesota Extension, yard and garden insects: aphids")
```

```check
(choice
  (ask "Your kale has crowds of aphids under its leaves. What can you do, without poisons?")
  (right "Knock them off with a strong jet of water")
  (wrong "Pick off each one with your fingers"
    "Aphids are tiny and come in crowds, so picking them one by one would take for ever. A jet of water works better.")
  (wrong "Nothing: aphids cannot be removed"
    "A strong jet of water knocks many aphids off, and many never get back on.")
  (hint "They are tiny and many. What can wash lots off at once?"))
```

---

## A worked example

```example
(example
  (problem "Big green caterpillars are eating the leaves of your tomato plants. What can you do, without poisons?")
  (step "Caterpillars are big enough to see and pick off.")
  (step "Put on gloves, in case they sting.")
  (step "Pick them off into a container and take them away from the garden.")
  (answer "Hand-pick them, wearing gloves."))
```

---

## Now you finish one

```check
(number
  (ask "You hand-pick 4 beetles from your beans each evening for 5 evenings. How many beetles is that in all?")
  (answer 20) (from "4 * 5") (unit "beetles")
  (wrong-if 9 "That adds 4 and 5. It is 4 beetles each evening, 5 times: 4 times 5.")
  (hint "5 evenings of 4 beetles."))
```

---

## Practice

```check
(text
  (ask "Type the word for an animal that harms crops.")
  (accept "pest") (accept "pests")
  (hint "It has 4 letters.")
  (hint "p..t"))
```

```check
(choice
  (ask "Which pest is best removed by hand-picking?")
  (right "A big caterpillar")
  (wrong "Hundreds of aphids"
    "Aphids are tiny and many. A jet of water works better than picking each one.")
  (wrong "A deer"
    "A deer is far too big to pick up. Fences keep out big animals.")
  (hint "Hand-picking suits pests that are big enough to see and few enough to pick."))
```

Look closely and often; hand-pick big pests, and knock aphids off with a jet of water.

# Lecture

## What is a pest?

A pest is an animal that harms crops.

Some insects can be pests, like a caterpillar that chews leaves. Slugs
and snails can be pests too.

Birds and rabbits can be pests as well, when they eat your crops.

```figure
(still
  (gd-leaf 50 150 220 1 'plant)
  (circle 100 130 7 'paper) (ring 100 130 7 'ink 1)
  (circle 150 92 6 'paper) (ring 150 92 6 'ink 1)
  (circle 232 98 5 'paper) (ring 232 98 5 'ink 1))
(if (= (said) 0) (text 160 200 "something chews the leaves" 'small 'centre))
(if (>= (said) 1)
  (begin
    (for-range 0 5
      (lambda (i)
        (circle (+ 112 (* 9 i)) 118 6 'good)
        (ring (+ 112 (* 9 i)) 118 6 'ink 1)))
    (circle 157 116 6 'ink)
    (gd-oval 212 132 24 9 'ink)
    (gd-oval 212 132 21 6 'grey)
    (line 232 126 238 116 'ink 1)
    (line 228 126 230 116 'ink 1)
    (text 80 196 "insects" 'small 'centre)
    (text 230 196 "slugs, snails" 'small 'centre)))
(if (>= (said) 2) (text 160 214 "birds, rabbits" 'small 'centre))
```

---

## Most insects are not pests

But be careful. Most insects in a garden are not pests.

Many do no harm at all. And some help, like bees.

So an insect is a pest only if it harms your crops.

```figure
(still
  (line 110 172 110 120 'ink 2)
  (for-each (lambda (a) (circle (+ 110 (car a)) (+ 110 (cadr a)) 7 'paper) (ring (+ 110 (car a)) (+ 110 (cadr a)) 7 'ink 1))
    '((0 -12) (12 0) (0 12) (-12 0)))
  (circle 110 110 6 'accent)
  (text 160 40 "most insects: no harm" 'small 'centre))
(define a (* 1.5 (seconds)))
(if (>= (said) 1)
  (let ((bx (+ 110 (* 34 (cos a)))) (by (+ 100 (* 20 (sin a)))))
    (ring (- bx 2) (- by 8) 4 'ink 1)
    (gd-oval bx by 8 5 'accent)
    (line bx (- by 5) bx (+ by 5) 'ink 1.5)
    (text 110 190 "bee: a helper" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (gd-leaf 200 150 80 1 'plant)
    (circle 240 136 5 'paper) (ring 240 136 5 'ink 1)
    (for-range 0 4 (lambda (i) (circle (+ 214 (* 8 i)) 142 5 'good) (ring (+ 214 (* 8 i)) 142 5 'ink 1)))
    (text 230 190 "pest: harms crops" 'small 'centre)))
```

---

## Look closely

To find pests, walk round your garden often, and look closely. Look
under the leaves too.

Look for holes chewed in leaves.

Look for leaves that curl, or feel sticky.

Look for slimy silver trails. Those are left by slugs or snails.

And look for the pests themselves.

```figure
(still (gd-leaf 120 180 170 1 'plant))
(define t (seconds))
(if (= (said) 0)
  (let ((x (+ 200 (* 50 (sin t)))))
    (ring x 140 18 'ink 2)
    (line (+ x 13) 153 (+ x 26) 166 'ink 3)))
(if (>= (said) 1)
  (begin
    (text 24 60 "holes" 'small)
    (circle 170 150 6 'paper) (ring 170 150 6 'ink 1)
    (circle 224 140 5 'paper) (ring 224 140 5 'ink 1)))
(if (>= (said) 2) (text 24 90 "curled, sticky" 'small))
(if (>= (said) 3)
  (begin
    (text 24 120 "silver trails" 'small)
    (path '(150 172 170 164 190 170 210 160 236 162 256 150) 'paper 3)))
(if (>= (said) 4)
  (begin
    (text 24 150 "the pests" 'small 'bold)
    (for-each (lambda (p) (gd-oval (car p) (cadr p) 3 2 'ink))
      '((200 126) (208 130) (214 124) (246 132) (252 128)))))
```

---

## After dark

Slugs and snails feed mostly at night, or in wet weather.

So go out in the evening with a flashlight. That is when you can catch
them eating.

In the morning they hide. But their silver trails show where they went.

```figure
(still
  (gd-ground 0 160 320 60)
  (circle 260 50 14 'accent)
  (circle 268 46 13 'paper)
  (text 150 40 "night, or wet weather" 'small 'centre))
(define x (+ 140 (* 30 (/ (modulo (seconds) 12) 12))))
(if (>= (said) 1)
  (begin
    (poly (list 64 100 64 112 (+ x 40) 158 (- x 30) 158) 'accent)
    (rect 30 98 34 16 'ink)
    (text 30 88 "flashlight" 'small)))
(line 100 157 x 157 'paper 3)
(line 100 157 x 157 'grey 1)
(if (< (said) 2)
  (begin
    (gd-oval x 150 24 8 'ink)
    (gd-oval x 150 21 5 'grey)
    (line (+ x 18) 144 (+ x 24) 134 'ink 1)
    (line (+ x 14) 144 (+ x 16) 134 'ink 1)))
(if (>= (said) 2) (gd-tag 120 200 "silver trail"))
```

---

## Aphids

One pest is very small. An aphid is a tiny, soft insect, smaller than a
grain of rice.

Aphids live in crowds, on new shoots and under the leaves. They suck
the plant's juice.

Leaves with many aphids can curl, and feel sticky.

Aphids may be green, black, gray, or other colors. So look for the
crowd, not for one color.

```figure
(still
  (text 24 56 "aphid, drawn big" 'small)
  (for-range 0 3 (lambda (i)
    (line (+ 66 (* 14 i)) 112 (+ 60 (* 14 i)) 126 'ink 1.5)))
  (line 106 90 120 74 'ink 1)
  (line 110 92 126 82 'ink 1)
  (gd-oval 80 100 28 16 'grey)
  (circle 108 94 8 'grey)
  (gd-oval 60 170 16 6 'ink)
  (gd-oval 60 170 14 4 'paper)
  (gd-oval 110 170 4 2.5 'ink)
  (text 60 196 "rice" 'small 'centre)
  (text 110 196 "aphid" 'small 'centre)
  (line 230 200 230 70 'ink 2)
  (gd-leaf 230 130 40 -1 'plant)
  (gd-leaf 230 130 40 1 'plant)
  (gd-leaf 230 82 16 -1 'plant)
  (gd-leaf 230 82 16 1 'plant))
(if (>= (said) 1)
  (for-each (lambda (p) (gd-oval (car p) (cadr p) 3 2 'ink))
    '((230 74) (227 84) (233 92) (229 100) (232 108) (227 116)
      (210 134) (218 136) (246 136) (252 132) (238 140))))
(if (>= (said) 2) (text 230 214 "curled, sticky" 'small 'centre))
(if (>= (said) 3) (text 230 44 "many colors" 'small 'centre))
```

---

## Hand-picking

Now, how do you get rid of pests, without poisons?

For big pests you can see, use hand-picking. That means removing them
by hand. It works for caterpillars, beetles, slugs and snails.

Pick them off, and drop them into a container with a lid.

Then take them well away from the garden.

```figure
(still
  (gd-leaf 20 170 140 1 'plant)
  (frame 220 130 60 60 'ink 2)
  (rect 216 122 68 8 'ink))
(define f (if (= (said) 2) (min 1 (/ (modulo (seconds) 5) 3)) (if (>= (said) 3) 1 0)))
(define cx (lerp 60 226 f))
(define cy (lerp 148 168 f))
(for-range 0 5
  (lambda (i)
    (circle (+ cx (* 9 i)) cy 6 'good)
    (ring (+ cx (* 9 i)) cy 6 'ink 1)))
(circle (+ cx 45) (- cy 2) 6 'ink)
(if (>= (said) 1) (text 120 40 "big pests you can see" 'small 'centre))
(if (>= (said) 2) (text 250 212 "lid on" 'small 'centre))
(if (>= (said) 3)
  (begin
    (arrow 250 112 250 72 'ink 1.5)
    (text 250 62 "well away" 'small 'centre)))
```

---

## Take care

Take care. Some caterpillars have hairs that sting.

So wear gloves. Or move them with a stick, or with a leaf.

When you are done, wash your hands.

```figure
(still
  (for-range 0 6
    (lambda (i)
      (let ((x (+ 124 (* 12 i))))
        (line x 84 (- x 3) 72 'ink 1)
        (line x 84 (+ x 3) 72 'ink 1)
        (circle x 90 8 'good)
        (ring x 90 8 'ink 1))))
  (circle 198 88 8 'ink)
  (text 160 126 "some hairs sting" 'small 'centre))
(if (>= (said) 1)
  (begin
    (rect 50 150 40 36 'cool)
    (frame 50 150 40 36 'ink 1)
    (for-range 0 4 (lambda (i) (rect (+ 51 (* 10 i)) 128 8 22 'cool) (frame (+ 51 (* 10 i)) 128 8 22 'ink 1)))
    (text 70 210 "gloves" 'small 'centre)
    (line 220 190 280 140 'ink 4)
    (text 250 210 "a stick" 'small 'centre)))
(if (>= (said) 2) (text 160 40 "then wash your hands" 'small 'bold 'centre))
```

---

## A jet of water

Aphids are different. They are tiny, and they come in crowds.

Picking them off one by one would take forever.

Instead, use a strong jet of water from a hose. It knocks them off.

Many aphids cannot find their way back onto the plant.

```figure
(still
  (gd-ground 0 206 320 14)
  (line 200 206 200 70 'ink 2)
  (gd-leaf 200 130 40 -1 'plant)
  (gd-leaf 200 130 40 1 'plant)
  (gd-leaf 200 82 16 -1 'plant)
  (gd-leaf 200 82 16 1 'plant))
(define bugs '((200 74) (197 84) (203 92) (199 100) (202 108) (197 116) (180 134) (188 136) (216 136) (222 132)))
(define t (seconds))
(if (< (said) 2)
  (for-each (lambda (p) (gd-oval (car p) (cadr p) 3 2 'ink)) bugs))
(if (= (said) 1) (text 100 40 "one by one? too slow" 'small 'centre))
(if (= (said) 2)
  (begin
    (rect 30 112 40 12 'ink)
    (line 70 118 186 100 'cool 3)
    (for-range 0 10
      (lambda (i)
        (let ((p (list-ref bugs i)))
          (gd-oval (+ (car p) 10) (+ (cadr p) (modulo (+ (* 50 t) (* 13 i)) (- 200 (cadr p)))) 3 2 'ink))))))
(if (>= (said) 3)
  (begin
    (for-range 0 6 (lambda (i) (gd-oval (+ 214 (* 12 i)) 202 3 2 'ink)))
    (text 100 40 "many do not get back" 'small 'centre)))
```

---

## Big caterpillars, slowly

Here is an example. Big green caterpillars are eating your tomato
leaves. What can you do?

They are big enough to see, so you can hand-pick them.

First, put on gloves, in case they sting.

Then pick them off into a container, and take them well away from the
garden.

```figure
(still
  (for-range 0 6
    (lambda (i)
      (circle (+ 190 (* 12 i)) 190 8 'good)
      (ring (+ 190 (* 12 i)) 190 8 'ink 1)))
  (circle 262 188 8 'ink))
(text 30 60 "eating tomato leaves" 'small)
(if (>= (said) 1) (text 30 90 "big: hand-pick" 'small 'bold))
(if (>= (said) 2) (text 30 120 "gloves on" 'small))
(if (>= (said) 3) (text 30 150 "into a container, away" 'small))
```

---

## In short

A pest is an animal that harms crops. Most insects are not pests.

Look closely and often, under the leaves too. Look in the evening for
slugs and snails.

Hand-pick big pests. Knock aphids off with a jet of water.

```figure
(still (text 160 60 "pest: harms crops" 'body 'bold 'centre))
(if (>= (said) 1) (text 160 100 "look closely, often" 'small 'centre))
(if (>= (said) 2)
  (begin
    (text 160 140 "big pests: hand-pick" 'small 'centre)
    (text 160 164 "aphids: a jet of water" 'small 'centre)))
```
