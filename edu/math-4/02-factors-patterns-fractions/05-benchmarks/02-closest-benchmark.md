# The closest benchmark

```lesson
(objective "Tell whether a fraction is closest to 0, 1/2 or 1 on a number line.")
(standards "4.NF.A.2")
(minutes 20)
```

You can tell whether a fraction is closest to 0, $1/2$ or 1.

On a number line from 0 to 1, 0 is at the start. $1/2$ is in the
middle, and 1 is at the end. Move the point. Which benchmark is it
nearest?

```figure
(define k (slider 'k 0 12 2 "Twelfths" 1))
(m4p2-line 30 290 110 1 12 'none)
(for-each (lambda (v) (line (nl-x v) 92 (nl-x v) 128 'ink 2.5)) '(0 0.5 1))
(text 30 150 "0" 'centre 'body)
(math 160 158 "1/2" 18)
(text 290 150 "1" 'centre 'body)
(nl-mark (/ k 12) 'warm)
(math (nl-x (/ k 12)) 78 (m4p2-s k 12) 16)
(label 160 205 (cond ((< k 3) "closest to 0") ((= k 3) "halfway between 0 and 1/2")
                     ((< k 9) "closest to 1/2") ((= k 9) "halfway between 1/2 and 1")
                     (else "closest to 1")) 'body 'bold)
```

```check
(choice
  (ask "Which benchmark is" (math "1/10") "closest to?")
  (right "0")
  (wrong "1"
    "1/10 has a 1 in it, but it is only 1 small part. It is just after 0 on the line.")
  (wrong "1/2"
    "1/2 is 5/10. 1/10 is 4 tenths away from it, but only 1 tenth from 0.")
  (hint "Where is 1 tenth on a line from 0 to 1?"))
```

---

## Without a line

Look at the numerator and the denominator:

- a small numerator, far less than half the denominator: close to 0;
- a numerator near half the denominator: close to $1/2$;
- a numerator almost as big as the denominator: close to 1.

```check
(choice
  (ask "Which benchmark is" (math "9/10") "closest to?")
  (right "1" (true "1 - 9/10 = 1/10"))
  (wrong "1/2"
    "Half of 10 is 5. 9 is far past it. 9/10 is just 1 tenth from 1.")
  (wrong "0"
    "9/10 has 9 of the 10 parts. It is near the end of the line, not the start.")
  (hint "How many tenths is 9/10 from 1?"))
```

---

## Close to a half

$5/12$ and $7/12$ are each just 1 twelfth from $6/12$, which is $1/2$.
$4/10$ is 1 tenth from $5/10$. They are all close to $1/2$.

```check
(choice
  (ask "Which fraction is closest to" (math "1/2") "?")
  (right "5/12" (true "6/12 - 5/12 = 1/12"))
  (wrong "1/12"
    "1/12 is close to 0. It is 5 twelfths from 1/2.")
  (wrong "11/12"
    "11/12 is close to 1. It is 5 twelfths from 1/2.")
  (hint "1/2 = 6/12. Which numerator is closest to 6?"))
```

---

## Halfway

$1/4$ is exactly halfway between 0 and $1/2$. $3/4$ is exactly halfway
between $1/2$ and 1. Such a fraction is not closer to either one.

```check
(choice
  (ask "Where is" (math "3/12") "?")
  (right "Halfway between 0 and 1/2" (true "3/12 = 1/4"))
  (wrong "Closest to 0"
    "3/12 is 3 twelfths from 0, and 1/2 = 6/12 is also 3 twelfths away. It is halfway.")
  (wrong "Closest to 1/2"
    "3/12 is 3 twelfths from 1/2, and also 3 twelfths from 0. It is halfway.")
  (hint "Set the slider to 3."))
```

---

## Worked example

```example
(example
  (problem "Is 2/10 closest to 0, 1/2 or 1?")
  (step "2/10 is 2 tenths from 0.")
  (step "1/2 = 5/10, so 2/10 is 3 tenths from 1/2.")
  (step "2 tenths is less than 3 tenths.")
  (answer "2/10 is closest to 0."))
```

```example
(example
  (problem "Is 5/6 closest to 0, 1/2 or 1?")
  (step "5/6 is 1 sixth from 1.")
  (step "1/2 = 3/6, so 5/6 is 2 sixths from 1/2.")
  (step (choice (ask "Which is closer?")
    (right "1: it is 1 sixth away")
    (wrong "1/2: it is 2 sixths away"
      "2 sixths is farther than 1 sixth. The closer benchmark is 1.")))
  (answer "5/6 is closest to 1."))
```

---

## Practice

```check
(choice
  (ask "Which benchmark is" (math "1/8") "closest to?")
  (right "0" (true "1/8 < 3/8"))
  (wrong "1/2"
    "1/2 is 4/8. 1/8 is 3 eighths from it, but only 1 eighth from 0.")
  (wrong "1"
    "1/8 is the first eighth after 0. It is 7 eighths from 1.")
  (hint "1/2 = 4/8. Is 1 nearer to 0 or to 4?"))
```

```check
(choice
  (ask "Which benchmark is" (math "4/6") "closest to?")
  (right "1/2" (true "4/6 - 3/6 = 1/6"))
  (wrong "1"
    "4/6 is 2 sixths from 1, but only 1 sixth from 1/2 = 3/6.")
  (wrong "0"
    "4/6 is more than half of the whole. It is far from 0.")
  (hint "1/2 = 3/6. How far is 4/6 from 3/6? From 6/6?"))
```

---

```check
(choice
  (ask "Which fraction is closest to 1?")
  (right "11/12" (true "1 - 11/12 = 1/12"))
  (wrong "7/12"
    "7/12 is 5 twelfths from 1, but only 1 twelfth from 1/2.")
  (wrong "1/12"
    "1/12 has a 1 on top, but it is just after 0. It is 11 twelfths from 1.")
  (hint "Which one is missing the fewest twelfths?"))
```

```check
(choice
  (ask "Which benchmark is" (math "6/10") "closest to?")
  (right "1/2" (true "6/10 - 5/10 = 1/10"))
  (wrong "1"
    "6/10 is 4 tenths from 1, but only 1 tenth from 1/2 = 5/10.")
  (wrong "0"
    "6/10 is more than half. It is 6 tenths from 0.")
  (hint "1/2 = 5/10."))
```

So: find how far a fraction is from 0, $1/2$ and 1. The nearest is its
closest benchmark.

# Lecture

## Three signposts

Last time, you held fractions up against one half. Now add two more benchmarks: 0 and 1.

On a number line from 0 to 1, 0 is at the start. One half is in the middle. And 1 is at the end.

Every fraction from 0 to 1 sits somewhere between them. Which one is it closest to?

```figure
(still
  (line 22 110 298 110 'ink 1.5)
  (for-each (lambda (x) (line x 92 x 128 'ink 2.5)) '(30 160 290))
  (text 30 150 "0" 'centre 'body)
  (math 160 158 "1/2" 18)
  (text 290 150 "1" 'centre 'body))
(if (>= (said) 2)
  (let ((v (+ 0.5 (* 0.45 (sin (* 0.7 (seconds)))))))
    (circle (+ 30 (* 260 v)) 110 5 'warm)
    (text 160 205 "closest to which?" 'centre 'body 'bold)))
```

---

## How far is it?

To find the closest benchmark, measure. How far is the fraction from each one?

Take 2 tenths. It is 2 tenths from 0.

One half is 5 tenths. So 2 tenths is 3 tenths away from one half.

Being 2 tenths away is closer than 3 tenths away. So 2 tenths is closest to 0.

```figure
(m4p2-line 30 290 110 1 10 'none)
(for-each (lambda (x) (line x 92 x 128 'ink 2.5)) '(30 160 290))
(text 30 150 "0" 'centre 'body)
(math 160 158 "1/2" 18)
(text 290 150 "1" 'centre 'body)
(nl-mark 0.2 'warm)
(math 82 78 "2/10" 16)
(if (= (said) 0) (text 160 40 "how far from each?" 'centre 'body))
(if (>= (said) 1)
  (begin
    (line 30 175 82 175 'ink 2)
    (text 56 192 "2 tenths" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 82 175 160 175 'ink 2)
    (line 82 169 82 181 'ink 1.5)
    (text 121 192 "3 tenths" 'centre 'small)))
(if (>= (said) 3) (text 160 212 "closest to 0" 'centre 'body 'bold))
```

---

## Close to a half

Some fractions sit near the middle. 5 twelfths and 7 twelfths are each 1 twelfth from 6 twelfths.

And 6 twelfths is one half. So both are close to one half.

Now try tenths. 4 tenths is just 1 tenth from 5 tenths, which is one half. So it is close to one half too.

```figure
(define b (if (>= (said) 2) 10 12))
(m4p2-line 30 290 110 1 b 'none)
(for-each (lambda (x) (line x 92 x 128 'ink 2.5)) '(30 160 290))
(text 30 150 "0" 'centre 'body)
(math 160 158 "1/2" 18)
(text 290 150 "1" 'centre 'body)
(if (< (said) 2)
  (begin
    (nl-mark (/ 5 12) 'warm)
    (nl-mark (/ 7 12) 'warm)
    (math (nl-x (/ 5 12)) 78 "5/12" 16)
    (math (nl-x (/ 7 12)) 78 "7/12" 16)))
(if (= (said) 1) (text 160 205 "6/12 = 1/2" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (nl-mark 0.4 'warm)
    (math (nl-x 0.4) 78 "4/10" 16)
    (text 160 205 "1 tenth from 5/10" 'centre 'body 'bold)))
```

---

## Without a line

You can also tell without a line. Look at the numerator and the denominator.

A numerator far less than half the denominator is close to 0, like 1 tenth.

A numerator almost as big as the denominator is close to 1. Take 9 tenths: it is just 1 tenth short.

A numerator near half the denominator is close to one half, like 5 twelfths.

```figure
(if (>= (said) 1)
  (begin
    (frac-bar-at 70 40 160 28 10 1 'warm)
    (math 45 62 "1/10" 16)
    (text 290 59 "near 0" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (frac-bar-at 70 95 160 28 10 9 'warm)
    (math 45 117 "9/10" 16)
    (text 290 114 "near 1" 'right 'small 'bold)))
(if (>= (said) 3)
  (begin
    (frac-bar-at 70 150 160 28 12 5 'warm)
    (math 45 172 "5/12" 16)
    (text 290 169 "near 1/2" 'right 'small 'bold)))
(if (= (said) 0) (text 160 110 "top and bottom" 'centre 'big 'bold))
```

---

## Halfway

Some fractions are not closer to either side. 1 fourth is exactly halfway between 0 and one half.

And 3 fourths is exactly halfway between one half and 1.

Cut the line into twelfths. 3 twelfths is the same point as 1 fourth. It is 3 twelfths from 0, and 3 twelfths from one half.

```figure
(define b (if (>= (said) 2) 12 4))
(m4p2-line 30 290 110 1 b 'none)
(for-each (lambda (x) (line x 92 x 128 'ink 2.5)) '(30 160 290))
(text 30 150 "0" 'centre 'body)
(math 160 158 "1/2" 18)
(text 290 150 "1" 'centre 'body)
(nl-mark 0.25 'warm)
(math 95 78 (if (>= (said) 2) "3/12" "1/4") 16)
(arrow 95 178 34 178 'ink 1.5)
(arrow 95 178 156 178 'ink 1.5)
(text 95 195 "same" 'centre 'small)
(if (= (said) 1)
  (begin
    (nl-mark 0.75 'warm)
    (math 225 78 "3/4" 16)
    (arrow 225 178 164 178 'ink 1.5)
    (arrow 225 178 286 178 'ink 1.5)
    (text 225 195 "same" 'centre 'small)))
(if (>= (said) 2) (text 160 213 "3 twelfths each way" 'centre 'body 'bold))
```

---

## A common mistake

Here is a slip people make. They look only at the top number.

1 sixth has a 1 on top. So some people say it is close to 1.

But 1 sixth is one small part. It sits just after 0. It is 5 sixths away from 1.

Always look at both numbers. How much of the whole is it?

```figure
(m4p2-line 30 290 110 1 6 'none)
(for-each (lambda (x) (line x 92 x 128 'ink 2.5)) '(30 160 290))
(text 30 150 "0" 'centre 'body)
(math 160 158 "1/2" 18)
(text 290 150 "1" 'centre 'body)
(nl-mark (/ 1 6) 'warm)
(math 73 78 "1/6" 16)
(if (>= (said) 1) (text 160 40 "1 on top: close to 1?" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line 62 35 258 35 'ink 2)
    (line 30 175 73 175 'ink 2)
    (text 52 192 "1 sixth" 'centre 'small)
    (line 73 175 290 175 'ink 2)
    (text 190 192 "5 sixths from 1" 'centre 'small)))
(if (>= (said) 3) (text 160 212 "closest to 0" 'centre 'body 'bold))
```

---

## An example, slowly

Is 5 sixths closest to 0, one half or 1?

Cut the line into sixths, and count 5 jumps from 0. The point is 1 sixth from 1.

One half is 3 sixths. So 5 sixths is 2 sixths from one half.

Being 1 sixth away is closer than 2 sixths away. So 5 sixths is closest to 1.

```figure
(define n (if (>= (said) 2) 5 (if (= (said) 1) (min 5 (floor (* 1.5 (seconds)))) 0)))
(m4p2-line 30 290 110 1 6 'none)
(for-each (lambda (x) (line x 92 x 128 'ink 2.5)) '(30 160 290))
(text 30 150 "0" 'centre 'body)
(math 160 158 "1/2" 18)
(text 290 150 "1" 'centre 'body)
(text 160 40 "5/6: closest to 0, 1/2 or 1?" 'centre 'body)
(for-range 0 n (lambda (i) (nl-jump (/ i 6) (/ (+ i 1) 6) 'warm)))
(if (= n 5)
  (begin
    (nl-mark (/ 5 6) 'ink)
    (line 247 175 290 175 'ink 2)
    (text 268 192 "1 sixth" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 160 175 247 175 'ink 2)
    (line 247 169 247 181 'ink 1.5)
    (text 203 192 "2 sixths" 'centre 'small)))
(if (>= (said) 3) (text 160 212 "closest to 1" 'centre 'body 'bold))
```

---

## Everyday benchmarks

You use benchmarks without thinking. A tank that is 7 eighths full is nearly full: close to 1.

A glass with 1 tenth of its juice left is nearly empty: close to 0.

And with 4 tenths of a race to go, you have about half the race left.

```figure
(frac-bar-at 80 40 150 26 8 7 'warm)
(math 45 60 "7/8" 16)
(text 290 58 "near 1" 'right 'small 'bold)
(if (>= (said) 1)
  (begin
    (frac-bar-at 80 95 150 26 10 1 'warm)
    (math 45 115 "1/10" 16)
    (text 290 113 "near 0" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (frac-bar-at 80 150 150 26 10 4 'warm)
    (math 45 170 "4/10" 16)
    (text 290 168 "near 1/2" 'right 'small 'bold)))
```

---

## In short

To find the closest benchmark, think of 0, one half and 1 on a number line.

Find how far the fraction is from each one. The nearest is its closest benchmark.

Some fractions, like 1 fourth, are exactly halfway. Next, you will practice.

```figure
(still
  (line 22 110 298 110 'ink 1.5)
  (for-each (lambda (x) (line x 92 x 128 'ink 2.5)) '(30 160 290))
  (text 30 150 "0" 'centre 'body)
  (math 160 158 "1/2" 18)
  (text 290 150 "1" 'centre 'body))
(if (>= (said) 1) (text 160 50 "how far from each?" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 200 "1/4 and 3/4: halfway" 'centre 'body))
```
