# Frost dates

```lesson
(objective "Explain last and first frost dates and the growing season between them.")
(minutes 20)
(keywords "last frost date" "first frost date" "growing season")
```

You can use frost dates to know when it is safe to plant.

Frost forms on cold nights, when the temperature falls to about 32°F (0°C) or below. It kills warm-season crops like beans, tomatoes, squash and basil.

Where winters are cold, frosts stop in spring and start again in fall.

```check
(choice
  (ask "Which crop does a frost kill?")
  (right "Tomatoes")
  (wrong "Peas"
    "Peas are a cool-season crop and can stand a light frost. Tomatoes are a warm-season crop: frost kills them.")
  (wrong "None: frost only touches the soil"
    "Frost forms on leaves too. It kills warm-season crops such as tomatoes.")
  (hint "Which is a warm-season crop?"))
```

---

## Last and first

The **last frost date** is the usual date of the last frost of spring where you live. The **first frost date** is the usual date of the first frost of fall.

Both are averages from many years of weather. In some years, frost comes after the last frost date. So watch the forecast too.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "Your last frost date was yesterday. The forecast says frost tonight. Is it safe to plant tomatoes?")
  (right "No: the date is an average, and frost is coming")
  (wrong "Yes: the last frost date has passed"
    "The date is an average of many years. This year, frost is late. Wait until frost is no longer forecast.")
  (wrong "Yes, if you water them well"
    "Water does not protect tomatoes from frost. Wait.")
  (hint "Is a frost date a promise, or an average?"))
```

---

## The growing season

The **growing season** is the time between the last frost of spring and the first frost of fall. Warm-season crops must grow and ripen in it.

```figure
(gd-cell 16 100 24 4 'good)
(gd-cell 16 100 24 5 'good)
(gd-cell 16 100 24 6 'good)
(gd-cell 16 100 24 7 'good)
(gd-cell 16 100 24 8 'good)
(gd-row 16 100 12 24 '("Jan" "Feb" "Mar" "Apr" "May" "Jun" "Jul" "Aug" "Sep" "Oct" "Nov" "Dec"))
(arrow 112 70 112 98 'ink 1.5)
(text 112 62 "last frost" 'small 'centre)
(arrow 232 70 232 98 'ink 1.5)
(text 232 62 "first frost" 'small 'centre)
(text 160 160 "growing season" 'body 'centre 'bold)
(caption "A made-up town's year")
```

In this made-up town, the last frost is at the end of April. The first frost is at the start of October.

```check
(number
  (ask "How many whole months long is this town's growing season?")
  (answer 5) (from "9 - 4") (unit "months")
  (wrong-if 6 "Count only the months between the frosts: May, June, July, August, September.")
  (wrong-if 7 "April and October have frosts, so they are not in the season. Count May to September.")
  (hint "Count the cells with a bar under them."))
```

---

## Long and short seasons

Growing seasons differ from place to place. Far north, or high in the mountains, they are short. Near warm coasts they are long, and some places have no frost at all.

A packet tells you how long a crop takes. Choose crops that can ripen within your season.

In the southern half of the world, the seasons come in other months: spring starts around September.

```check
(choice
  (ask "Your growing season is short. A pumpkin packet says it needs a long, warm season. What can you do?")
  (right "Choose a kind that ripens faster, or grow a quicker crop")
  (wrong "Plant it before the last frost to get more time"
    "Pumpkins are warm-season crops, and frost kills them. Plant after the last frost, and pick a faster kind.")
  (wrong "Nothing: it will ripen anyway"
    "If the first frost comes before it ripens, the plant dies. Choose a faster kind.")
  (hint "The first frost ends the season for warm-season crops."))
```

---

## Find your dates

Your frost dates depend on exactly where you live. Ask a local extension service, a garden center, or a gardener nearby. Do not use another town's dates.

```check
(choice
  (ask "Where should you get your frost dates?")
  (right "From a local source, such as an extension service near you")
  (wrong "From a gardening book about another country"
    "Frost dates differ from place to place. Use a source for where you live.")
  (wrong "Every place has the same dates"
    "Places differ by weeks or months. Use your own local dates.")
  (hint "Frost dates belong to a place."))
```

---

## A worked example

```example
(example
  (problem "In another made-up town, the last frost is at the end of March and the first frost at the start of November. How long is its growing season?")
  (step "The season starts in April, after the last frost.")
  (step "It ends at the end of October, before the first frost.")
  (step "April, May, June, July, August, September, October: 7 months.")
  (answer "7 months."))
```

---

## Now you finish one

```check
(number
  (ask "A town's last frost is at the end of May. Its first frost is at the start of September. How many whole months is its growing season?")
  (answer 3) (from "8 - 5") (unit "months")
  (wrong-if 4 "Count only the months with no frost: June, July, August.")
  (hint "Count from June to August."))
```

---

## Practice

```check
(choice
  (ask "What is the growing season?")
  (right "The time between the last frost of spring and the first frost of fall")
  (wrong "The time between the first frost of fall and the last frost of spring"
    "That is the cold part of the year, with frosts. The growing season is the frost-free part.")
  (wrong "Summer only, in every place"
    "Its length depends on where you live. It is the time between the frosts.")
  (hint "When can warm-season crops grow?"))
```

```check
(text
  (ask "Type the 3 words for the usual date of the last frost of spring.")
  (accept "last frost date") (accept "last frost") (accept "last spring frost date") (accept "last spring frost")
  (hint "The last ... of spring.")
  (hint "last frost d..."))
```

The last frost date and the first frost date are averages for your place, and the growing season lies between them.

# Lecture

## Frost

Frost forms on cold nights, when the temperature falls to about 32
degrees Fahrenheit or below. That is 0 degrees Celsius.

Frost is ice. It forms on the ground, and on leaves too.

Frost kills warm-season crops, like beans, tomatoes, squash and basil.

```figure
(define (xx x y)
  (line (- x 3) (- y 3) (+ x 3) (+ y 3) 'ink 1)
  (line (- x 3) (+ y 3) (+ x 3) (- y 3) 'ink 1))
(still
  (gd-ground 120 190 200 30)
  (gd-sprout 210 190 10 4)
  (frame 50 40 16 130 'ink 1.5)
  (circle 58 180 13 'cool)
  (ring 58 180 13 'ink 1.5)
  (line 66 140 74 140 'ink 1.5)
  (text 80 144 "32 F / 0 C" 'small)
  (circle 284 44 10 'accent))
(define lev (if (= (said) 0) (+ 60 (min 80 (* 10 (seconds)))) 140))
(rect 54 lev 8 (- 170 lev) 'cool)
(if (>= (said) 1)
  (begin
    (xx 186 148) (xx 196 142) (xx 230 146) (xx 238 140)
    (xx 180 120) (xx 244 118) (xx 150 186) (xx 280 186)))
(if (>= (said) 2)
  (begin
    (text 110 50 "kills beans, tomatoes," 'small)
    (text 110 68 "squash and basil" 'small)))
```

---

## Cool crops and warm crops

Not every crop is killed by a frost. Peas are a cool-season crop. They
can stand a light frost.

Tomatoes are a warm-season crop. Frost kills them.

Where winters are cold, frosts stop in spring and start again in fall.
Warm-season crops must fit in between.

```figure
(define (xx x y)
  (line (- x 3) (- y 3) (+ x 3) (+ y 3) 'ink 1)
  (line (- x 3) (+ y 3) (+ x 3) (- y 3) 'ink 1))
(still
  (gd-ground 0 170 320 50)
  (gd-sprout 80 170 10 4)
  (text 80 50 "peas" 'body 'bold 'centre)
  (text 80 72 "light frost: OK" 'small 'centre)
  (xx 56 124) (xx 104 122) (xx 70 140))
(if (>= (said) 1)
  (begin
    (path '(240 170 240 128 252 112 266 116) 'ink 2)
    (gd-leaf 266 116 14 1 'grey)
    (gd-leaf 252 112 14 -1 'grey)
    (text 240 50 "tomatoes" 'body 'bold 'centre)
    (text 240 72 "frost kills" 'small 'centre)))
(if (>= (said) 2) (gd-tag 90 206 "frost in spring and fall"))
```

---

## Last and first

Two dates help you plan. The last frost date is the usual date of the
last frost of spring, where you live.

The first frost date is the usual date of the first frost of fall.

Between them, there is usually no frost.

```figure
(still (gd-row 22 100 12 23 '("Jan" "Feb" "Mar" "Apr" "May" "Jun" "Jul" "Aug" "Sep" "Oct" "Nov" "Dec")))
(arrow 114 70 114 98 'ink 1.5)
(text 114 62 "last frost" 'small 'centre)
(if (>= (said) 1)
  (begin
    (arrow 229 70 229 98 'ink 1.5)
    (text 229 62 "first frost" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (for-range 4 9 (lambda (i) (gd-cell 22 100 23 i 'good)))
    (text 171 166 "usually no frost" 'small 'centre)))
```

---

## An average, not a promise

Both dates are averages, worked out from many years of weather.

In some years, frost comes after the last frost date. The weather does
not read the calendar.

So watch the weather forecast too. If frost is forecast, wait to plant
your warm-season crops, even if the date has passed.

```figure
(define xs '(120 150 170 140 190 160 130 175 155 200))
(still
  (line 40 176 280 176 'ink 1.5)
  (text 80 214 "April" 'small 'centre)
  (text 240 214 "May" 'small 'centre))
(for-range 0 10
  (lambda (i) (dot (list-ref xs i) (+ 60 (* 12 i)) 'ink)))
(line 160 50 160 176 'grey 1)
(text 160 196 "last frost date" 'small 'centre)
(if (>= (said) 1)
  (for-range 0 10
    (lambda (i)
      (if (> (list-ref xs i) 160) (ring (list-ref xs i) (+ 60 (* 12 i)) 6 'ink 1.5)))))
(if (>= (said) 2) (text 160 36 "watch the forecast" 'small 'bold 'centre))
```

---

## The growing season

The time between the last frost of spring and the first frost of fall is
the growing season.

Warm-season crops must grow and ripen inside it.

Plant too early, and a late frost can kill your crop. Plant too late,
and the first frost of fall may come before it ripens.

```figure
(still
  (gd-row 22 100 12 23 '("Jan" "Feb" "Mar" "Apr" "May" "Jun" "Jul" "Aug" "Sep" "Oct" "Nov" "Dec"))
  (arrow 114 70 114 98 'ink 1.5)
  (text 114 62 "last frost" 'small 'centre)
  (arrow 229 70 229 98 'ink 1.5)
  (text 229 62 "first frost" 'small 'centre))
(for-range 4 9 (lambda (i) (gd-cell 22 100 23 i 'good)))
(text 171 156 "growing season" 'body 'bold 'centre)
(if (>= (said) 1) (text 171 176 "grow and ripen" 'small 'centre))
(if (>= (said) 2)
  (begin
    (text 80 204 "too early" 'small 'centre)
    (text 260 204 "too late" 'small 'centre)))
```

---

## Counting months, slowly

Here is another made-up town. Its last frost is at the end of March. Its
first frost is at the start of November. How long is its growing season?

The season starts in April, after the last frost.

It ends at the end of October, before the first frost.

Now count: April, May, June, July, August, September, October.
That is 7 months.

A common mistake is to count the frost months too. March and November
have frosts, so they are not in the season.

```figure
(still
  (gd-row 22 100 12 23 '("Jan" "Feb" "Mar" "Apr" "May" "Jun" "Jul" "Aug" "Sep" "Oct" "Nov" "Dec"))
  (arrow 91 70 91 98 'ink 1.5)
  (text 91 62 "last frost" 'small 'centre)
  (arrow 252 70 252 98 'ink 1.5)
  (text 252 62 "first frost" 'small 'centre))
(if (= (said) 1) (gd-cell 22 100 23 3 'good))
(if (= (said) 2) (begin (gd-cell 22 100 23 3 'good) (gd-cell 22 100 23 9 'good)))
(if (>= (said) 3)
  (begin
    (for-range 3 10 (lambda (i) (gd-cell 22 100 23 i 'good)))
    (text 160 170 "7 months" 'body 'bold 'centre)))
(if (>= (said) 4)
  (begin
    (gd-cell 22 100 23 2 'bad)
    (gd-cell 22 100 23 10 'bad)
    (text 160 196 "not March, not November" 'small 'centre)))
```

---

## Long and short seasons

Growing seasons differ from place to place.

Far north, or high in the mountains, they are short.

Near warm coasts they are long. Some places have no frost at all.

A seed packet tells you how long a crop takes. Choose crops that can
ripen within your season.

```figure
(define (season y i0 i1)
  (rect (- (+ 110 (* 15 i0)) 7) (- y 10) (+ 14 (* 15 (- i1 i0))) 12 'good)
  (frame (- (+ 110 (* 15 i0)) 7) (- y 10) (+ 14 (* 15 (- i1 i0))) 12 'ink 1))
(still
  (for-range 0 12
    (lambda (i) (text (+ 110 (* 15 i)) 50 (list-ref '("J" "F" "M" "A" "M" "J" "J" "A" "S" "O" "N" "D") i) 'tiny 'centre))))
(if (>= (said) 1)
  (begin
    (text 24 90 "far north" 'small)
    (season 90 5 7)))
(if (>= (said) 2)
  (begin
    (text 24 130 "milder" 'small)
    (season 130 3 9)
    (text 24 170 "no frost" 'small)
    (season 170 0 11)))
(if (>= (said) 3) (text 160 206 "pick crops that ripen in time" 'small 'centre))
```

---

## The other half of the world

In the southern half of the world, the seasons come in other months.

There, spring starts around September. Winter, with its frosts, comes in
the middle of the year.

So always use the dates for your own place.

```figure
(define ms '("J" "F" "M" "A" "M" "J" "J" "A" "S" "O" "N" "D"))
(still
  (rect 120 34 20 10 'good)
  (text 146 44 "spring" 'small)
  (text 24 85 "north" 'small)
  (gd-row 64 70 12 19 ms)
  (for-range 2 5 (lambda (i) (gd-cell 64 70 19 i 'good))))
(if (>= (said) 1)
  (begin
    (text 24 155 "south" 'small)
    (gd-row 64 140 12 19 ms)
    (for-range 8 11 (lambda (i) (gd-cell 64 140 19 i 'good)))))
(if (>= (said) 2) (text 160 210 "use your own dates" 'small 'bold 'centre))
```

---

## Find your dates

Your frost dates depend on exactly where you live.

Ask a local extension service, a garden center, or a gardener nearby.

Do not use another town's dates. Places can differ by weeks, or even
months.

```figure
(still
  (circle 80 80 14 'warm)
  (ring 80 80 14 'ink 1)
  (poly '(68 88 92 88 80 112) 'warm)
  (circle 80 80 5 'paper)
  (text 80 134 "your place" 'small 'centre))
(if (>= (said) 1)
  (begin
    (text 150 70 "extension service" 'small)
    (text 150 92 "garden center" 'small)
    (text 150 114 "a gardener nearby" 'small)))
(if (>= (said) 2) (text 160 190 "not another town's dates" 'small 'bold 'centre))
```

---

## In short

Frost kills warm-season crops.

The last frost date and the first frost date are averages for your
place. Watch the forecast too.

The growing season lies between them. Choose crops that ripen within
it.

```figure
(still (gd-row 22 100 12 23 '("Jan" "Feb" "Mar" "Apr" "May" "Jun" "Jul" "Aug" "Sep" "Oct" "Nov" "Dec")))
(text 160 50 "frost kills warm crops" 'small 'centre)
(if (>= (said) 1)
  (begin
    (arrow 114 70 114 98 'ink 1.5)
    (arrow 229 70 229 98 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (for-range 4 9 (lambda (i) (gd-cell 22 100 23 i 'good)))
    (text 171 166 "growing season" 'body 'bold 'centre)))
```
