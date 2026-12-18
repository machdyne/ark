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

# Lecture

## One date

Seed packets rarely give a calendar date. That is because places differ. In some places, the frosts of spring end early. In others, they end late.

So packets count from the last frost date instead. That is the date when the last spring frost usually comes, where you live.

A packet might say: start indoors six weeks before the last frost. Or: sow outdoors two weeks before. Or: sow after the last frost, when the soil is warm.

So once you know your own last frost date, every packet tells you when.

```figure
(still
  (rect 90 40 140 170 'paper)
  (frame 90 40 140 170 'ink 2)
  (text 160 68 "SEEDS" 'body 'bold 'centre))
(if (= (said) 0) (text 160 130 "no date here" 'small 'centre))
(if (>= (said) 1) (text 160 100 "counts from" 'small 'centre))
(if (>= (said) 1) (text 160 118 "the last frost" 'small 'bold 'centre))
(if (>= (said) 2)
  (begin
    (text 104 150 "6 weeks before" 'small)
    (text 104 170 "2 weeks before" 'small)
    (text 104 190 "after" 'small)))
(if (>= (said) 3) (text 160 34 "your date: the key" 'small 'bold 'centre))
```

---

## Week 0

Here is a simple way to count. Call the week of your last frost date week 0.

Weeks before it count down: minus 1, minus 2, minus 3, and so on.

Weeks after it count up: 1, 2, 3.

```figure
(define (wk i) (+ 28 (* (+ i 7) 22)))
(still
  (for-range -7 5 (lambda (i)
    (frame (wk i) 100 22 22 'ink 1)
    (text (+ (wk i) 11) 116 (fmt i 0) 'small 'centre)))
  (frame (- (wk 0) 2) 98 26 26 'ink 2.5)
  (text (+ (wk 0) 11) 88 "last frost" 'small 'centre))
(if (>= (said) 1)
  (begin
    (arrow (wk 0) 150 (wk -7) 150 'ink 1.5)
    (text (wk -4) 170 "before" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (arrow (wk 1) 150 (+ (wk 4) 22) 150 'ink 1.5)
    (text (wk 3) 170 "after" 'small 'centre)))
```

---

## Three plans

Let's read three example packets.

Peas say: sow four weeks before the last frost. That is week minus 4.

Beans say: sow two weeks after. That is week 2.

Tomatoes say: sow indoors six weeks before. Then plant out one week after. That is week minus 6, and then week 1.

```figure
(define (wk i) (+ 28 (* (+ i 7) 22)))
(still
  (for-range -7 5 (lambda (i)
    (frame (wk i) 100 22 22 'ink 1)
    (text (+ (wk i) 11) 116 (fmt i 0) 'small 'centre)))
  (frame (- (wk 0) 2) 98 26 26 'ink 2.5)
  (text (+ (wk 0) 11) 88 "last frost" 'small 'centre))
(define (mark i role) (rect (+ (wk i) 2) 126 18 10 role) (frame (+ (wk i) 2) 126 18 10 'ink 1))
(if (= (said) 1) (begin (mark -4 'good) (text 160 180 "peas: week -4" 'body 'centre)))
(if (= (said) 2) (begin (mark 2 'good) (text 160 180 "beans: week 2" 'body 'centre)))
(if (= (said) 3)
  (begin
    (mark -6 'warm)
    (mark 1 'warm)
    (text 160 170 "tomatoes: indoors week -6," 'small 'centre)
    (text 160 190 "plant out week 1" 'small 'centre)))
```

---

## Dates from weeks

To turn weeks into dates, count seven days for each week.

Say your last frost date is May 10. A packet says sow two weeks after. Two weeks is 14 days.

May 10, plus 14 days, is May 24. That is your sowing day.

Watch out for one slip. One week is seven days, not one day.

```figure
(text 160 60 "1 week = 7 days" 'body 'bold 'centre)
(if (>= (said) 1)
  (begin
    (text 160 100 "last frost: May 10" 'body 'centre)
    (text 160 126 "2 weeks = 14 days" 'body 'centre)))
(if (>= (said) 2) (text 160 162 "10 + 14 = May 24" 'body 'bold 'centre))
(if (>= (said) 3) (text 160 204 "1 week is not 1 day" 'small 'centre))
```

---

## Counting back

Seeds you start indoors are sown before the last frost. So you count back.

If a packet says start indoors six weeks before, you sow in week minus 6.

Then remember hardening off. Plan about one to two weeks for it, before you plant out.

```figure
(define (wk i) (+ 28 (* (+ i 7) 22)))
(still
  (for-range -7 5 (lambda (i)
    (frame (wk i) 100 22 22 'ink 1)
    (text (+ (wk i) 11) 116 (fmt i 0) 'small 'centre)))
  (frame (- (wk 0) 2) 98 26 26 'ink 2.5)
  (text (+ (wk 0) 11) 88 "last frost" 'small 'centre))
(text 160 50 "count back" 'body 'bold 'centre)
(if (>= (said) 1)
  (begin
    (arrow (+ (wk 0) 11) 150 (+ (wk -6) 11) 150 'ink 1.5)
    (rect (+ (wk -6) 2) 126 18 10 'warm)
    (text (+ (wk -6) 11) 172 "sow" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (rect (+ (wk -1) 2) 190 40 10 'good)
    (frame (+ (wk -1) 2) 190 40 10 'ink 1)
    (text (+ (wk -1) 22) 214 "hardening off" 'small 'centre)))
```

---

## Cool and warm crops

Cool-season crops, like peas and lettuce, can go in before the last frost.

Warm-season crops, like beans, tomatoes and squash, go in after it.

But the last frost date is only the usual date, not a promise. Keep watching the forecast. If a late frost is coming, cover tender plants for the night, or wait to plant.

```figure
(define (wk i) (+ 28 (* (+ i 7) 22)))
(still
  (for-range -7 5 (lambda (i)
    (frame (wk i) 100 22 22 'ink 1)
    (text (+ (wk i) 11) 116 (fmt i 0) 'small 'centre)))
  (frame (- (wk 0) 2) 98 26 26 'ink 2.5)
  (text (+ (wk 0) 11) 88 "last frost" 'small 'centre))
(rect (wk -7) 130 (* 7 22) 12 'cool)
(text (wk -4) 162 "cool crops" 'small 'centre)
(if (>= (said) 1)
  (begin
    (rect (wk 1) 130 (* 4 22) 12 'warm)
    (text 248 162 "warm crops" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (path '(150 190 170 190) 'ink 1.5)
    (path '(160 180 160 200) 'ink 1.5)
    (path '(153 183 167 197) 'ink 1.5)
    (path '(167 183 153 197) 'ink 1.5)
    (text 160 54 "watch the forecast" 'small 'bold 'centre)))
```

---

## Lettuce and squash, slowly

Here is an example. A lettuce packet says sow outdoors three weeks before the last frost. A squash packet says sow one week after. How many weeks apart are the two sowings?

Lettuce is week minus 3. Squash is week 1.

From minus 3 up to week 0 is three weeks. From week 0 to week 1 is one more.

Three and one make four. The sowings are four weeks apart.

A common slip is to take one from three, and get two. But when one sowing is before week 0 and one is after, you add.

```figure
(define (wk i) (+ 28 (* (+ i 7) 22)))
(still
  (for-range -7 5 (lambda (i)
    (frame (wk i) 100 22 22 'ink 1)
    (text (+ (wk i) 11) 116 (fmt i 0) 'small 'centre)))
  (frame (- (wk 0) 2) 98 26 26 'ink 2.5)
  (text (+ (wk 0) 11) 72 "last frost" 'small 'centre))
(if (>= (said) 1)
  (begin
    (rect (+ (wk -3) 2) 126 18 10 'good)
    (rect (+ (wk 1) 2) 126 18 10 'warm)
    (text (+ (wk -3) 11) 152 "lettuce" 'small 'centre)
    (text (+ (wk 1) 11) 152 "squash" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (arc (+ (wk -2) 0) 100 11 0 180 'ink 1.5)
    (arc (+ (wk -1) 0) 100 11 0 180 'ink 1.5)
    (arc (+ (wk 0) 0) 100 11 0 180 'ink 1.5)
    (arc (+ (wk 1) 0) 100 11 0 180 'ink 1.5)))
(if (>= (said) 3) (text 160 190 "3 + 1 = 4 weeks" 'body 'bold 'centre))
(if (>= (said) 4) (text 160 214 "before and after: add" 'small 'centre))
```

---

## In short

Learn your last frost date. Call its week, week 0.

Packets count weeks before or after it. Count back for before, and count on for after. Each week is seven days.

Cool-season crops can go in before the last frost. Warm-season crops go in after.

Now try the questions.

```figure
(define (wk i) (+ 28 (* (+ i 7) 22)))
(still
  (for-range -7 5 (lambda (i)
    (frame (wk i) 100 22 22 'ink 1)
    (text (+ (wk i) 11) 116 (fmt i 0) 'small 'centre)))
  (frame (- (wk 0) 2) 98 26 26 'ink 2.5)
  (text (+ (wk 0) 11) 88 "last frost" 'small 'centre))
(if (>= (said) 1) (text 160 160 "before: back, after: on" 'small 'centre))
(if (>= (said) 1) (text 160 180 "1 week = 7 days" 'small 'centre))
(if (>= (said) 2) (text 160 210 "cool before, warm after" 'small 'bold 'centre))
```
