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
