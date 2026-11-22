# Orion

```lesson
(objective "Find Orion and its belt, and follow the belt to Sirius.")
(minutes 20)
(keywords "Orion" "Betelgeuse" "Rigel" "Orion's Belt" "Sirius")
```

**Orion**, the Hunter, is one of the easiest constellations to find. It
is a big box of 4 bright stars with 3 stars in a row across the middle.
You can see it from almost everywhere on Earth, on evenings from about
December to March.

Two of its stars are very bright. **Betelgeuse** marks a shoulder. It
looks orange-red. **Rigel** marks a foot. It looks blue-white.

```figure
(define south (= 1 (choice 'view '("from the north" "from the south") "Seen")))
(define (f p) (if south (list (- 320 (car p)) (- 236 (cadr p))) p))
(define pts (map (lambda (st) (f (sk-xy st 6.0 -3 160 118 6))) sk-orion))
(sk-draw sk-orion sk-orion-l pts)
(define (at i) (list-ref pts i))
(text (- (car (at 0)) 10) (+ (cadr (at 0)) 4) "Betelgeuse" 'small 'right)
(text (+ (car (at 6)) 10) (+ (cadr (at 6)) 4) "Rigel" 'small)
(text (+ (car (at 2)) (if south -14 14)) (+ (cadr (at 2)) 4) "belt" 'small (if south 'right 'left))
(caption (if south "Seen from the south, Orion looks upside down." "Orion, seen from the north."))
```

```sources
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, Yale University Observatory, 1991): positions, brightness and colours of the stars drawn")
```

```check
(choice
  (ask "Which bright star of Orion looks orange-red?")
  (right "Betelgeuse")
  (wrong "Rigel"
    "Rigel looks blue-white. The orange-red one is Betelgeuse, at the shoulder.")
  (hint "It marks a shoulder."))
```

---

## The belt

Across the middle of Orion are 3 stars of about the same brightness, in
a short straight line. They are **Orion's Belt**. Few other places in
the sky have 3 bright stars in a row like this, so the belt is a good
first thing to look for.

From south of the equator, Orion looks upside down: Rigel is at the top
and Betelgeuse at the bottom. Use the buttons to see both views.

```check
(number
  (ask "How many stars make Orion's Belt?")
  (answer 3)
  (wrong-if 4 "4 bright stars make the box round Orion. The belt is the row of 3 across the middle.")
  (hint "They are in a short straight row."))
```

---

## Follow the belt to Sirius

Seen from the north, follow the belt's line down to the left, about 2
fists on. You reach **Sirius**, the brightest star in the night sky.

```figure
(define pts (map (lambda (st) (sk-xy st 6.0 -3 160 118 6)) sk-orion))
(define si (sk-xy (car sk-sirius) 6.0 -3 160 118 6))
(define a (list-ref pts 2))
(line (car a) (cadr a) (car si) (cadr si) 'cool 1)
(sk-draw sk-orion sk-orion-l pts)
(sk-star (car si) (cadr si) -1.5)
(text (- (car si) 10) (+ (cadr si) 4) "Sirius" 'small 'right 'bold)
(text (+ (car (list-ref pts 6)) 10) (+ (cadr (list-ref pts 6)) 4) "Rigel" 'small)
(text (- (car (list-ref pts 0)) 10) (+ (cadr (list-ref pts 0)) 4) "Betelgeuse" 'small 'right)
(caption "Seen from the north: the belt points to Sirius.")
```

```check
(choice
  (ask "Seen from the north, which way does Orion's Belt point to find Sirius?")
  (right "Down and to the left, about 2 fists")
  (wrong "Up and to the right"
    "That way the belt leads away from Sirius. Sirius is down and to the left of the belt.")
  (wrong "Straight up, through Betelgeuse"
    "Sirius is not along Orion's body. Follow the belt's own line, down to the left.")
  (hint "Look at the line in the picture."))
```

---

## Working it out

Sirius is brighter than any other star you can see at night.

```example
(example
  (problem "It is a January evening in the north. A very bright star is low in the southeast. Is it Sirius?")
  (step "Find Orion's Belt: 3 stars in a row.")
  (step "Follow the belt down to the left, about 2 fists.")
  (step (choice (ask "The line reaches the bright star. Is it Sirius?")
    (right "Yes")
    (wrong "No" "The belt points to Sirius, the brightest star in the night sky. A very bright star on that line is Sirius.")))
  (answer "Yes: the belt points to it, so it is Sirius."))
```

```check
(choice
  (ask "A friend says Orion can only be seen from the northern half of Earth. Is that right?")
  (right "No: it can be seen from almost everywhere, upside down in the south")
  (wrong "Yes: southern stargazers never see it"
    "Orion's Belt is almost straight overhead from Earth's equator. So people north and south of the equator both see Orion, upside down in the south.")
  (hint "Think of the two views in the first picture."))
```

---

## Practice

```check
(text
  (ask "What is the name of the brightest star in the night sky?")
  (accept "Sirius")
  (wrong-if "Polaris" "Polaris is famous for staying still, not for being bright. The brightest star in the night sky is Sirius.")
  (hint "Orion's Belt points to it.")
  (hint "It starts with S."))
```

```check
(choice
  (ask "Seen from the north, which star is at the bottom right of Orion?")
  (right "Rigel")
  (wrong "Betelgeuse"
    "Betelgeuse is at the top left, a shoulder. Rigel, a foot, is at the bottom right.")
  (wrong "Sirius"
    "Sirius is not in Orion. It is outside the box, down to the left of the belt.")
  (hint "The blue-white star marks a foot."))
```

So: find Orion by its belt of 3 stars, and follow the belt to Sirius.
