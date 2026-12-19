# Thousands, millions and billions

```lesson
(objective "Read and write numbers in the thousands, millions and billions, in figures and in words.")
(minutes 20)
(keywords "million" "billion")
```

Big numbers in the news and on bills are easy to read once you split
them into groups of three digits.

Starting from the right, mark off the digits in threes. In the US and
the UK a comma marks each group: 45,600. The group left of the comma
is the thousands.

| thousands | (ones) |
|---|---|
| 45 | 600 |

Read each group as a small number, then say its name: "45 thousand,
600".

```check
(choice
  (ask "How do you read 38,200?")
  (right "38 thousand 200")
  (wrong "3 thousand 820" "The comma comes after the first two digits, 38. Everything left of the comma is thousands, so it is 38 thousand.")
  (wrong "382 thousand" "The group 200 after the comma is the ones group: it is 200, not part of the thousands.")
  (hint "Read the part left of the comma, then say \"thousand\"."))
```

---

## A million and a billion

A **million** is a thousand thousands: 1,000,000, a 1 with six zeros.
A **billion** is a thousand millions: 1,000,000,000, a 1 with nine
zeros. These are the next two groups to the left.

| billions | millions | thousands | (ones) |
|---|---|---|---|
| | 2 | 450 | 000 |

So 2,450,000 is read "2 million, 450 thousand".

```note
(note "Older British books sometimes used \"billion\" for a million millions. Today the US, the UK and news in English use a billion for a thousand million.")
```

```sources
(source "Oxford English Dictionary, \"billion\"")
```

```check
(number
  (ask "How many thousands make a million?")
  (answer 1000) (from "1000000 / 1000")
  (wrong-if 100 "100 thousands is 100,000, a hundred thousand. A million needs ten times as many: 1000 thousands.")
  (wrong-if 10 "10 thousands is 10,000. A million is a thousand thousands.")
  (hint "A million has six zeros; a thousand has three."))
```

---

## Writing a big number in figures

Write each group as three digits, filling with zeros where a group is
smaller than 100. "4 million, 60 thousand" is 4,060,000: the thousands
group is 060.

```example
(example
  (problem "Write 7 million, 5 thousand in figures.")
  (step "Millions group: 7.")
  (step "Thousands group: 5, written as 005.")
  (step "Ones group: nothing, written 000.")
  (answer "7,005,000"))
```

```example
(example
  (problem "Write 3 million, 250 thousand in figures.")
  (step "Millions: 3. Thousands: 250. Ones: 000.")
  (step (number (ask "Type the number without commas.") (answer 3250000) (from "3 * 1000000 + 250 * 1000")
    (wrong-if 3250 "That is 3 thousand 250. The 3 is millions, so the number needs two full groups after it: 3,250,000.")))
  (answer "3,250,000"))
```

---

## Millions and billions in the news

News reports often write big numbers half in words: "350
million dollars" is 350,000,000 dollars. To compare two of them, put
them in the same terms first: millions with millions.

```check
(choice
  (ask "A city spends 2 billion dollars in a year. How many millions is that?")
  (right "2000 million" (true "2 * 1000 = 2000"))
  (wrong "2 million" "A billion is a thousand millions, so 2 billion is far more than 2 million: 2000 million.")
  (wrong "200 million" "Each billion is 1000 million, not 100 million. 2 billion is 2000 million.")
  (hint "1 billion = 1000 million."))
```

---

## Practice

```check
(number
  (ask "Write \"12 million, 400 thousand\" in figures. Type it without commas.")
  (answer 12400000) (from "12 * 1000000 + 400 * 1000")
  (wrong-if 12400 "That is 12 thousand 400. The 12 is millions, so two groups of three digits follow it.")
  (wrong-if 1240000 "Count the groups: 12 is millions, then 400 thousands, then 000. That is 12,400,000, eight digits.")
  (hint "Millions: 12. Thousands: 400. Ones: 000."))
```

```check
(choice
  (ask "Which is the largest?")
  (right "1,500,000,000" (true "1500000000 > 950000000"))
  (wrong "950,000,000" (false "950000000 > 1500000000") "950,000,000 starts with a 9, but it is 950 million, less than one billion. 1,500,000,000 is 1 and a half billion.")
  (wrong "25,000,000" "25 million is less than a billion. Count the groups of three: more groups make a bigger number.")
  (hint "Count the groups of three digits in each."))
```

```check
(number
  (ask "A car costs 23,050 dollars. How many whole thousands of dollars is that?")
  (answer 23) (true "23 * 1000 <= 23050 < 24 * 1000")
  (wrong-if 2 "The comma comes after 23, so the thousands group is 23, not 2.")
  (wrong-if 230 "Only the digits left of the comma count as thousands: 23.")
  (hint "Read the digits to the left of the comma."))
```

Split a big number into groups of three from the right, and read each
group with its name: billion, million, thousand.

# Lecture

## Numbers in the news

Big numbers turn up all the time. A town has 45,600 people. A new
bridge costs 350 million dollars. A country's budget runs into
billions.

Written out in full, they can look like a long blur of digits. But
one simple habit makes any of them easy to read.

Split the digits into groups of three, starting from the right. Then
read each group as a small number, and say its name.

```figure
(still (text 160 70 "45600" 'centre 'big))
(if (>= (said) 1) (text 160 100 "a blur of digits?" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 150 "45,600" 'centre 'big 'bold)
    (text 160 180 "groups of three, from the right" 'centre 'small)))
```

---

## Marking the groups

Take 45600. Count three digits from the right: 6, 0, 0. Put a comma
in front of them, and 45 is left over on the left.

The group on the right is the ones. The group to the left of the comma
is the thousands.

So you read it as 45 thousand, then 600: forty-five thousand, six
hundred.

In the US and the UK the mark is a comma. Some places use a small
space or a dot instead, but the groups are the same.

```figure
(still
  (frame 70 70 90 44 'ink 1)
  (frame 160 70 90 44 'ink 1)
  (text 115 60 "thousands" 'centre 'small)
  (text 205 60 "ones" 'centre 'small)
  (text 205 100 "600" 'centre 'big))
(if (= (said) 0)
  (begin
    (arrow 245 136 170 136 'grey 1.5)
    (text 205 156 "count 3 from the right" 'centre 'small)))
(if (>= (said) 1) (text 115 100 "45" 'centre 'big))
(if (>= (said) 2) (text 160 170 "45 thousand, 600" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 200 "45,600 or 45 600" 'centre 'small))
```

---

## A million and a billion

Each group further left has its own name. After the thousands come the
millions, and after them the billions.

A million is a thousand thousands. In figures it is a 1 with six
zeros: 1,000,000. Two full groups of zeros follow the 1.

A billion is a thousand millions. That is a 1 with nine zeros, three
full groups: 1,000,000,000.

So each name is worth a thousand times the one before. One more group
of three digits, and the number is a thousand times bigger.

Older British books sometimes used billion for a million millions.
Today, in English, a billion means a thousand million.

```figure
(still
  (text 40 70 "a thousand" 'left 'small)
  (text 280 70 "1,000" 'right 'body))
(if (>= (said) 1)
  (begin
    (text 40 106 "a million" 'left 'small)
    (text 280 106 "1,000,000" 'right 'body)))
(if (>= (said) 2)
  (begin
    (text 40 142 "a billion" 'left 'small)
    (text 280 142 "1,000,000,000" 'right 'body)))
(if (>= (said) 3) (text 160 180 "each: a thousand of the last" 'centre 'small 'bold))
(if (>= (said) 4) (text 160 206 "1 billion = 1000 million" 'centre 'small))
```

---

## How big is a million?

Numbers this size are hard to picture. Time can help.

Count one second at a time. A million seconds is about eleven and a
half days.

A billion seconds is nearly thirty-two years.

Drawn as a strip, a billion is the whole strip. A million is the thin
line at its left end: one thousandth of it.

```figure
(if (>= (said) 1)
  (begin
    (text 160 50 "1 million seconds" 'centre 'body 'bold)
    (text 160 70 "about 11 and a half days" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 104 "1 billion seconds" 'centre 'body 'bold)
    (text 160 124 "nearly 32 years" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (rect 40 150 240 18 'cool)
    (frame 40 150 240 18 'ink 1)
    (line 41 146 41 172 'ink 2)
    (text 40 200 "a million: the line at the left" 'left 'small)))
```

---

## Reading a big number

Read 2,450,000. The commas split it into three groups: 2, then 450,
then 000.

The 2 is the millions group. The 450 is the thousands group. The last
group is all zeros, so it is not said at all.

So the number is 2 million, 450 thousand: two million, four hundred
and fifty thousand.

```figure
(still
  (for-range 0 3 (lambda (i) (frame (+ 40 (* 80 i)) 70 80 44 'ink 1)))
  (text 80 60 "millions" 'centre 'small)
  (text 160 60 "thousands" 'centre 'small)
  (text 240 60 "ones" 'centre 'small)
  (text 160 36 "2,450,000" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 80 100 "2" 'centre 'big)
    (text 160 100 "450" 'centre 'big)
    (text 240 100 "000" 'centre 'big)
    (text 240 136 "not said" 'centre 'small)))
(if (>= (said) 2) (text 160 180 "2 million, 450 thousand" 'centre 'body 'bold))
```

---

## Writing one in figures

Now the other way round. Write 4 million, 60 thousand in figures.

Every group after the first must have exactly three digits. The
thousands group is 60, so it is written 060. The ones group is empty,
so it is 000.

Put together, that is 4,060,000.

The same goes for 7 million, 5 thousand: 7, then 005, then 000. The
number is 7,005,000.

```figure
(still
  (for-range 0 3 (lambda (i) (frame (+ 40 (* 80 i)) 50 80 40 'ink 1)))
  (text 80 40 "millions" 'centre 'small)
  (text 160 40 "thousands" 'centre 'small)
  (text 240 40 "ones" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 80 78 "4" 'centre 'big)
    (text 160 78 "060" 'centre 'big)
    (text 240 78 "000" 'centre 'big)))
(if (>= (said) 2) (text 160 116 "4,060,000" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (for-range 0 3 (lambda (i) (frame (+ 40 (* 80 i)) 136 80 40 'ink 1)))
    (text 80 164 "7" 'centre 'big)
    (text 160 164 "005" 'centre 'big)
    (text 240 164 "000" 'centre 'big)
    (text 160 202 "7,005,000" 'centre 'body 'bold)))
```

---

## The mistake to watch

The usual slip is to drop the zeros. Someone writes 3 million, 250
thousand as 3250.

But 3250 is only 3 thousand, 250. The 3 has slid down a whole group,
and the number is a thousand times too small.

A quick check is to count the groups. A number of millions has the
millions group and then two full groups of three. So 3 million, 250
thousand is 3,250,000: seven digits, not four.

```figure
(still (text 160 50 "3 million, 250 thousand" 'centre 'body))
(text 160 96 "3250" 'centre 'big)
(text 160 118 "the zeros dropped" 'centre 'small)
(if (>= (said) 1) (line 130 86 190 86 'bad 2))
(if (>= (said) 2)
  (begin
    (text 160 164 "3,250,000" 'centre 'big 'bold)
    (text 160 190 "millions, then two groups of 3" 'centre 'small)))
```

---

## Millions and billions in the news

News reports often write big numbers half in words: 350 million
dollars. In figures that is 350,000,000 dollars.

To compare two of them, put them in the same terms first. Say a city
spends 2 billion dollars in a year, and a new stadium costs 350
million.

A billion is a thousand million, so 2 billion is 2000 million. Now
both are in millions: 2000 against 350.

The city's spending is far bigger, more than five times as much. A
word like billion is easy to skim past, so it pays to convert.

```figure
(still
  (text 160 40 "in millions of dollars" 'centre 'small 'bold)
  (line 40 60 40 170 'ink 1.5))
(if (>= (said) 1)
  (begin
    (rect 40 130 38.5 24 'warm)
    (frame 40 130 38.5 24 'ink 1)
    (text 86 147 "stadium: 350" 'left 'small)))
(if (>= (said) 2)
  (begin
    (rect 40 80 220 24 'cool)
    (frame 40 80 220 24 'ink 1)
    (text 150 74 "city: 2 billion = 2000" 'centre 'small)))
(if (>= (said) 3) (text 160 200 "2000 is more than 5 times 350" 'centre 'small 'bold))
```

---

## Which is largest?

When the numbers are all in figures, count the groups first.

Compare 950,000,000 with 1,500,000,000. The first starts with a 9, and
that can fool the eye.

But 950,000,000 has three groups: it is 950 million. The other has
four groups: it is one and a half billion, or 1500 million.

More groups always means a bigger number. Only when the groups match
do you compare the digits, from the left.

```figure
(still
  (text 160 70 "950,000,000" 'centre 'big)
  (text 160 120 "1,500,000,000" 'centre 'big))
(if (>= (said) 2)
  (begin
    (text 160 90 "3 groups: 950 million" 'centre 'small)
    (text 160 140 "4 groups: 1500 million" 'centre 'small)
    (frame 66 100 188 48 'warm 2)))
(if (>= (said) 3) (text 160 190 "more groups, bigger number" 'centre 'body 'bold))
```

---

## In short

Split a big number into groups of three from the right. Read each
group, then say its name: billion, million, thousand.

Each name is a thousand times the one before. When you write a number
in figures, every group after the first has three digits, zeros and
all.

To compare, put the numbers in the same terms, or count the groups.
Next, the practice.

```figure
(still
  (for-range 0 4 (lambda (i) (frame (+ 30 (* 65 i)) 70 65 40 'ink 1)))
  (text 62 60 "billions" 'centre 'small)
  (text 127 60 "millions" 'centre 'small)
  (text 192 60 "thousands" 'centre 'small)
  (text 257 60 "ones" 'centre 'small)
  (text 62 98 "1" 'centre 'big)
  (text 127 98 "500" 'centre 'big)
  (text 192 98 "000" 'centre 'big)
  (text 257 98 "000" 'centre 'big))
(if (>= (said) 1) (text 160 150 "each name: a thousand times the last" 'centre 'small))
(if (>= (said) 2) (text 160 180 "same terms, or count the groups" 'centre 'small 'bold))
```
