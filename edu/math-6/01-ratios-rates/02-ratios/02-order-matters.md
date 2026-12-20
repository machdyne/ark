# The order matters

```lesson
(objective "Write a ratio in the order the words name the quantities, and explain why 2 : 3 and 3 : 2 describe different situations.")
(standards "6.RP.A.1")
(minutes 20)
```

A ratio's numbers go in the same order as the quantities the words
name.

"The ratio of cats to dogs is 2 : 3" names cats first, so 2 is cats.
"The ratio of dogs to cats" names dogs first: it is 3 : 2.

Both describe the same shelter, because each says which quantity comes
first. Trouble starts when the order of the numbers does not match the
order of the words.

```check
(text
  (ask "A shelter has 2 cats for every 3 dogs. Write the ratio of dogs to cats, such as 4:5.")
  (accept "3:2") (accept "3 : 2") (accept "3 to 2")
  (wrong-if "2:3" "That is cats to dogs. The question names dogs first, so the dogs' number, 3, comes first.")
  (hint "Which animal does the question name first?"))
```

---

## Different situations

Now take the words as fixed: "cats to dogs". Then 2 : 3 and 3 : 2 are
different shelters.

- Cats to dogs 2 : 3: fewer cats than dogs.
- Cats to dogs 3 : 2: more cats than dogs.

```figure
(m6p1-tapes 110 36 30 '(("cats" 2 "") ("dogs" 3 "")))
(label 160 22 "cats to dogs 2 : 3" 'small 'bold)
(m6p1-tapes 110 136 30 '(("cats" 3 "") ("dogs" 2 "")))
(label 160 122 "cats to dogs 3 : 2" 'small 'bold)
(caption "Same words, numbers swapped")
```

```check
(choice
  (ask "The ratio of boys to girls in a club is 3 : 2. Which is true?")
  (right "There are more boys than girls.")
  (wrong "There are more girls than boys." "The words name boys first, so 3 is the boys. For every 3 boys there are 2 girls.")
  (wrong "There are as many boys as girls." "3 and 2 are different, so the numbers are not equal.")
  (hint "The first number goes with the first quantity named."))
```

---

## Reading carefully

A question may name the quantities in a different order from the story.
Write the ratio in the order of the question, not of the story.

"A pond has 5 frogs and 8 ducks. What is the ratio of ducks to frogs?"
The answer is 8 : 5.

```check
(number
  (ask "A pond has 5 frogs and 8 ducks. In the ratio of ducks to frogs, what is the first number?")
  (answer 8) (from "16 ÷ 2")
  (wrong-if 5 "5 is the frogs. The question asks for ducks to frogs, so the ducks come first.")
  (hint "Which animal does the question name first?"))
```

---

## Worked example

```example
(example
  (problem "A recipe uses 4 cups of flour and 1 cup of sugar. What is the ratio of sugar to flour?")
  (step "The question names sugar first, then flour.")
  (step "Sugar: 1 cup. Flour: 4 cups.")
  (step "So the ratio of sugar to flour is 1 to 4.")
  (answer "1 : 4"))
```

Now one to finish: the same recipe, the other way round.

```check
(text
  (ask "Write the ratio of flour to sugar, such as 2:3.")
  (accept "4:1") (accept "4 : 1") (accept "4 to 1")
  (wrong-if "1:4" "That is sugar to flour. Flour is named first now.")
  (hint "Flour first: 4 cups."))
```

---

## Practice

```check
(choice
  (ask "A class has 12 girls and 10 boys. Which is the ratio of boys to girls?")
  (right "10 : 12")
  (wrong "12 : 10" "That is girls to boys. The question names boys first.")
  (wrong "10 : 22" "22 is the whole class. The question compares boys with girls.")
  (hint "Boys first."))
```

```check
(choice
  (ask "Mia says, \"The ratio of red to blue paint is 1 : 3, so there is more red.\" Is she right?")
  (right "No. 1 : 3 red to blue has 3 parts blue for every 1 part red, so more blue.")
  (wrong "Yes. Red is named first, so there is more of it." "Being named first does not make a quantity larger. The numbers say how much: 1 part red, 3 parts blue.")
  (hint "Which number goes with red?"))
```

---

```check
(text
  (ask "A farm has 7 hens for every 2 roosters. Write the ratio of roosters to hens, such as 4:5.")
  (accept "2:7") (accept "2 : 7") (accept "2 to 7")
  (wrong-if "7:2" "That is hens to roosters. The question names roosters first.")
  (wrong-if "2:9" "9 is all the birds. Compare roosters with hens.")
  (hint "Roosters first."))
```

So: write a ratio's numbers in the order the question names the quantities, because swapping them describes a different situation.

# Lecture

## Words and numbers together

Last time, a shelter had 2 cats for every 3 dogs. The ratio of cats to
dogs was 2 : 3.

You can say the same thing the other way round. The ratio of dogs to
cats is 3 : 2.

Both are true. When the words swap, the numbers swap with them. Each
number stays with its own animal.

```figure
(still
  (text 160 30 "circles: cats   squares: dogs" 'centre 'small)
  (m6p1-groups 132 50 1 2 3))
(text 160 130 "cats to dogs   2 : 3" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 160 "dogs to cats   3 : 2" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 200 "each number stays with its animal" 'centre 'small))
```

---

## Same words, swapped numbers

Now keep the words the same, and swap only the numbers. Here are cats
to dogs 2 : 3, and cats to dogs 3 : 2.

In the first shelter, there are fewer cats than dogs.

In the second, there are more cats than dogs. Same words, swapped
numbers: a different shelter.

So the numbers alone are not enough. You need the words as well, to
know which number goes with which amount.

```figure
(still
  (text 160 34 "cats to dogs" 'centre 'body 'bold)
  (text 100 62 "2 : 3" 'centre 'body 'bold)
  (m6p1-tapes 70 76 22 '(("cats" 2 "") ("dogs" 3 "")))
  (text 245 62 "3 : 2" 'centre 'body 'bold)
  (m6p1-tapes 216 76 22 '(("cats" 3 "") ("dogs" 2 ""))))
(if (>= (said) 1) (text 100 172 "fewer cats" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 245 172 "more cats" 'centre 'small)
    (text 160 206 "a different shelter" 'centre 'body 'bold)))
```

---

## Story order, question order

A question does not always name things in the same order as the story.
A pond has 4 frogs and 9 ducks. What is the ratio of ducks to frogs?

The story names the frogs first. The question names the ducks first.
Follow the question.

So the ducks' number comes first: 9. Then the frogs: 4. The ratio of
ducks to frogs is 9 : 4.

A good habit: read the words of the question, then write the numbers
in that same order.

```figure
(still
  (text 160 34 "a pond: 4 frogs, 9 ducks" 'centre 'small)
  (for-range 0 4 (lambda (i) (circle (+ 84 (* 20 i)) 64 7 'good)))
  (for-range 0 9 (lambda (i) (circle (+ 84 (* 20 i)) 92 7 'cool)))
  (text 70 68 "frogs" 'right 'small)
  (text 70 96 "ducks" 'right 'small))
(if (>= (said) 1) (text 160 140 "the question: ducks to frogs" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 184 "ducks to frogs   9 : 4" 'centre 'body 'bold))
```

---

## First is not more

Here is a slip to watch for. Someone says: "Yellow to blue paint is
1 : 4, so there is more yellow."

Being named first does not make an amount bigger. The numbers tell you
how much. The 1 goes with yellow, and the 4 goes with blue.

So there is more blue: for every 1 part of yellow, there are 4 parts
of blue.

```figure
(still
  (text 160 46 "yellow to blue   1 : 4" 'centre 'body 'bold)
  (m6p1-tapes 110 70 34 '(("yellow" 1 "") ("blue" 4 ""))))
(text 160 150 "more yellow?" 'centre 'small)
(if (>= (said) 1) (text 160 176 "named first is not more" 'centre 'small))
(if (>= (said) 2) (text 160 206 "for every 1 part yellow, 4 parts blue" 'centre 'small 'bold))
```

---

## Why it matters

Why care about the order? Think of a lemon drink. The recipe gives
lemon juice to water as 1 : 4.

That is 1 cup of juice for every 4 cups of water. It tastes just right.

Swap the numbers by mistake, and you get 4 cups of juice for every 1
cup of water. That drink is far too sour!

```figure
(define (glass x j)
  (frame x 60 50 120 'ink 2)
  (for-range 0 5 (lambda (k)
    (if (< k j) (rect x (- 156 (* 24 k)) 50 24 'warm))
    (frame x (- 156 (* 24 k)) 50 24 'ink 1))))
(still
  (text 160 30 "lemon juice to water" 'centre 'body 'bold)
  (glass 80 1)
  (text 105 50 "1 : 4" 'centre 'body 'bold)
  (text 72 172 "juice" 'right 'small)
  (text 72 112 "water" 'right 'small))
(if (>= (said) 1) (text 105 206 "just right" 'centre 'small))
(if (>= (said) 2)
  (begin
    (glass 190 4)
    (text 215 50 "4 : 1" 'centre 'body 'bold)
    (text 248 136 "juice" 'left 'small)
    (text 248 76 "water" 'left 'small)
    (text 215 206 "too sour!" 'centre 'small 'bold)))
```

---

## Say it as a sentence

Here is a way to keep the order straight. Say the ratio as a sentence,
with each number next to its word.

A farm has 5 goats for every 3 sheep. Someone asks for the ratio of
sheep to goats.

Start the sentence with sheep: for every 3 sheep, there are 5 goats.

Now read the numbers in that order. Sheep to goats is 3 : 5.

```figure
(still (text 160 40 "say it as a sentence" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 80 "5 goats for every 3 sheep" 'centre 'small)
    (text 160 102 "sheep to goats?" 'centre 'small)))
(if (>= (said) 2) (text 160 144 "for every 3 sheep, 5 goats" 'centre 'body))
(if (>= (said) 3) (text 160 190 "sheep to goats   3 : 5" 'centre 'body 'bold))
```

---

## An example, slowly

A bike rack holds 6 bikes and 5 scooters. What is the ratio of
scooters to bikes?

First, find the order. The question names scooters first, then bikes.

Next, find each number. There are 5 scooters and 6 bikes.

Write them in that order: 5 : 6, or 5 to 6. It is not 5 : 11, because
11 is all of them together.

Check with a sentence: for every 5 scooters, there are 6 bikes. There
are more bikes, and 6 is the bigger number. It fits.

```figure
(text 20 34 "6 bikes, 5 scooters" 'body 'bold)
(if (>= (said) 1) (text 20 66 "order: scooters, then bikes" 'body))
(if (>= (said) 2) (text 20 96 "scooters 5, bikes 6" 'body))
(if (>= (said) 3)
  (begin
    (text 20 132 "5 : 6" 'big 'bold)
    (text 90 132 "not 5 : 11 (that is all)" 'small)))
(if (>= (said) 4) (text 20 180 "for every 5 scooters, 6 bikes" 'body))
```

---

## In short

A ratio's numbers go in the order the question names the amounts.

Swap the words and the numbers together, and it says the same thing.
Swap only the numbers, and it is a different situation.

When you are unsure, say it as a sentence: for every 2 of this, 3 of
that.

```figure
(still (text 160 50 "named first, written first" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "swap both: the same story" 'centre 'small)
    (text 160 126 "swap only the numbers: a new one" 'centre 'small)))
(if (>= (said) 2) (text 160 176 "for every 2 of this, 3 of that" 'centre 'body))
```
