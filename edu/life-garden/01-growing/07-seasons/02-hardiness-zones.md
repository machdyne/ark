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
