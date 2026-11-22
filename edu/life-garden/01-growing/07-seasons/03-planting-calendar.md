# A planting calendar

```lesson
(objective "Plan when to sow and plant each crop by counting weeks from the last frost date.")
(minutes 25)
```

You can plan your garden's year from one date: your last frost date.

Seed packets rarely give a calendar date, because places differ. They count from the last frost date instead. For example:

- "Start indoors 6 weeks before the last frost."
- "Sow outdoors 2 weeks before the last frost."
- "Sow after the last frost, when the soil is warm."

So once you know your last frost date, every packet tells you when.

```check
(choice
  (ask "Why do seed packets count from the last frost date, not give a calendar date?")
  (right "Frost dates differ from place to place")
  (wrong "Seeds cannot read calendars"
    "Seeds do not read anything. The packet counts from the frost date because that date is different in each place.")
  (wrong "The calendar date is a secret"
    "It is not a secret. One calendar date cannot fit every place, because frost dates differ.")
  (hint "Is the last frost date the same everywhere?"))
```

---

## Counting weeks

Call the week of your last frost date week 0. Weeks before it count down, and weeks after it count up. Choose a crop to see its plan, from example packets.

```figure
(define c (choice 'crop '("peas" "tomatoes" "beans") "Crop"))
(define (wk i) (+ 16 (* (+ i 8) 22)))
(for-range -8 5 (lambda (i)
  (frame (wk i) 100 22 22 'ink 1)
  (text (+ (wk i) 11) 115 (fmt i 0) 'tiny 'centre)))
(frame (- (wk 0) 2) 98 26 26 'ink 2)
(text (+ (wk 0) 11) 92 "last frost" 'small 'centre)
(define (mark i words)
  (rect (+ (wk i) 2) 126 18 10 'good)
  (arrow (+ (wk i) 11) 170 (+ (wk i) 11) 140 'ink 1.5)
  (text (+ (wk i) 11) 184 words 'small 'centre))
(cond ((= c 0) (mark -4 "sow outdoors"))
      ((= c 1) (begin (mark -6 "sow indoors") (mark 1 "plant out")))
      (else (mark 2 "sow outdoors")))
(text 16 40 (list-ref '("Peas: sow 4 weeks before." "Tomatoes: indoors 6 weeks before," "Beans: sow 2 weeks after.") c) 'body)
(if (= c 1) (text 16 60 "plant out 1 week after." 'body))
(caption "Weeks before and after the last frost")
```

```check
(number
  (ask "For tomatoes, how many weeks pass from sowing indoors to planting out?")
  (answer 7) (from "6 + 1") (unit "weeks")
  (wrong-if 5 "That takes 1 from 6. But planting out is after week 0: 6 weeks up to it, and 1 more.")
  (wrong-if 6 "6 weeks gets you to the last frost. Planting out is 1 week after that.")
  (hint "Choose tomatoes. Count the boxes from the first mark to the second.")
  (hint "6 weeks to week 0, then 1 more."))
```

---

## Dates from weeks

To turn weeks into dates, count 7 days for each week.

```check
(number
  (ask "Your last frost date is May 20. A packet says sow 1 week after the last frost. On what day of May do you sow?")
  (answer 27) (from "20 + 7")
  (wrong-if 21 "1 week is 7 days, not 1 day. May 20 plus 7 days is May 27.")
  (hint "1 week is 7 days."))
```

---

## Work backwards for indoor seeds

Seeds you start indoors are sown before the last frost. Count back from the last frost date.

Then add time for hardening off, about 1 to 2 weeks, before planting out.

```check
(choice
  (ask "A packet says \"start indoors 8 weeks before the last frost\". Your last frost date is in week 0. In which week do you sow?")
  (right "Week -8, 8 weeks before" (true "0 - 8 = -8"))
  (wrong "Week 8, 8 weeks after"
    "Before the last frost means counting back. 8 weeks after would be far too late to start indoors.")
  (wrong "Week 0"
    "Week 0 is the last frost. Count back 8 weeks to sow.")
  (hint "Before means count back."))
```

---

## Cool and warm crops

Cool-season crops can go in before the last frost. Warm-season crops go in after it.

Keep watching the forecast. If a late frost is coming, cover tender plants for the night or wait to plant.

```check
(choice
  (ask "Which crop would a packet tell you to sow before the last frost?")
  (right "Peas")
  (wrong "Beans"
    "Beans are a warm-season crop. Frost kills them, so they go in after the last frost.")
  (wrong "Squash"
    "Squash is a warm-season crop and goes in after the last frost.")
  (hint "Which is a cool-season crop?"))
```

---

## A worked example

```example
(example
  (problem "Your last frost date is in week 0. A lettuce packet says sow outdoors 3 weeks before the last frost. A squash packet says sow 1 week after. How many weeks apart are the 2 sowings?")
  (step "Lettuce: week -3.")
  (step "Squash: week 1.")
  (step "From week -3 to week 0 is 3 weeks, and to week 1 is 1 more: 4 weeks.")
  (answer "4 weeks apart."))
```

---

## Now you finish one

```check
(number
  (ask "A pea packet says sow 4 weeks before the last frost. A bean packet says sow 2 weeks after. How many weeks apart are the 2 sowings?")
  (answer 6) (from "4 + 2") (unit "weeks")
  (wrong-if 2 "That takes 2 from 4. But one sowing is before week 0 and one after: add them.")
  (hint "Peas: week -4. Beans: week 2.")
  (hint "4 weeks up to week 0, then 2 more."))
```

---

## Practice

```check
(number
  (ask "Your last frost date is April 25. A packet says sow 2 weeks before. On what day of April do you sow?")
  (answer 11) (from "25 - 14")
  (wrong-if 23 "2 weeks is 14 days, not 2. Count back 14 days from April 25.")
  (hint "2 weeks is 14 days.")
  (hint "25 - 14"))
```

```check
(choice
  (ask "What do you need to know before you can use \"weeks before the last frost\" on a packet?")
  (right "Your own last frost date")
  (wrong "Your hardiness zone"
    "Your zone is about winter cold for perennials. Packets count from your last frost date.")
  (wrong "Nothing: every place uses the same week"
    "Last frost dates differ from place to place. You need your own.")
  (hint "The packet counts from a date. Which one?"))
```

Learn your last frost date, and every seed packet tells you when to sow, by counting weeks before or after it.
