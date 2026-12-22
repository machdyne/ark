# The mean as a balance point

```lesson
(objective "Explain the mean as the balance point of a dot plot, where the distances of the values below it add up to the distances above it.")
(standards "6.SP.B.5c")
(minutes 25)
```

The mean is the point where a dot plot would balance, like a seesaw.

The data 2, 3, 3, 6, 11 have a sum of 25 and 5 values. So their mean is $25 ÷ 5 = 5$.

Move the slider. The figure adds up how far the values below the line are from it, and how far the values above it are.

```figure
(define p (slider 'p 0 12 3 "Balance point" 1))
(define d '(2 3 3 6 11))
(define (sumd f) (let loop ((l d) (s 0)) (if (pair? l) (loop (cdr l) (+ s (f (car l)))) s)))
(define L (sumd (lambda (v) (if (< v p) (- p v) 0))))
(define R (sumd (lambda (v) (if (> v p) (- v p) 0))))
(number-line 30 290 180 0 12 1 1)
(m6p4-dots d 'ink)
(line (nl-x p) 110 (nl-x p) 176 'cool 2)
(text 40 60 (string-append "distances below: " (fmt L 0)) 'small)
(text 40 84 (string-append "distances above: " (fmt R 0)) 'small)
```

```check
(number
  (ask "Move the line until the distances below and above are equal. Where is the line?")
  (answer 5) (from "(2 + 3 + 3 + 6 + 11) / 5")
  (wrong-if 3 "At 3, the distances below add to 1 and above to 11. Move right until they match.")
  (wrong-if 6.5 "6.5 is halfway between 2 and 11. The balance point weighs every dot: it is at 5.")
  (hint "Try the mean, 25 ÷ 5."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.B.5c: give quantitative measures of center (median and/or mean)")
```

---

## Distances balance

At the mean, 5:

- below: 2 is 3 away, and each 3 is 2 away: $3 + 2 + 2 = 7$;
- above: 6 is 1 away, and 11 is 6 away: $1 + 6 = 7$.

The distances below the mean always add up to the distances above it. That is why the mean is the balance point.

```check
(number
  (ask "The mean of 1, 4, 4, 7 is 4. What do the distances of the values above 4 add up to?")
  (answer 3) (from "7 - 4")
  (wrong-if 0 "The two 4s are 0 away, but 7 is above the mean. It is 7 - 4 = 3 away.")
  (wrong-if 7 "7 is the value. Its distance from the mean is 7 - 4.")
  (hint "Only 7 is above 4."))
```

---

## Testing a mean

If the distances do not balance, the number is not the mean. The mean moves toward the side with more distance.

```check
(choice
  (ask "Is 6 the mean of 2, 5, 8, 9?")
  (right "Yes: below, 4 + 1 = 5; above, 2 + 3 = 5." (true "(2 + 5 + 8 + 9) / 4 = 6"))
  (wrong "No: 6 is not one of the values." "The mean need not be a value. The distances balance at 6, and 24 ÷ 4 = 6.")
  (wrong "No: the median is 6.5, so the mean is too." "The median is the middle of the order; the mean balances the distances. Here they differ.")
  (hint "Add the distances below 6 and above 6."))
```

---

## A worked example

```example
(example
  (problem "Show that 14 is the mean of 10, 12, 15, 19.")
  (step "Below 14: 10 is 4 away and 12 is 2 away. 4 + 2 = 6.")
  (step "Above 14: 15 is 1 away and 19 is 5 away. 1 + 5 = 6.")
  (step "The distances balance, so 14 is the balance point.")
  (step "Check: (10 + 12 + 15 + 19) ÷ 4 = 56 ÷ 4 = 14.")
  (answer "14 is the mean."))
```

```check
(number
  (ask "The mean of 5, 7, 8, 12 is 8. What do the distances of the values below 8 add up to?")
  (answer 4) (from "(8 - 5) + (8 - 7)")
  (wrong-if 12 "12 is 5 + 7, the values. Find how far each is from 8: 3 and 1.")
  (hint "5 is 3 away; 7 is 1 away."))
```

---

## Practice

```check
(choice
  (ask "At 3, the distances below add to 2 and the distances above add to 10. Where is the mean?")
  (right "Above 3: the side with more distance pulls it that way.")
  (wrong "Below 3" "More distance is above 3, so the balance point is to the right of 3.")
  (wrong "At 3" "At the mean, the two sums are equal. 2 and 10 are not.")
  (hint "A seesaw tips toward the heavier side."))
```

```check
(number
  (ask "The values below the mean of a data set are 2 and 3 units from it. Only one value is above the mean. How far above the mean is it?")
  (answer 5) (unit "units") (from "2 + 3")
  (wrong-if 3 "The distances above must add to the distances below: 2 + 3 = 5.")
  (hint "The distances balance."))
```

The mean is the balance point of the data: the distances below it add up to the distances above it.

# Lecture

## Another picture of the mean

Last time, you found the mean by sharing equally. Add up the values,
and divide by how many there are.

Here is another way to picture it. Take the values 2, 3, 3, 6 and 11.
Think of their dot plot as a seesaw, with each dot a small weight, all
the same.

Where would you put the support, so that the seesaw balances? That
point is the mean.

```figure
(still (text 160 45 "the mean: share equally" 'centre 'body))
(if (>= (said) 1)
  (begin
    (number-line 30 290 170 0 12 1 1)
    (m6p4-dots '(2 3 3 6 11) 'ink)))
(if (>= (said) 2)
  (begin
    (poly '(138 192 129 206 147 206) 'warm)
    (text 160 90 "where does it balance?" 'centre 'body 'bold)))
```

---

## Try a support

Put the support at 3. The seesaw tips to the right. The dots on the
right are far out, so they pull harder.

Move the support to 8. Now it tips to the left.

At 5, it balances. And 5 is the mean: the sum is 25, and 25 divided by
5 is 5.

```figure
(define p (cond ((>= (said) 2) 5) ((>= (said) 1) 8) (else 3)))
(define vals '(2 3 3 6 11))
(define js '(0 0 1 0 0))
(define T (let loop ((l vals) (s 0)) (if (pair? l) (loop (cdr l) (+ s (- (car l) p))) s)))
(define a (clamp (* 0.02 T) -0.25 0.25))
(define ca (cos a))
(define sa (sin a))
(define X0 (+ 40 (* 20 p)))
(define (bx v) (+ X0 (* (- v p) 20 ca)))
(define (by v) (+ 150 (* (- v p) 20 sa)))
(line (bx 0) (by 0) (bx 12) (by 12) 'ink 3)
(poly (list X0 152 (- X0 10) 172 (+ X0 10) 172) 'grey)
(for-range 0 5 (lambda (i)
  (let ((v (list-ref vals i)) (j (list-ref js i)))
    (circle (+ (bx v) (* sa (+ 10 (* 11 j)))) (- (by v) (* ca (+ 10 (* 11 j)))) 4.5 'ink))))
(for-range 0 4 (lambda (i)
  (let ((v (list-ref '(2 3 6 11) i)))
    (text (bx v) (+ (by v) 16) (fmt v 0) 'centre 'small))))
(text 160 40 (string-append "support at " (fmt p 0)) 'centre 'body 'bold)
(text 160 62 (cond ((> T 0) "it tips to the right") ((< T 0) "it tips to the left") (else "it balances")) 'centre 'small)
(if (>= (said) 2) (text 160 210 "the mean: 25 ÷ 5 = 5" 'centre 'body 'bold))
```

---

## The distances balance

Why does it balance at 5? Look at how far each value is from 5.

Below 5: 2 is 3 away, and each 3 is 2 away. That is 3 plus 2 plus 2,
which is 7.

Above 5: 6 is 1 away, and 11 is 6 away. That is 1 plus 6, which is
also 7.

The distances below the mean always add up to the distances above it.
That is why the mean is the balance point.

```figure
(still
  (number-line 30 290 180 0 12 1 1)
  (m6p4-dots '(2 3 3 6 11) 'ink)
  (line 138 128 138 176 'grey 2))
(if (>= (said) 1)
  (begin
    (line 73 120 138 120 'warm 3)
    (line 95 102 138 102 'warm 3)
    (line 95 84 138 84 'warm 3)
    (text 106 116 "3" 'centre 'small 'bold)
    (text 117 98 "2" 'centre 'small 'bold)
    (text 117 80 "2" 'centre 'small 'bold)
    (text 95 50 "below: 3 + 2 + 2 = 7" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 138 120 160 120 'cool 3)
    (line 138 102 268 102 'cool 3)
    (text 149 116 "1" 'centre 'small 'bold)
    (text 203 98 "6" 'centre 'small 'bold)
    (text 230 50 "above: 1 + 6 = 7" 'centre 'small)))
(if (>= (said) 3) (text 160 214 "7 below, 7 above: balanced" 'centre 'small 'bold))
```

---

## Testing a guess

You can use this to test a guess. Is 4 the mean of 2, 3, 3, 6 and 11?

Below 4: 2 is 2 away, and each 3 is 1 away. That adds up to 4. Above
4: 6 is 2 away, and 11 is 7 away. That adds up to 9.

4 and 9 do not balance, so 4 is not the mean. There is more distance
above, so the mean is to the right of 4.

```figure
(still
  (number-line 30 290 180 0 12 1 1)
  (m6p4-dots '(2 3 3 6 11) 'ink)
  (line 117 110 117 176 'grey 2)
  (text 117 100 "4?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 80 60 "below: 4" 'centre 'small)
    (text 240 60 "above: 9" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 122 140 160 140 'warm 2)
    (text 160 214 "not balanced: the mean is right of 4" 'centre 'small 'bold)))
```

---

## Not the middle of the ends

Here is a common slip. Halfway between the least value, 2, and the
greatest, 11, is 6.5. But 6.5 is not the mean.

The balance point depends on every dot, not just the two ends. The
three dots at 2 and 3 pull it to the left.

The median, 3, is not the mean either. The far dot at 11 pulls the
mean to the right of it.

```figure
(still
  (number-line 30 290 180 0 12 1 1)
  (m6p4-dots '(2 3 3 6 11) 'ink))
(line 171 94 171 176 'bad 2)
(text 171 88 "6.5: no" 'centre 'small)
(if (>= (said) 1)
  (begin
    (line 138 114 138 176 'cool 2)
    (text 138 108 "mean 5" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 95 74 95 145 'grey 2)
    (text 95 68 "median 3" 'centre 'small)))
```

---

## An example, slowly

Here is one to do slowly. Show that 14 is the mean of 10, 12, 15
and 19.

Below 14: 10 is 4 away, and 12 is 2 away. 4 plus 2 is 6.

Above 14: 15 is 1 away, and 19 is 5 away. 1 plus 5 is 6.

The distances balance, so 14 is the balance point. Check: the sum is
56, and 56 divided by 4 is 14.

```figure
(still
  (number-line 30 290 180 8 20 1 1)
  (m6p4-dots '(10 12 15 19) 'ink)
  (line 160 120 160 176 'grey 2)
  (text 160 112 "14?" 'centre 'body 'bold))
(if (>= (said) 1) (text 85 60 "below: 4 + 2 = 6" 'centre 'small))
(if (>= (said) 2) (text 235 60 "above: 1 + 5 = 6" 'centre 'small))
(if (>= (said) 3) (text 160 214 "balanced; 56 ÷ 4 = 14" 'centre 'small 'bold))
```

---

## A missing value

Balance can also find a missing value. The mean of 4 scores is 10.
Three of them are 7, 9 and 12. What is the fourth?

Below 10: 7 is 3 away, and 9 is 1 away. That is 4 in all.

Above 10, 12 is only 2 away. So the fourth score must be above 10, and
2 away, to make 4 on that side too. It is 12.

Check: 7 plus 9 plus 12 plus 12 is 40, and 40 divided by 4 is 10.

```figure
(still
  (line 160 120 160 176 'grey 2)
  (text 160 112 "mean 10" 'centre 'small 'bold))
(number-line 30 290 180 4 16 1 1)
(m6p4-dots (if (>= (said) 2) '(7 9 12 12) '(7 9 12)) 'ink)
(if (>= (said) 1) (text 85 60 "below: 3 + 1 = 4" 'centre 'small))
(if (>= (said) 2) (text 235 60 "above: 2 + 2 = 4" 'centre 'small))
(if (>= (said) 3) (text 160 214 "40 ÷ 4 = 10" 'centre 'small 'bold))
```

---

## In short

The mean is the balance point of a dot plot.

At the mean, the distances of the values below it add up to the
distances of the values above it.

If the distances do not balance, the mean is on the side with more
distance.

```figure
(still
  (line 40 150 280 150 'ink 3)
  (poly '(140 152 130 172 150 172) 'grey)
  (for-range 0 4 (lambda (i) (circle (+ 40 (* 20 (list-ref '(2 3 6 11) i))) 140 4.5 'ink)))
  (circle 100 129 4.5 'ink)
  (text 160 45 "the balance point" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 80 "distances below = distances above" 'centre 'small))
(if (>= (said) 2) (text 160 205 "not balanced? move toward more" 'centre 'small))
```
