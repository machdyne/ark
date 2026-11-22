# Pests

```lesson
(objective "Find common pests and remove them by hand-picking or a jet of water.")
(minutes 20)
(keywords "pest" "aphid" "hand-picking")
```

You can find the animals eating your crops and get rid of them without poisons.

A **pest** is an animal that harms crops. Some insects, slugs and snails, birds and rabbits can all be pests.

Most insects in a garden are not pests. Many do no harm, and some help.

```check
(choice
  (ask "You see an insect on your beans. Is it a pest?")
  (right "Not always: only if it harms the crops")
  (wrong "Yes: every insect in a garden is a pest"
    "Most garden insects do no harm, and some, like bees, help. A pest is one that harms the crops.")
  (wrong "No: insects never harm plants"
    "Some insects do harm plants, by chewing leaves or sucking their juice. Those are pests.")
  (hint "What makes an animal a pest?"))
```

---

## Look closely

Walk round your garden often and look closely, under the leaves too. Signs of pests:

- holes chewed in leaves;
- leaves that curl, or feel sticky;
- slimy silver trails: slugs or snails;
- the pests themselves.

Slugs and snails feed mostly at night or in wet weather. Look for them in the evening with a flashlight.

```check
(choice
  (ask "Something chews holes in your lettuce at night. In the morning there are slimy silver trails. What is the likely pest?")
  (right "Slugs or snails")
  (wrong "Bees"
    "Bees visit flowers for food. They do not chew leaves or leave slimy trails.")
  (wrong "Birds"
    "Birds feed by day and leave no slime. Slimy silver trails are left by slugs and snails.")
  (hint "Which animals leave slimy trails?"))
```

---

## Aphids

An **aphid** is a tiny, soft insect, smaller than a grain of rice. Aphids live in crowds on new shoots and under leaves. They suck the plant's juice.

Leaves with many aphids can curl and feel sticky. Aphids may be green, black, gray or other colors.

```sources
(source "University of Minnesota Extension, yard and garden insects: aphids")
```

```check
(choice
  (ask "Where should you look for aphids?")
  (right "On new shoots and under the leaves")
  (wrong "Deep in the soil"
    "Aphids feed on the plant's juice above the ground. Look on new shoots and under leaves.")
  (wrong "Only on the flowers"
    "They can be on flowers, but most crowd on new shoots and under leaves.")
  (hint "They suck juice from tender parts of the plant."))
```

---

## Hand-picking

**Hand-picking** means removing pests from plants by hand. It works for big pests you can see: caterpillars, beetles, slugs and snails.

Pick them off and drop them into a container with a lid. Then take them well away from the garden.

```note
(note "Some caterpillars have hairs that sting. Wear gloves, or use a stick or a leaf to move them.")
```

For aphids, a strong jet of water from a hose knocks them off. Many cannot find their way back.

```sources
(source "University of Minnesota Extension, yard and garden insects: aphids")
```

```check
(choice
  (ask "Your kale has crowds of aphids under its leaves. What can you do, without poisons?")
  (right "Knock them off with a strong jet of water")
  (wrong "Pick off each one with your fingers"
    "Aphids are tiny and come in crowds, so picking them one by one would take for ever. A jet of water works better.")
  (wrong "Nothing: aphids cannot be removed"
    "A strong jet of water knocks many aphids off, and many never get back on.")
  (hint "They are tiny and many. What can wash lots off at once?"))
```

---

## A worked example

```example
(example
  (problem "Big green caterpillars are eating the leaves of your tomato plants. What can you do, without poisons?")
  (step "Caterpillars are big enough to see and pick off.")
  (step "Put on gloves, in case they sting.")
  (step "Pick them off into a container and take them away from the garden.")
  (answer "Hand-pick them, wearing gloves."))
```

---

## Now you finish one

```check
(number
  (ask "You hand-pick 4 beetles from your beans each evening for 5 evenings. How many beetles is that in all?")
  (answer 20) (from "4 * 5") (unit "beetles")
  (wrong-if 9 "That adds 4 and 5. It is 4 beetles each evening, 5 times: 4 times 5.")
  (hint "5 evenings of 4 beetles."))
```

---

## Practice

```check
(text
  (ask "Type the word for an animal that harms crops.")
  (accept "pest") (accept "pests")
  (hint "It has 4 letters.")
  (hint "p..t"))
```

```check
(choice
  (ask "Which pest is best removed by hand-picking?")
  (right "A big caterpillar")
  (wrong "Hundreds of aphids"
    "Aphids are tiny and many. A jet of water works better than picking each one.")
  (wrong "A deer"
    "A deer is far too big to pick up. Fences keep out big animals.")
  (hint "Hand-picking suits pests that are big enough to see and few enough to pick."))
```

Look closely and often; hand-pick big pests, and knock aphids off with a jet of water.
