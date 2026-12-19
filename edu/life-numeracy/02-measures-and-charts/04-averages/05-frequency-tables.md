# Frequency tables

```lesson
(objective "Find the total and the mean from a frequency table.")
(minutes 25)
(keywords "frequency" "frequency table")
```

You can read a frequency table and work out the mean from it.

The **frequency** of a value is how many times it comes up. A **frequency table** lists each value once, with its frequency beside it. It is shorter than writing every value out.

A made-up survey asked 20 households how many people live in them:

| People | Frequency |
|---|---|
| 1 | 5 |
| 2 | 7 |
| 3 | 4 |
| 4 | 4 |

So 5 households have 1 person, 7 have 2, and so on.

```check
(number
  (ask "How many households have 3 or more people?")
  (answer 8) (unit "households") (from "4 + 4")
  (wrong-if 7 "7 households have 2 people. You need 3 or more people: the rows for 3 and 4, so 4 + 4.")
  (hint "Add the frequencies for 3 and for 4."))
```

---

## The mode from a table

The mode is the value with the biggest frequency. Here that is 2 people (7 households). Take care: the mode is the value, 2, not the frequency, 7.

```check
(choice
  (ask "What is the mode number of people per household?")
  (right "2")
  (wrong "7"
    "7 is how many households have 2 people: the frequency. The mode is the value that has it: 2 people.")
  (wrong "4"
    "4 is the biggest household size, not the most common one.")
  (hint "Which row has the biggest frequency?"))
```

---

## The total from a table

To find the total number of people, multiply each value by its frequency, then add:

| People | Frequency | People times frequency |
|---|---|---|
| 1 | 5 | 5 |
| 2 | 7 | 14 |
| 3 | 4 | 12 |
| 4 | 4 | 16 |
| Total | 20 | 47 |

```check
(choice
  (ask "Why multiply 3 by 4 in the third row?")
  (right "4 households each have 3 people, so that is 12 people")
  (wrong "To find how many households there are"
    "The households are just the frequency column, 4. Multiplying gives the people living in those households.")
  (hint "4 households, 3 people in each."))
```

---

## The mean from a table

Mean = total of the values divided by how many values. Here: 47 people in 20 households.

$$ 47 / 20 = 2.35 $$

The mean is 2.35 people per household. A mean like this need not be a whole number.

```example
(example
  (problem "A shop counts items per receipt: 1 item (6 receipts), 2 items (8), 3 items (6). Find the mean.")
  (step "Items: 1 * 6 + 2 * 8 + 3 * 6 = 6 + 16 + 18 = 40.")
  (step "Receipts: 6 + 8 + 6 = 20.")
  (step "40 / 20 = 2.")
  (answer "The mean is 2 items per receipt."))
```

```check
(number
  (ask "Now you: goals per game: 0 goals (3 games), 1 goal (5 games), 2 goals (2 games). What is the mean, in goals per game?")
  (answer 0.9) (from "(0 * 3 + 1 * 5 + 2 * 2) / 10")
  (wrong-if 1 "That is the mean of the values 0, 1, 2, ignoring how often each came up. Use value times frequency: 9 goals in 10 games.")
  (wrong-if 3 "That divides the 9 goals by the 3 rows. Divide by the number of games, 10.")
  (hint "Total goals: 0 * 3 + 1 * 5 + 2 * 2.")
  (hint "Divide by the number of games: 3 + 5 + 2."))
```

---

## Practice

```check
(number
  (ask "From the households table, what is the range of people per household?")
  (answer 3) (from "4 - 1")
  (wrong-if 4 "4 is the biggest value. The range takes the smallest away from it: 4 - 1.")
  (hint "Biggest value minus smallest value."))
```

```check
(number
  (ask "Shoe sizes sold: size 7 (2 pairs), 8 (5 pairs), 9 (3 pairs). What is the mean size?")
  (answer 8.1) (from "(7 * 2 + 8 * 5 + 9 * 3) / 10")
  (wrong-if 8 "That is the mean of 7, 8 and 9 as if each sold once. Weight each size by its frequency: 81 / 10.")
  (hint "Total: 7 * 2 + 8 * 5 + 9 * 3 = 81.")
  (hint "Divide by the 10 pairs."))
```

In a frequency table, multiply each value by its frequency to find the total, then divide by the total frequency to find the mean.

# Lecture

## A shorter way to write it

A small shop counts how many items each of 25 customers buys. Written
out, that is a long, untidy list of numbers.

The same numbers keep coming up. So list each value once, and write
beside it how many times it comes up: its frequency. That is a
frequency table.

```figure
(if (= (said) 0)
  (begin
    (text 160 60 "items each customer bought" 'centre 'small)
    (text 160 100 "2 1 3 2 1 2 4 1 2" 'centre 'body)
    (text 160 125 "1 3 2 2 4 1 3 2 1" 'centre 'body)
    (text 160 150 "2 3 1 4 2 3 1" 'centre 'body)))
(if (>= (said) 1)
  (begin
    (text 100 45 "items" 'centre 'small 'bold)
    (text 200 45 "frequency" 'centre 'small 'bold)
    (line 60 52 250 52 'ink 1)
    (text 100 75 "1" 'centre 'body) (text 200 75 "8" 'centre 'body)
    (text 100 100 "2" 'centre 'body) (text 200 100 "9" 'centre 'body)
    (text 100 125 "3" 'centre 'body) (text 200 125 "5" 'centre 'body)
    (text 100 150 "4" 'centre 'body) (text 200 150 "3" 'centre 'body)
    (text 160 195 "each value once, with how often" 'centre 'small)))
```

---

## Reading the table

Each row is a group. Eight customers bought 1 item each, nine bought 2,
five bought 3, and three bought 4.

How many bought 3 or more? Add the rows for 3 and for 4: 5 plus 3
makes 8 customers.

```figure
(still
  (text 70 45 "items" 'centre 'small 'bold)
  (text 140 45 "customers" 'centre 'small 'bold)
  (line 40 52 280 52 'ink 1)
  (text 70 75 "1" 'centre 'body) (text 140 75 "8" 'centre 'body)
  (text 70 100 "2" 'centre 'body) (text 140 100 "9" 'centre 'body)
  (text 70 125 "3" 'centre 'body) (text 140 125 "5" 'centre 'body)
  (text 70 150 "4" 'centre 'body) (text 140 150 "3" 'centre 'body))
(if (= (said) 0) (text 230 100 "9 bought 2" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 40 109 150 50 'warm 2.5)
    (text 160 200 "3 or more: 5 + 3 = 8" 'centre 'body 'bold)))
```

---

## The mode

The mode is the value that comes up most often: the one with the
biggest frequency. Here the biggest frequency is 9, in the row for 2
items. So the mode is 2 items.

Take care. The mode is the value, 2, not its frequency, 9.

```figure
(still
  (text 70 45 "items" 'centre 'small 'bold)
  (text 140 45 "customers" 'centre 'small 'bold)
  (line 40 52 280 52 'ink 1)
  (text 70 75 "1" 'centre 'body) (text 140 75 "8" 'centre 'body)
  (text 70 100 "2" 'centre 'body) (text 140 100 "9" 'centre 'body)
  (text 70 125 "3" 'centre 'body) (text 140 125 "5" 'centre 'body)
  (text 70 150 "4" 'centre 'body) (text 140 150 "3" 'centre 'body)
  (frame 40 84 150 22 'warm 2.5)
  (text 160 200 "mode: 2 items" 'centre 'body 'bold))
(if (>= (said) 1) (text 235 100 "not 9" 'centre 'small))
```

---

## The total

How many items were bought in all? For each row, multiply the value by
its frequency.

Look at the row for 3. Five customers each bought 3 items, so that row
is 5 times 3: 15 items.

Do every row: 8, 18, 15 and 12. Add them up, and the shop sold 53
items.

```figure
(still
  (text 70 45 "items" 'centre 'small 'bold)
  (text 140 45 "customers" 'centre 'small 'bold)
  (text 235 45 "items in all" 'centre 'small 'bold)
  (line 40 52 280 52 'ink 1)
  (text 70 75 "1" 'centre 'body) (text 140 75 "8" 'centre 'body)
  (text 70 100 "2" 'centre 'body) (text 140 100 "9" 'centre 'body)
  (text 70 125 "3" 'centre 'body) (text 140 125 "5" 'centre 'body)
  (text 70 150 "4" 'centre 'body) (text 140 150 "3" 'centre 'body))
(if (= (said) 0) (text 235 100 "value x frequency" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 235 125 "3 x 5 = 15" 'centre 'small 'bold)
    (frame 40 109 240 22 'warm 2)))
(if (>= (said) 2)
  (begin
    (text 235 75 "8" 'centre 'body)
    (text 235 100 "18" 'centre 'body)
    (text 235 150 "12" 'centre 'body)
    (line 40 162 280 162 'ink 1)
    (text 235 185 "53" 'centre 'body 'bold)
    (text 70 185 "total" 'centre 'small 'bold)))
```

---

## How many values?

How many values are there? Add the frequency column: 8, 9, 5 and 3
make 25 customers.

Not 4, the number of rows. Each row stands for a whole group of
customers.

```figure
(still
  (text 70 45 "items" 'centre 'small 'bold)
  (text 140 45 "customers" 'centre 'small 'bold)
  (text 235 45 "items in all" 'centre 'small 'bold)
  (line 40 52 280 52 'ink 1)
  (text 70 75 "1" 'centre 'body) (text 140 75 "8" 'centre 'body) (text 235 75 "8" 'centre 'body)
  (text 70 100 "2" 'centre 'body) (text 140 100 "9" 'centre 'body) (text 235 100 "18" 'centre 'body)
  (text 70 125 "3" 'centre 'body) (text 140 125 "5" 'centre 'body) (text 235 125 "15" 'centre 'body)
  (text 70 150 "4" 'centre 'body) (text 140 150 "3" 'centre 'body) (text 235 150 "12" 'centre 'body)
  (line 40 162 280 162 'ink 1)
  (text 70 185 "total" 'centre 'small 'bold)
  (text 235 185 "53" 'centre 'body 'bold))
(text 140 185 "25" 'centre 'body 'bold)
(frame 118 60 44 136 'warm 2)
(if (>= (said) 1) (text 160 212 "not 4 rows" 'centre 'small))
```

---

## The mean

The mean is the total divided by how many values: 53 items shared
among 25 customers.

And 53 divided by 25 is 2.12 items a customer. Nobody bought 2.12
items. Like any mean, it is what each would have if the total were
shared out equally.

```figure
(still
  (text 160 60 "mean = total / how many" 'centre 'body 'bold))
(if (>= (said) 0) (text 160 100 "53 items, 25 customers" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 140 "53 / 25 = 2.12" 'centre 'big 'bold)
    (text 160 180 "items a customer, shared out" 'centre 'small)))
```

---

## Two slips

The first slip is to average the values alone: 1, 2, 3 and 4 give a
mean of 2.5. That ignores how often each came up. Nine customers
bought 2 items, and only three bought 4.

The second is to divide by the number of rows: 53 divided by 4
gives 13.25. That is more than any customer bought.

A quick check catches both. The mean must lie between the smallest
value and the biggest, here between 1 and 4, and lean toward the
values that come up most.

```figure
(still (text 160 40 "two slips" 'centre 'body 'bold))
(text 160 80 "(1 + 2 + 3 + 4) / 4 = 2.5" 'centre 'small)
(text 160 100 "ignores the frequencies" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 135 "53 / 4 = 13.25" 'centre 'small)
    (text 160 155 "more than anyone bought" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 195 "check: between 1 and 4" 'centre 'body 'bold))
```

---

## An example, slowly

A small guesthouse counts the nights its guests stayed one week. Four
guests stayed 1 night, three stayed 2, two stayed 3, and one stayed 7.

The nights in all: 4 times 1 is 4, 3 times 2 is 6, 2 times 3 is 6,
and 1 times 7 is 7. That makes 23 nights.

The guests: 4, 3, 2 and 1 make 10.

The mean: 23 divided by 10 is 2.3 nights. It lies between 1 and 7,
near the short stays that most guests made. It passes the check.

```figure
(still
  (text 70 45 "nights" 'centre 'small 'bold)
  (text 140 45 "guests" 'centre 'small 'bold)
  (text 235 45 "nights in all" 'centre 'small 'bold)
  (line 40 52 280 52 'ink 1)
  (text 70 75 "1" 'centre 'body) (text 140 75 "4" 'centre 'body)
  (text 70 100 "2" 'centre 'body) (text 140 100 "3" 'centre 'body)
  (text 70 125 "3" 'centre 'body) (text 140 125 "2" 'centre 'body)
  (text 70 150 "7" 'centre 'body) (text 140 150 "1" 'centre 'body)
  (line 40 162 280 162 'ink 1))
(if (>= (said) 1)
  (begin
    (text 235 75 "4" 'centre 'body)
    (text 235 100 "6" 'centre 'body)
    (text 235 125 "6" 'centre 'body)
    (text 235 150 "7" 'centre 'body)
    (text 235 185 "23" 'centre 'body 'bold)))
(if (>= (said) 2) (text 140 185 "10" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 212 "23 / 10 = 2.3 nights" 'centre 'small 'bold))
```

---

## In short

A frequency table lists each value once, with how often it comes up.
The mode is the value with the biggest frequency.

For the total, multiply each value by its frequency and add. For how
many, add the frequencies. The mean is the total divided by how many.

Next, the practice: you will read some tables yourself.

```figure
(still
  (text 160 60 "mode: the biggest frequency" 'centre 'small 'bold)
  (text 160 82 "(the value, not the count)" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 120 "total = sum of value x frequency" 'centre 'small)
    (text 160 142 "how many = sum of frequencies" 'centre 'small)
    (text 160 170 "mean = total / how many" 'centre 'body 'bold)))
```
