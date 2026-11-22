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
