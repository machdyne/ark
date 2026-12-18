# How far apart?

```lesson
(objective "Choose gaps between reviews that suit how long you need to remember.")
(minutes 15)
```

How far apart should your study sessions be? It depends on how long you
need to remember.

The 2006 review of spacing experiments also looked at the gaps between
sessions. When the final test came later, longer gaps tended to work
better. When the test came soon, shorter gaps did.

So a rough guide is:

- for a test next week, gaps of a day or two;
- for things you need all year, gaps that grow to weeks.

```sources
(source "Cepeda, Pashler, Vul, Wixted and Rohrer, Distributed Practice in Verbal Recall Tasks, Psychological Bulletin 132(3), 2006")
```

```check
(choice
  (ask "Eva has a quiz in 4 days. Raj wants to remember his times tables for years. Who should use longer gaps?")
  (right "Raj, because he needs to remember for longer")
  (wrong "Eva, because her quiz is sooner"
    "With only 4 days, Eva has no room for long gaps. Longer gaps suit remembering for longer, like Raj.")
  (wrong "Both should use the same gaps"
    "The research found that the best gaps depend on how long you need to remember.")
  (hint "Match the gap to how far away the day is when you need it."))
```

---

## Gaps that grow

learn spreads review out with gaps that grow: 1, 3, 7, 16 and 35 days.
A question you miss comes back after 1 day. Each time you get it
right the first time, without a hint, it moves on to the next, longer
gap.

Gaps that grow keep reviews few once you know something well, and
frequent while you are still learning it.

Move the slider to see the days a missed question comes back, if you
get it right every time it comes back.

```figure
(define n (slider 'reviews 1 5 1 "Times back" 1))
(define days '(1 3 7 16 35))
(define (sum-to k) (if (= k 0) 0 (+ (list-ref days (- k 1)) (sum-to (- k 1)))))
(define x0 20)
(define (dx d) (+ x0 (* 280 (/ d 62))))
(line x0 120 300 120 'ink 1.5)
(ring x0 120 4 'ink 1.5)
(text x0 100 "0" 'small 'centre)
(text 160 70 "open circle: the day you missed it" 'small 'centre)
(text 160 180 "days after you missed it" 'small 'centre)
(for-range 1 (+ n 1)
  (lambda (k)
    (dot (dx (sum-to k)) 120 'ink)
    (text (dx (sum-to k)) (if (odd? k) 145 100) (number->string (sum-to k)) 'small 'centre)))
(caption (string-append "Back on day " (number->string (sum-to n)) ", after a gap of " (number->string (list-ref days (- n 1))) (if (= n 1) " day" " days")))
```

```check
(number
  (ask "You miss a question on day 0. It comes back on day 1, and you get it right. It comes back 3 days later, and you get it right again. The next gap is 7 days. On which day does it come back?")
  (answer 11) (from "1 + 3 + 7")
  (wrong-if 7 "7 is the gap, not the day. Add the gaps: day 1, then 3 days later, then 7 days after that.")
  (wrong-if 10 "Count every gap from day 0: 1, then 3, then 7.")
  (hint "Add up the gaps from day 0.")
  (hint "1 + 3 + 7."))
```

---

## Not too long

A gap can be too long. If you have forgotten nearly everything by the
time you come back, you are starting over.

A good gap is long enough that recalling takes some effort, but short
enough that you can still get most of it back.

```example
(example
  (problem "You have a spelling test in 7 days, with 20 words.")
  (step "Day 1: learn the words and test yourself until you get each one right once.")
  (step "Day 2: test yourself again. Practice the ones you missed.")
  (step "Day 4: test again, the same way.")
  (step "Day 6: one last self-test, then a good night's sleep.")
  (answer "4 short sessions, with gaps of 1, 2 and 2 days, all before the test on day 7."))
```

```check
(choice
  (ask "Lena studies a list once, then not again for 3 months. Why is that gap too long for her?")
  (right "By then she will have forgotten most of it and must start over")
  (wrong "It is not too long: longer gaps are always better"
    "Longer gaps help only up to a point. If almost nothing is left, there is nothing to recall.")
  (wrong "Gaps should always be exactly 1 day"
    "There is no one right gap. It depends on how long she needs to remember, but 3 months after one session is too long.")
  (hint "What is left of a memory after 3 months with no review?"))
```

---

## Practice

```check
(choice
  (ask "Which plan suits a test in 2 weeks best?")
  (right "Short sessions every 2 or 3 days")
  (wrong "One long session the day before"
    "That is cramming: all massed, and it fades fast.")
  (wrong "One session today, then nothing until the test"
    "With one session and a 2-week gap, most of it will have faded. Add reviews in between.")
  (hint "Look for gaps of a few days."))
```

```check
(choice
  (ask "Why does learn make the gaps grow when you keep getting a question right?")
  (right "You know it better each time, so it can wait longer before it fades")
  (wrong "To make the questions harder"
    "The question stays the same. The gap grows because the memory is getting stronger.")
  (wrong "So you never see the question again"
    "It keeps coming back, just less often. The longest gap is 35 days.")
  (hint "What happens to the forgetting curve after each review?"))
```

---

## This week

Choose something you need to remember for a long time, like times
tables or new words. Review it on days 1, 2, 4 and 8 from today.

So: match your gaps to how long you need to remember, and let them grow
as you learn.

# Lecture

## How far apart?

You know now that spreading your study out works better than doing it
all at once. But how far apart should the sessions be?

A day? A week? A month?

The answer depends on one thing: how long you need to remember.

```figure
(still
  (st-days 40 70 10 '(0 1 3) "a quiz this week")
  (st-days 40 150 10 '(0 4 9) "all year"))
(if (>= (said) 1) (text 160 124 "a day? a week? a month?" 'centre 'small))
(if (>= (said) 2) (text 160 206 "it depends: how long you need it" 'centre 'small 'bold))
```

---

## What the research found

In 2006, a team of researchers put together hundreds of experiments on
spacing. They also looked at the gaps between sessions.

When the final test came later, longer gaps tended to work better.

When the final test came soon, shorter gaps did.

So the best gap is not one fixed number. It follows the day you need
it.

```figure
(still (text 160 40 "the gaps between sessions" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 40 84 "test far away:" 'small)
    (text 180 84 "longer gaps" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 120 "test soon:" 'small)
    (text 180 120 "shorter gaps" 'small 'bold)))
(if (>= (said) 3) (text 160 180 "match the gap to the day" 'centre 'body 'bold))
```

---

## A rough guide

Here is a rough guide.

For a test next week, use gaps of a day or two.

For things you need all year, like times tables, let the gaps grow to
weeks.

Think of Hana and Tom. Hana has a quiz in four days, so she has room
only for short gaps. Tom wants his times tables for years, so his gaps
can stretch out.

```figure
(still (text 160 36 "a rough guide" 'centre 'body 'bold))
(if (>= (said) 1) (st-days 40 80 10 '(0 2 4) "test next week: a day or two"))
(if (>= (said) 2)
  (st-days 40 150 10 '(0 2 9) "all year: gaps grow"))
(if (>= (said) 3) (text 160 206 "Hana: short     Tom: longer" 'centre 'small 'bold))
```

---

## Not too long

A gap can also be too long. If you have forgotten nearly everything by
the time you come back, you are starting over.

A gap that is too short helps less. If it all comes back with no
effort, the review adds little.

A good gap is long enough that recalling takes some effort, but short
enough that you can still get most of it back. This is a sketch of
the idea, not real data.

```figure
(still
  (st-curve 30 30 270 150 0)
  (circle 192 178 4 'bad)
  (text 192 160 "too late: gone" 'centre 'small))
(if (>= (said) 1)
  (begin
    (circle 44 85 4 'ink)
    (text 56 78 "too soon: no effort" 'small)))
(if (>= (said) 2)
  (begin
    (circle 70 132 5 'warm)
    (text 84 128 "good: some effort" 'small 'bold)))
```

---

## Gaps that grow

learn spreads review out with gaps that grow: one day, then three,
seven, sixteen and thirty-five days.

A question you miss comes back after one day.

Each time you get it right the first time, without a hint, it moves on
to the next, longer gap.

So a question you keep getting right comes back on day one, four,
eleven, twenty-seven, and sixty-two.

```figure
(define gaps '("1 day" "3 days" "7 days" "16 days" "35 days"))
(define backs '("day 1" "day 4" "day 11" "day 27" "day 62"))
(still
  (text 90 40 "gap" 'centre 'small 'bold)
  (for-range 0 5 (lambda (i)
    (frame 50 (+ 50 (* 30 i)) 80 22 'ink 1.5)
    (text 90 (+ 66 (* 30 i)) (list-ref gaps i) 'centre 'small)
    (if (< i 4) (arrow 90 (+ 73 (* 30 i)) 90 (+ 79 (* 30 i)) 'ink 1)))))
(define sel (if (>= (said) 2) (modulo (floor (/ (seconds) 1.5)) 5) 0))
(if (>= (said) 1) (frame 46 (+ 46 (* 30 sel)) 88 30 'warm 2.5))
(if (= (said) 1) (text 160 214 "missed: back in 1 day" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 214 "right first time: next gap" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (text 190 40 "back on" 'small 'bold)
    (for-range 0 5 (lambda (i) (text 190 (+ 66 (* 30 i)) (list-ref backs i) 'small)))))
```

---

## Why they grow

Why should the gaps grow? Think back to the forgetting curve.

Each time you recall something, it fades more slowly than before. So
it can safely wait longer before the next review.

Gaps that grow keep reviews frequent while you are still learning
something, and few once you know it well. Your time goes where it is
needed.

```figure
(define (pts)
  (let loop ((t 1.0) (acc '()))
    (if (< t -0.001) acc
        (loop (- t 0.02) (cons (+ 30 (* 270 t)) (cons (- 180 (* 135 (st-mem t 3))) acc))))))
(still (st-curve 30 30 270 150 0))
(if (>= (said) 1)
  (begin
    (path (pts) 'warm 2.5)
    (text 220 118 "each recall:" 'centre 'small)
    (text 220 134 "slower fading" 'centre 'small)))
(if (>= (said) 2) (text 220 158 "the gaps can grow" 'centre 'small 'bold))
```

---

## An example, slowly

Here is an example. You have a spelling test in seven days, with
twenty words.

On day one, learn the words, and test yourself until you get each one
right once.

On day two, test yourself again, and practice the ones you missed. On
day four, test again, the same way.

On day six, one last self-test, then a good night's sleep.

That is four short sessions, with gaps of one, two and two days, all
before the test on day seven.

```figure
(define marks (if (>= (said) 3) '(0 1 3 5) (if (>= (said) 2) '(0 1 3) (if (>= (said) 1) '(0) '()))))
(still
  (for-range 0 7 (lambda (d) (text (+ 88 (* 24 d)) 150 (number->string (+ d 1)) 'small 'centre)))
  (text 232 76 "test" 'centre 'small 'bold)
  (arrow 232 80 232 98 'ink 1))
(st-days 76 112 7 marks "20 spelling words")
(if (>= (said) 4) (text 160 196 "gaps: 1, 2 and 2 days" 'centre 'body 'bold))
```

---

## This week

So: match your gaps to how long you need to remember, and let them
grow.

This week, review something you need for a long time on days one, two,
four and eight.

```figure
(still
  (for-range 0 8 (lambda (d) (text (+ 76 (* 24 d)) 150 (number->string (+ d 1)) 'small 'centre)))
  (text 160 60 "match the gap, let it grow" 'centre 'small 'bold))
(st-days 64 112 8 (if (>= (said) 1) '(0 1 3 7) '()) "from today")
(if (>= (said) 1) (text 160 196 "days 1, 2, 4 and 8" 'centre 'body 'bold))
```

```sources
(source "Cepeda and others, Distributed Practice in Verbal Recall Tasks (2006)")
(source "Brown, Roediger and McDaniel, Make It Stick (2014)")
```
