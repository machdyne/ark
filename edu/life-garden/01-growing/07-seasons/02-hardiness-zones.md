# Hardiness zones

```lesson
(objective "Explain what a USDA hardiness zone measures and what it is for.")
(minutes 20)
(keywords "hardiness zone" "perennial" "annual (plant)")
```

You can choose plants that live through your winters.

Some plants live only 1 growing season. An **annual** sprouts, grows, makes seeds and dies, all in 1 year. Most vegetables are grown as annuals: you sow them again each year.

A **perennial** lives for many years. It may die back in winter, but it grows again from its roots in spring. Chives, rhubarb, asparagus, strawberries and fruit trees are perennials.

```check
(choice
  (ask "Chives come back in your garden every spring without being sown. What are they?")
  (right "A perennial")
  (wrong "An annual"
    "An annual lives just 1 growing season. Chives come back year after year, so they are a perennial.")
  (wrong "A weed"
    "Chives are an herb you planted on purpose. They come back each year because they are a perennial.")
  (hint "Does it live 1 year or many?"))
```

---

## Hardiness zones

A perennial must live through the coldest night of your winter. Gardeners in the United States use the USDA Plant Hardiness Zone Map to choose perennials that can.

A **hardiness zone** is an area where the coldest winter temperature is about the same. The map works it out from the coldest night of each winter, averaged over 30 years.

```sources
(source "USDA Agricultural Research Service, USDA Plant Hardiness Zone Map (2023)")
```

```check
(choice
  (ask "What does a hardiness zone tell you about a place?")
  (right "How cold its winters usually get, at their coldest")
  (wrong "How hot its summers get"
    "Zones are made from winter cold only. They say nothing about summer heat.")
  (wrong "Its last frost date"
    "Zones do not give frost dates. Two places in the same zone can have quite different frost dates.")
  (hint "The map is made from the coldest night of each winter."))
```

---

## Zone numbers

Each zone covers 10°F (about 5.6°C). Lower numbers have colder winters. Each zone is split into halves, a and b, of 5°F each.

```figure
(define zs '(4 5 6 7 8))
(for-range 0 5 (lambda (i)
  (rect (+ 20 (* i 56)) 90 56 40 (if (= (modulo i 2) 0) 'cool 'sky))
  (frame (+ 20 (* i 56)) 90 56 40 'ink 1)
  (gd-tag (+ 27 (* i 56)) 115 (string-append "zone " (fmt (list-ref zs i) 0)))))
(for-range 0 6 (lambda (i)
  (line (+ 20 (* i 56)) 130 (+ 20 (* i 56)) 138 'ink 1)
  (text (+ 20 (* i 56)) 152 (fmt (- (* i 10) 30) 0) 'small 'centre)))
(text 160 176 "coldest winter night, average (°F)" 'small 'centre)
(text 20 70 "colder" 'small)
(text 300 70 "warmer" 'small 'right)
(arrow 70 66 250 66 'ink 1)
(caption "Zones 4 to 8 on the 2023 USDA map")
```

```sources
(source "USDA Agricultural Research Service, USDA Plant Hardiness Zone Map (2023)")
```

```check
(number
  (ask "Zone 7 starts at 0°F. Each zone is 10°F wide. At what temperature, in °F, does zone 8 start?")
  (answer 10) (from "0 + 10") (unit "°F")
  (wrong-if -10 "Higher zone numbers are warmer, not colder. Zone 8 starts 10 degrees above zone 7.")
  (wrong-if 8 "8 is the zone number. Add 10 degrees to where zone 7 starts.")
  (hint "Find zone 8 in the figure. Read the number at its left edge."))
```

---

## Using your zone

Plant labels and catalogs often say "hardy to zone 5". That means it should live through winters in zone 5 and in warmer zones, with higher numbers.

Find your zone on the USDA map by your ZIP code. Other countries have their own maps.

```sources
(source "USDA Agricultural Research Service, USDA Plant Hardiness Zone Map (2023)")
```

```check
(choice
  (ask "A strawberry label says \"hardy to zone 4\". You live in zone 6. Should it live through your winters?")
  (right "Yes: zone 6 winters are warmer than zone 4" (true "6 > 4"))
  (wrong "No: you need exactly zone 4"
    "Hardy to zone 4 means zone 4 and anywhere warmer. Zone 6 is warmer.")
  (wrong "No: higher numbers are colder"
    "Higher numbers are warmer. Zone 6 winters are milder than zone 4.")
  (hint "Higher zone numbers have warmer winters."))
```

---

## Zones and annuals

Annuals die at the end of their season anyway. So for most vegetables, your frost dates matter more than your zone.

Your zone matters most for perennials: fruit trees, strawberries, asparagus, rhubarb and perennial herbs.

```check
(choice
  (ask "You plan to grow beans, lettuce and squash as annuals. Which helps you most to plan them?")
  (right "Your frost dates")
  (wrong "Your hardiness zone"
    "Zones tell which plants live through winter. Annual vegetables do not need to, so frost dates matter more.")
  (wrong "Neither: annuals grow any time"
    "Annuals still need the right season. Frost dates tell you when that is.")
  (hint "Do annuals need to live through winter?"))
```

---

## A worked example

```example
(example
  (problem "Ava lives in zone 5. A peach tree label says \"hardy to zone 6\". Should she expect it to live through her winters?")
  (step "Hardy to zone 6 means zone 6 and warmer zones.")
  (step "Zone 5 is colder than zone 6.")
  (step "So her coldest nights may kill it.")
  (answer "No: zone 5 is colder than the tree can stand."))
```

---

## Now you finish one

```check
(choice
  (ask "Ava finds a rhubarb label: \"hardy to zone 3\". Should it live through her zone 5 winters?")
  (right "Yes" (true "5 > 3"))
  (wrong "No"
    "Zone 5 is warmer than zone 3. Hardy to zone 3 means it can stand zone 3 and every warmer zone.")
  (hint "Is zone 5 warmer or colder than zone 3?"))
```

---

## Practice

```check
(text
  (ask "Type the word for a plant that lives for many years.")
  (accept "perennial") (accept "perennials") (accept "a perennial")
  (hint "It starts with p.")
  (hint "peren..."))
```

```check
(choice
  (ask "What is a hardiness zone made from?")
  (right "The average coldest winter temperature of a place")
  (wrong "The number of sunny days a year"
    "Sun does not decide zones. They come from the coldest winter temperatures.")
  (wrong "The kind of soil in a place"
    "Soil does not decide zones. They come from how cold the winters get.")
  (hint "Zones are about winter."))
```

A hardiness zone tells how cold a place's winters get, so you can choose perennials that survive them; for annual vegetables, frost dates matter more.

# Lecture

## Annuals

Some plants live for only one growing season. An annual sprouts, grows, makes seeds and dies, all in one year.

Most vegetables are grown as annuals. You sow them again each year.

```figure
(still
  (gd-ground 0 170 320 50)
  (line 40 60 280 60 'ink 1)
  (text 40 48 "spring" 'small)
  (text 280 48 "fall" 'small 'right))
(define st (if (= (said) 0) (modulo (floor (/ (seconds) 1.2)) 6) 5))
(define x (+ 60 (* 40 st)))
(circle x 60 4 'ink)
(if (<= st 4) (gd-sprout 160 170 10 st))
(if (= st 5) (text 160 120 "dies, seeds left" 'small 'centre))
(if (>= (said) 1) (text 160 206 "sow again next year" 'small 'bold 'centre))
```

---

## Perennials

A perennial lives for many years.

It may die back in winter. But it grows again from its roots in spring.

Chives, rhubarb, asparagus, strawberries and fruit trees are all perennials.

```figure
(still
  (gd-ground 0 150 320 70)
  (gd-ln 160 154 160 196 1.5)
  (gd-ln 160 166 140 190 1)
  (gd-ln 160 170 180 194 1))
(define w (and (>= (said) 1) (< (modulo (seconds) 4) 2)))
(if (not w)
  (begin
    (line 160 150 160 90 'ink 2)
    (gd-leaf 160 100 30 -1 'plant)
    (gd-leaf 160 120 30 1 'plant)))
(if (>= (said) 1) (text 250 70 (if w "winter" "spring") 'body 'bold 'centre))
(gd-tag 200 206 "roots live on")
(if (>= (said) 2) (text 70 70 "many years" 'small 'centre))
```

---

## The coldest night

A perennial must live through the coldest night of your winter. If it gets colder than the plant can stand, it dies.

So before you plant a perennial, ask: how cold does it get here?

In the United States, gardeners answer that with the USDA Plant Hardiness Zone Map.

```figure
(still
  (circle 70 70 16 'accent)
  (circle 80 64 14 'paper)
  (frame 154 50 12 120 'ink 1.5)
  (circle 160 180 11 'cool)
  (ring 160 180 11 'ink 1.5))
(rect 157 150 6 22 'cool)
(text 190 156 "coldest night" 'small)
(if (>= (said) 1) (text 190 90 "how cold here?" 'small 'bold))
(if (>= (said) 2) (text 160 214 "the zone map" 'body 'bold 'centre))
```

---

## What a zone is

A hardiness zone is an area where the coldest winter temperature is about the same.

The map works this out from the coldest night of each winter. It takes the average over 30 years.

So a zone tells you about winter cold, and only that. It says nothing about summer heat, or about frost dates.

```figure
(define (h i) (+ 40 (* 22 (sin (* 2.3 i)))))
(still
  (line 30 70 290 70 'ink 1.5)
  (for-range 0 30
    (lambda (i) (rect (+ 34 (* 8.4 i)) 70 6 (h i) 'cool)))
  (text 160 52 "coldest night, each winter" 'small 'centre))
(text 160 160 "longer bar: colder" 'small 'centre)
(if (>= (said) 1)
  (begin
    (line 30 110 290 110 'ink 2.5)
    (gd-tag 90 210 "30 years: average")))
(if (>= (said) 2) (text 160 186 "winter only" 'small 'bold 'centre))
```

---

## Zone numbers

Each zone covers ten degrees Fahrenheit. That is about five and a half degrees Celsius.

Lower numbers have colder winters. Higher numbers have warmer winters.

Each zone is split into two halves, called a and b. Each half is five degrees.

For example, zone 5 starts at minus 20 degrees Fahrenheit. Zone 6 starts ten degrees warmer, at minus 10.

```figure
(define zs '("4" "5" "6" "7" "8"))
(define ts '("-30" "-20" "-10" "0" "10" "20"))
(still
  (for-range 0 5 (lambda (i)
    (rect (+ 35 (* 50 i)) 90 50 40 (if (= (modulo i 2) 0) 'cool 'sky))
    (frame (+ 35 (* 50 i)) 90 50 40 'ink 1)
    (gd-tag (+ 55 (* 50 i)) 115 (list-ref zs i))))
  (for-range 0 6 (lambda (i)
    (line (+ 35 (* 50 i)) 130 (+ 35 (* 50 i)) 138 'ink 1)
    (text (+ 35 (* 50 i)) 152 (list-ref ts i) 'small 'centre)))
  (text 160 176 "degrees F, coldest night" 'small 'centre)
  (text 35 70 "zones" 'small))
(if (>= (said) 1)
  (begin
    (text 35 52 "colder" 'small)
    (text 285 52 "warmer" 'small 'right)
    (arrow 90 48 220 48 'ink 1)))
(if (>= (said) 2)
  (begin
    (line 110 90 110 102 'ink 2)
    (line 110 120 110 130 'ink 2)
    (text 97 84 "5a" 'small 'centre)
    (text 123 84 "5b" 'small 'centre)))
(if (>= (said) 3)
  (begin
    (frame 84 88 54 44 'ink 2.5)
    (frame 134 88 54 44 'ink 2.5)))
```

---

## Hardy to zone 5

Plant labels often say something like "hardy to zone 5".

That means it should live through the winters in zone 5. It should also live in every warmer zone, with a higher number.

In a colder zone, like zone 4, its coldest nights may kill it.

```figure
(define zs '("4" "5" "6" "7" "8"))
(still
  (for-range 0 5 (lambda (i)
    (frame (+ 35 (* 50 i)) 100 50 40 'ink 1)
    (text (+ 60 (* 50 i)) 126 (list-ref zs i) 'body 'centre))))
(text 160 60 "hardy to zone 5" 'body 'bold 'centre)
(if (>= (said) 1)
  (for-range 1 5 (lambda (i) (path (list (+ 50 (* 50 i)) 166 (+ 56 (* 50 i)) 172 (+ 70 (* 50 i)) 156) 'ink 2))))
(if (>= (said) 2)
  (begin
    (line 52 156 68 172 'bad 3)
    (line 68 156 52 172 'bad 3)))
```

---

## Ava's peach tree, slowly

Here is an example. Ava lives in zone 5. A peach tree label says "hardy to zone 6". Should she expect it to live through her winters?

Hardy to zone 6 means zone 6 and the warmer zones.

Zone 5 is colder than zone 6.

So her coldest nights may kill it. The answer is no.

```figure
(define zs '("4" "5" "6" "7" "8"))
(still
  (for-range 0 5 (lambda (i)
    (frame (+ 35 (* 50 i)) 100 50 40 'ink 1)
    (text (+ 60 (* 50 i)) 126 (list-ref zs i) 'body 'centre)))
  (text 110 180 "Ava" 'small 'bold 'centre)
  (arrow 110 166 110 146 'ink 1.5))
(if (>= (said) 1)
  (begin
    (rect 137 92 146 6 'good)
    (text 210 80 "tree is OK" 'small 'centre)))
(if (>= (said) 2) (text 110 70 "colder" 'small 'centre))
(if (>= (said) 3) (text 160 214 "may not live" 'body 'bold 'centre))
```

---

## Zones and annuals

Annuals die at the end of their season anyway. So for most vegetables, your frost dates matter more than your zone.

Your zone matters most for perennials. Think of fruit trees, strawberries, asparagus, rhubarb and perennial herbs.

To find your zone, look it up on the USDA map by your ZIP code. Other countries have their own maps.

```figure
(still
  (line 160 50 160 190 'ink 1)
  (text 85 60 "annuals" 'body 'bold 'centre)
  (text 235 60 "perennials" 'body 'bold 'centre))
(text 85 100 "frost dates" 'small 'centre)
(if (>= (said) 1) (text 235 100 "your zone" 'small 'centre))
(if (>= (said) 2) (text 160 214 "look it up by ZIP code" 'small 'centre))
```

---

## In short

An annual lives one season. A perennial lives for many years, and must live through your winters.

A hardiness zone tells how cold a place's winters get, at their coldest. Higher numbers are warmer.

"Hardy to zone 5" means zone 5 and warmer. For annual vegetables, frost dates matter more.

Now try the questions.

```figure
(text 160 60 "annual: 1 season" 'body 'centre)
(text 160 86 "perennial: many years" 'body 'centre)
(if (>= (said) 1) (text 160 130 "higher zone: warmer" 'body 'bold 'centre))
(if (>= (said) 2) (text 160 174 "hardy to 5: zone 5 and up" 'small 'centre))
```
