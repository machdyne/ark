# Decimal tenths

```lesson
(objective "Write a fraction in tenths as a decimal, such as 3/10 = 0.3, and read it.")
(standards "4.NF.C.6")
(minutes 20)
(keywords "decimal" "decimal point")
```

You can write tenths in a new way, as a decimal.

A **decimal** is a number written with places for parts of a whole,
after the ones place. The fraction $3/10$ is the decimal 0.3. Both
mean 3 tenths.

```figure
(m4p3-tenths 30 40 260 40 3 'warm)
(math 100 140 "3/10" 24)
(text 160 147 "=" 'centre 'big)
(text 220 150 "0.3" 'centre 'big 'bold)
(caption "3 tenths of the strip")
```

```check
(choice
  (ask "Which decimal means 7 tenths?")
  (right "0.7" (true "0.7 = 7/10"))
  (wrong "7.0" (false "7.0 = 7/10")
    "7.0 is 7 wholes. Tenths go after the ones place: 0.7.")
  (wrong "0.07" (false "0.07 = 7/10")
    "0.07 puts the 7 one place too far to the right. Tenths are the first place after the ones.")
  (hint "The tenths place comes right after the ones place."))
```

---

## The decimal point

The dot in 0.3 is the **decimal point**. It separates the ones from
the parts of a whole. The digit just after it is the tenths.

```figure
(m4p3-place 40 60 "0" "3" "")
(caption "0 ones, 3 tenths: 0.3")
```

You read 0.3 as "3 tenths". Some people also say "zero point three".

```check
(number
  (ask "In 0.6, what digit is in the tenths place?")
  (answer 6)
  (wrong-if 0 "0 is in the ones place, before the decimal point.")
  (hint "Look just after the decimal point."))
```

---

## From tenths to a decimal

Write a 0 in the ones place, then the decimal point, then the number
of tenths. Move the slider.

```figure
(define t (slider 't 0 9 4 "Tenths" 1))
(m4p3-tenths 30 30 260 36 t 'warm)
(math 110 125 (m4p3-s t 10) 24)
(text 220 132 (string-append "0." (fmt t 0)) 'centre 'big 'bold)
```

```check
(text
  (ask "Write" (math "9/10") "as a decimal.")
  (accept "0.9") (accept ".9") (accept "0.90") (accept ".90")
  (wrong-if "9" "9 is 9 wholes. 9 tenths go after the decimal point: 0.9.")
  (wrong-if "0.09" "0.09 is 9 hundredths. Tenths are the first place after the decimal point.")
  (hint "0, the decimal point, then the tenths."))
```

---

## Worked example

```example
(example
  (problem "Write 2/10 as a decimal and read it.")
  (step "There are 0 wholes: write 0 in the ones place.")
  (step "Write the decimal point, then 2 in the tenths place.")
  (answer "2/10 = 0.2, read \"2 tenths\"."))
```

```example
(example
  (problem "Write 0.5 as a fraction.")
  (step "The 5 is in the tenths place.")
  (step (fraction (ask "So 0.5 = ? Write it in tenths.")
    (answer 5 10) (true "0.5 = 5/10")
    (wrong-if (5 100) "The 5 is in the first place after the decimal point: tenths.")))
  (answer "0.5 = 5/10."))
```

---

## Practice

```check
(text
  (ask "Write" (math "1/10") "as a decimal.")
  (accept "0.1") (accept ".1") (accept "0.10") (accept ".10")
  (wrong-if "1.0" "1.0 is 1 whole. 1 tenth is 0.1.")
  (wrong-if "0.01" "0.01 is 1 hundredth, a tenth of a tenth.")
  (hint "0, the decimal point, then 1."))
```

```check
(fraction
  (ask "Write 0.8 as a fraction in tenths.")
  (answer 8 10) (true "0.8 = 8/10")
  (wrong-if (8 100) "The 8 is just after the decimal point, so it is tenths.")
  (wrong-if (1 8) "0.8 is 8 tenths, not 1 eighth.")
  (hint "The first place after the decimal point is tenths."))
```

---

```check
(choice
  (ask "How do you read 0.4?")
  (right "4 tenths")
  (wrong "4" "0.4 is less than 1. The 4 is in the tenths place.")
  (wrong "4 hundredths" "Hundredths are the second place after the decimal point. 0.4 has one place: tenths.")
  (hint "Which place is the 4 in?"))
```

So: tenths can be written as a decimal, with the tenths digit just
after the decimal point: $3/10 = 0.3$.

# Lecture

## A new way to write tenths

Here is a strip cut into 10 equal parts. Each part is 1 tenth.

3 parts are shaded. You know how to write that: 3 tenths, with a 3 on
top and a 10 below.

Today you learn a new way to write it: 0.3. It is called a decimal.

Both ways mean the same thing: 3 tenths.

```figure
(still (m4p3-tenths 30 40 260 40 0 'warm))
(m4p3-tenths 30 40 260 40 (if (>= (said) 1) 3 0) 'warm)
(if (>= (said) 1) (math 100 140 "3/10" 24))
(if (>= (said) 2)
  (begin
    (text 160 147 "=" 'centre 'big)
    (text 220 150 "0.3" 'centre 'big 'bold)))
(if (>= (said) 3) (caption "3 tenths, two ways"))
```

---

## Places get smaller

Think of how we write numbers. In 52, the 5 means 5 tens. The 2 means
2 ones.

Each place is worth 10 times the place to its right. 10 ones make a
ten.

So what comes after the ones? A place for small parts, where 10 of
them make a one. That is the tenths place. 10 tenths make a one.

```figure
(still
  (frame 30 50 80 60 'ink 1.5) (frame 30 50 80 22 'ink 1.5)
  (frame 120 50 80 60 'ink 1.5) (frame 120 50 80 22 'ink 1.5)
  (text 70 66 "tens" 'centre 'small)
  (text 160 66 "ones" 'centre 'small))
(text 70 102 "5" 'centre 'big 'bold)
(text 160 102 "2" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (arrow 150 130 80 130 'ink 1.5)
    (text 115 148 "10 times bigger" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 210 50 80 60 'warm 2)
    (frame 210 50 80 22 'warm 2)
    (text 250 66 "tenths" 'centre 'small 'bold)
    (circle 205 100 4 'ink)
    (text 160 200 "10 tenths make 1 one" 'centre 'body)))
```

---

## The decimal point

The dot is called the decimal point. It sits just after the ones
place.

Wholes go on the left of the point. Parts of a whole go on the right.

The digit just after the point is the tenths. So 0.3 is 0 ones and 3
tenths.

```figure
(still (m4p3-place 40 50 "0" "3" ""))
(if (>= (said) 0) (arrow 112 150 112 108 'warm 2))
(if (>= (said) 0) (text 112 166 "decimal point" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 72 195 "wholes" 'centre 'small)
    (text 200 195 "parts of a whole" 'centre 'small)))
(if (>= (said) 2) (caption "0 ones, 3 tenths: 0.3"))
```

---

## Reading a decimal

How do you say 0.3? You can say "3 tenths". That tells you just what
it means.

Some people say "zero point three". That is fine too.

But it is not "three". 0.3 is less than 1. It is only 3 small parts of
a whole.

```figure
(still (text 160 60 "0.3" 'centre 'big 'bold))
(text 160 110 "\"3 tenths\"" 'centre 'body)
(if (>= (said) 1) (text 160 140 "\"zero point three\"" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 175 "less than 1" 'centre 'small 'bold)
    (m4p3-tenths 60 190 200 24 3 'warm)))
```

---

## Counting in tenths

Write a 0 in the ones place. Then the decimal point. Then the number
of tenths.

Watch it count: 0.1, 0.2, 0.3, and up to 0.9.

Then one more tenth fills the strip. 10 tenths is 1 whole, and you
write it as 1.0, or just 1.

```figure
(define t (min 10 (+ 1 (floor (modulo (seconds) 12)))))
(m4p3-tenths 30 30 260 36 t 'warm)
(math 110 125 (m4p3-s t 10) 24)
(text 160 132 "=" 'centre 'big)
(text 220 132 (if (= t 10) "1.0" (string-append "0." (fmt t 0))) 'centre 'big 'bold)
(if (>= (said) 2) (text 160 200 "10 tenths = 1 whole" 'centre 'body 'bold))
```

---

## A mistake to watch for

Where does the 7 go for 7 tenths?

Not 7.0. That 7 is in the ones place, so it means 7 wholes.

Not 0.07 either. There, the 7 is one place too far to the right. That
means 7 hundredths.

7 tenths is 0.7: the 7 right after the point.

```figure
(still (text 160 40 "7 tenths?" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 90 "7.0 = 7 wholes" 'centre 'body))
(if (>= (said) 2) (text 160 130 "0.07 = 7 hundredths" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 175 "0.7 = 7 tenths" 'centre 'big 'bold)
    (m4p3-tenths 60 195 200 22 7 'warm)))
```

---

## An example, slowly

Write 2 tenths as a decimal.

There are no wholes. So write 0 in the ones place.

Write the decimal point. Then write 2 in the tenths place.

You get 0.2. You read it as "2 tenths".

It works the other way too. In 0.5, the 5 is in the tenths place. So
it means 5 tenths.

```figure
(still (math 160 40 "2/10" 26))
(m4p3-place 40 70 (if (>= (said) 1) "0" "") (if (>= (said) 2) "2" "") "")
(if (>= (said) 3) (text 160 170 "0.2: \"2 tenths\"" 'centre 'body 'bold))
(if (>= (said) 4) (math 160 210 "0.5 = 5/10" 22))
```

---

## Dimes

You see tenths in money. A dime is 10 cents. 10 dimes make a dollar.

So a dime is 1 tenth of a dollar.

3 dimes are 3 tenths of a dollar. You can write that as 0.30 dollars,
with a 3 in the tenths place.

```figure
(define k (if (>= (said) 2) 3 (if (>= (said) 1) 1 0)))
(for-range 0 10
  (lambda (i)
    (circle (+ 34 (* 28 i)) 70 11 (if (< i k) 'warm 'paper))
    (ring (+ 34 (* 28 i)) 70 11 'ink 1)))
(text 160 40 "10 dimes = 1 dollar" 'centre 'small)
(if (>= (said) 1) (text 160 120 "1 dime = 1/10 of a dollar" 'centre 'small))
(if (>= (said) 2) (text 160 170 "$0.30" 'centre 'big 'bold))
```

---

## In short

A decimal is another way to write parts of a whole.

The decimal point comes after the ones. The first place after it is
tenths.

So 3 tenths is 0.3, and 0.3 is 3 tenths.

```figure
(still (math 160 50 "3/10 = 0.3" 26))
(if (>= (said) 1) (m4p3-place 40 90 "0" "3" ""))
(if (>= (said) 2) (m4p3-tenths 60 185 200 24 3 'warm))
```
