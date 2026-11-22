# Hardening off

```lesson
(objective "Harden off seedlings over about 1 to 2 weeks before planting them out.")
(minutes 20)
(keywords "hardening off")
```

You can get indoor seedlings ready for life outside.

Seedlings grown indoors have had an easy life. Outside, strong sun can burn their leaves. Wind can snap them, and cold nights can stunt or kill them.

If you take them straight from the house to the garden, many droop or die.

```check
(choice
  (ask "Why can indoor seedlings be hurt when moved straight outside?")
  (right "They are not used to strong sun, wind and cold")
  (wrong "Outdoor soil is poisonous to them"
    "Garden soil is where they will grow. The danger is the sudden change: sun, wind and cold they have never felt.")
  (wrong "They only grow in pots"
    "Seedlings can grow well in the garden. They just need to get used to the outdoors first.")
  (hint "What is outside that is not inside the house?"))
```

---

## A little at a time

**Hardening off** means getting seedlings used to the outdoors a little more each day, over about 1 to 2 weeks.

- Start with an hour or two outside, in a shady spot out of the wind.
- Each day, leave them out longer and give them a little more sun.
- Bring them in if the night will be cold.
- At the end, they stay out all day and night.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```figure
(bar-chart '(("1" 1) ("2" 2) ("3" 3) ("4" 4) ("5" 6) ("6" 8) ("7" 10) ("8" 12)) 'good 12)
(text 160 24 "hours outside each day" 'small 'centre)
(caption "An example plan, days 1 to 8")
```

```check
(choice
  (ask "On the first day of hardening off, where should the seedlings go?")
  (right "Outside for an hour or two, in shade, out of the wind")
  (wrong "Outside all day in full sun"
    "That is the sudden change that hurts them. Start short, in shade, and add more each day.")
  (wrong "Straight into the garden"
    "They are not ready yet. Hardening off comes first, over 1 to 2 weeks.")
  (hint "Hardening off goes a little at a time."))
```

---

## Reading the plan

```check
(number
  (ask "In the example plan, how many hours are the seedlings outside on day 6?")
  (answer 8) (unit "hours")
  (wrong-if 6 "6 is the day number. Look at how tall the bar for day 6 is.")
  (hint "Find the bar labelled 6. Read its height."))
```

```check
(number
  (ask "How many more hours outside is day 8 than day 4?")
  (answer 8) (from "12 - 4") (unit "hours")
  (wrong-if 4 "4 is the number of days between them. Subtract the hours: 12 minus 4.")
  (wrong-if 12 "12 is day 8's hours. Take away day 4's 4 hours.")
  (hint "Day 8: 12 hours. Day 4: 4 hours."))
```

---

## Watch the weather

Water seedlings while they harden off. Pots dry out fast in sun and wind.

Some plants, like tomatoes, are killed by frost. Frost is ice that forms on cold nights. Keep these plants inside on cold nights, and plant them out only after the last frost of spring.

When they are ready, plant them out on a cloudy day or in the evening. Then they settle in before strong sun.

```check
(choice
  (ask "Your tomato seedlings are hardened off. The forecast says frost tonight. What should you do?")
  (right "Keep them inside and wait to plant them out")
  (wrong "Plant them out: they are hardened off now"
    "Hardening off helps with sun and wind. It does not make tomatoes able to live through frost.")
  (wrong "Plant them out and water them well"
    "Water will not protect tomatoes from frost. Wait for warmer nights.")
  (hint "What does frost do to tomato plants?"))
```

---

## A worked example

```example
(example
  (problem "Mo hardens off lettuce seedlings. On day 1 they are out for 1 hour. He adds 1 hour each day. How long on day 4?")
  (step "Day 1: 1 hour.")
  (step "Day 2: 2 hours. Day 3: 3 hours.")
  (step "Day 4: 4 hours.")
  (answer "4 hours outside on day 4."))
```

---

## Now you finish one

```check
(number
  (ask "Ella starts with 2 hours outside on day 1 and adds 2 hours each day. How many hours outside on day 5?")
  (answer 10) (from "2 * 5") (unit "hours")
  (wrong-if 7 "That adds 2 hours just once to 5. Each day adds 2 more: 2, 4, 6, 8, 10.")
  (wrong-if 8 "8 is day 4. One more day adds 2 more hours.")
  (hint "Count up by 2: day 1 is 2, day 2 is 4 ...")
  (hint "2, 4, 6, 8, ..."))
```

---

## Practice

```check
(text
  (ask "Type the 2 words for getting seedlings used to the outdoors a little at a time.")
  (accept "hardening off") (accept "harden off") (accept "hardening-off")
  (hint "The seedlings grow harder, or tougher.")
  (hint "hardening ..."))
```

```check
(choice
  (ask "About how long does hardening off take?")
  (right "About 1 to 2 weeks")
  (wrong "About 1 hour"
    "An hour is only the first step. Seedlings need days to toughen up: about 1 to 2 weeks.")
  (wrong "About 6 months"
    "That is far too long. The seedlings would outgrow their pots. About 1 to 2 weeks is enough.")
  (hint "It goes a little more each day, for several days."))
```

Harden off seedlings over about 1 to 2 weeks, a little more sun and wind each day, before planting them out.
