# Valid and sound

```lesson
(objective "Tell whether an argument is valid, and whether it is also sound.")
(minutes 20)
(keywords "valid" "sound")
```

You can tell an argument whose steps hold from one that is also built
on true premises.

An argument is **valid** when its conclusion must be true *if* its
premises are true. Validity is about the shape: the premises do not
have to be true.

- All fish can fly.
- A salmon is a fish.
- So a salmon can fly.

This is valid. If both premises were true, the conclusion would have
to be true. But the first premise is false.

```sources
(source "Internet Encyclopedia of Philosophy, \"Validity and Soundness\"")
```

```check
(choice
  (ask "\"All cats have 6 legs. Tom is a cat. So Tom has 6 legs.\" Is this argument valid?")
  (right "Yes: if the premises were true, the conclusion would have to be")
  (wrong "No: cats do not have 6 legs"
    "That makes a premise false, but validity only asks: if the premises were true, would the conclusion follow? Here it would.")
  (hint "Pretend the premises are true. Must the conclusion be true?"))
```

---

## Not valid

An argument is not valid when the premises could all be true and the
conclusion still false.

- All dogs are animals.
- My cat is an animal.
- So my cat is a dog.

Both premises are true, and the conclusion is false. So the shape is
broken: other things are animals too.

```check
(choice
  (ask "\"All apples are fruit. A banana is a fruit. So a banana is an apple.\" Is it valid?")
  (right "No: the premises are true but the conclusion is false")
  (wrong "Yes: both premises are true"
    "True premises are not enough. The conclusion must follow from them, and here it does not: many fruits are not apples.")
  (hint "Are the premises true? Is the conclusion?"))
```

---

## Sound

An argument is **sound** when it is valid *and* all its premises are
true. Then its conclusion must be true.

| | Premises true | A premise false |
|---|---|---|
| Valid | sound | valid, not sound |
| Not valid | not sound | not sound |

So to attack an argument, you can show a premise is false, or show the
conclusion does not follow.

```check
(choice
  (ask "\"All birds have feathers. A robin is a bird. So a robin has feathers.\" What is this argument?")
  (right "Valid and sound")
  (wrong "Valid but not sound"
    "An argument is unsound only if it is not valid or has a false premise. Both premises here are true.")
  (wrong "Not valid"
    "If all birds have feathers and a robin is a bird, a robin must have feathers. The conclusion follows.")
  (hint "Is it valid? Are both premises true?"))
```

---

## Worked example

```example
(example
  (problem "\"Every shop on Mill Street shuts on Sunday. The bakery is on Mill Street. So the bakery shuts on Sunday.\" Suppose the bakery in fact opens on Sunday. What can you say?")
  (step "Validity: if both premises were true, the bakery would have to shut. So it is valid.")
  (step "But the conclusion is false, so a premise must be false: not every shop on Mill Street shuts.")
  (answer "Valid, but not sound: the first premise is false."))
```

```example
(example
  (problem "\"If it snows, school closes. School closed today. So it snowed.\" Is it valid?")
  (step "Could both premises be true and the conclusion false?")
  (step (choice (ask "Could school close for another reason, with no snow?")
    (right "Yes: a burst pipe, say")
    (wrong "No: only snow closes school" "The premise says snow closes school, not that only snow does. Other things could close it.")))
  (answer "Not valid: school could close for another reason."))
```

---

## Practice

```check
(choice
  (ask "Which is true of every sound argument?")
  (right "Its conclusion is true")
  (wrong "It convinces everyone who hears it"
    "People can reject a sound argument, and accept a bad one. Sound means valid with true premises, so the conclusion is true.")
  (wrong "It has exactly 2 premises"
    "A sound argument can have any number of premises. What matters is that it is valid and they are all true.")
  (hint "Sound means valid and all premises true."))
```

---

```check
(choice
  (ask "\"All squares have 4 sides. This shape has 4 sides. So it is a square.\" Is it valid?")
  (right "No: other shapes have 4 sides too")
  (wrong "Yes: the premises are true"
    "A rectangle that is not a square also has 4 sides. The premises could be true and the conclusion false.")
  (hint "Think of a shape with 4 sides that is not a square."))
```

---

```check
(choice
  (ask "An argument is valid, but its conclusion is false. What must be true?")
  (right "At least 1 premise is false")
  (wrong "The argument is not valid after all"
    "A valid argument can have a false conclusion, but only when a premise is false.")
  (wrong "All the premises are true"
    "If it were valid and all its premises were true, the conclusion would have to be true. It is not, so a premise is false.")
  (hint "Valid means: true premises give a true conclusion."))
```

So: valid means the conclusion follows; sound means it follows from
true premises.

# Lecture

## Two questions

You can ask two different questions about any argument.

The first: do the steps hold? If the premises were true, would the
conclusion have to be true?

The second: are the premises actually true?

These are separate questions, and an argument can pass one and fail
the other. This lesson gives each a name: valid, and sound.

```figure
(still (text 160 40 "Two questions" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 84 "Do the steps hold?" 'centre 'body)
    (text 160 104 "valid" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 148 "Are the premises true?" 'centre 'body)
    (text 160 168 "sound needs this too" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 210 "pass one, fail the other" 'centre 'small))
```

---

## Valid

An argument is valid when its conclusion must be true if its premises
are true. The word that matters is "if".

All fish can fly. A salmon is a fish. So a salmon can fly.

That is valid. Pretend both premises are true, just for a moment. Then
a salmon would have to fly. There is no way out.

Of course, the first premise is false. Fish cannot fly. But validity
does not ask that. It only asks whether the steps hold.

```figure
(still
  (text 40 50 "All fish can fly." 'small)
  (text 40 70 "A salmon is a fish." 'small)
  (text 40 96 "So a salmon can fly." 'small 'bold))
(if (>= (said) 2) (text 160 140 "if both were true: it must fly" 'centre 'small))
(if (>= (said) 2) (text 160 166 "valid" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (line 36 46 160 46 'bad 2)
    (text 290 50 "false" 'right 'small)
    (text 160 208 "valid is about the steps" 'centre 'small)))
```

---

## A shape

It helps to see validity as a shape. Take out the fish and the
salmon, and put in letters.

All A are B. X is an A. So X is a B.

Put in anything you like. All birds have feathers; a robin is a bird;
so a robin has feathers. The shape is the same, so it is valid too.

Whatever you put in, if the two premises are true, the conclusion is
true. That is what makes a shape valid.

```figure
(still (text 160 40 "All fish fly. A salmon is a fish." 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 90 "All A are B." 'centre 'body 'bold)
    (text 160 112 "X is an A." 'centre 'body 'bold)
    (text 160 134 "So X is a B." 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 176 "birds, feathers, a robin" 'centre 'small))
(if (>= (said) 3) (text 160 208 "true in, true out" 'centre 'small 'bold))
```

---

## Not valid

An argument is not valid when the premises could all be true and the
conclusion still false.

All dogs are animals. My cat is an animal. So my cat is a dog.

Both premises are true. The conclusion is false. So the steps do not
hold.

The shape has a hole. Dogs are animals, but so are cats, horses and
ants. Being an animal does not make you a dog.

```figure
(still
  (ring 160 112 70 'ink 1)
  (text 160 66 "animals" 'centre 'small 'bold))
(ring 125 120 30 'ink 1)
(text 125 124 "dogs" 'centre 'small)
(if (>= (said) 2)
  (begin
    (dot 200 112 'warm)
    (text 200 132 "my cat" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 160 192 "an animal, not a dog" 'centre 'small)
    (text 160 214 "not valid" 'centre 'small 'bold)))
```

---

## A test: find a way out

Here is a test for validity. Try to imagine a world where every
premise is true and the conclusion is false.

"If it snows, school closes. School closed today. So it snowed."

Can you picture school closing with no snow? Easily: a burst pipe
would do it. The premises hold, and the conclusion fails.

So it is not valid. If you can find a way out, the argument is not
valid. If there is no way out, it is.

```figure
(still (text 160 40 "snow: school closes" 'centre 'small))
(if (>= (said) 1) (text 160 62 "school closed, so snow?" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (th-node 90 130 120 "snow")
    (th-node 230 130 120 "burst pipe")
    (th-node 160 180 140 "school closes")
    (arrow 90 143 140 167 'ink 1.5)
    (arrow 230 143 180 167 'ink 1.5)))
(if (>= (said) 3) (text 160 100 "a way out: not valid" 'centre 'small 'bold))
```

---

## Sound

Now the second question. An argument is sound when it is valid and all
its premises are true.

A sound argument has something special. Its conclusion must be true.
The steps hold, and they start from truth.

Put the two questions in a table. Only one box of the four is sound:
valid, with true premises. A valid argument with a false premise is
not sound. An argument that is not valid is never sound.

```figure
(still
  (text 142 52 "premises true" 'centre 'small)
  (text 248 52 "one false" 'centre 'small)
  (text 22 96 "valid" 'small)
  (text 22 146 "not valid" 'small)
  (frame 90 66 210 100 'ink 1)
  (line 195 66 195 166 'ink 1)
  (line 90 116 300 116 'ink 1))
(if (>= (said) 1) (text 142 96 "sound" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 248 96 "not sound" 'centre 'small)
    (text 142 146 "not sound" 'centre 'small)
    (text 248 146 "not sound" 'centre 'small)
    (text 160 205 "one box of four" 'centre 'small 'bold)))
```

---

## One example, slowly

Let's take one slowly. "Every shop on Mill Street shuts on Sunday. The
bakery is on Mill Street. So the bakery shuts on Sunday."

First, is it valid? Pretend both premises are true. Then the bakery
must shut. So yes, it is valid.

Now suppose you walk down Mill Street on Sunday, and the bakery is
open. The conclusion is false.

A valid argument with a false conclusion must have a false premise. So
not every shop on Mill Street shuts on Sunday. The argument is valid,
but not sound.

```figure
(still
  (text 30 44 "Every Mill St shop shuts Sunday." 'small)
  (text 30 62 "The bakery is on Mill St." 'small)
  (text 30 80 "So the bakery shuts Sunday." 'small))
(if (>= (said) 1) (text 160 120 "valid" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 150 "but the bakery is open" 'centre 'small))
(if (>= (said) 3)
  (begin
    (line 26 40 254 40 'bad 2)
    (text 160 200 "valid, not sound" 'centre 'body 'bold)))
```

---

## The usual slip

In everyday talk, "valid" often means "true" or "fair". Here it means
something narrower: the steps hold.

So a valid argument can have a false conclusion, as the flying salmon
showed.

And an argument that is not valid can have a true conclusion, by luck.
"All squares have four sides. This shape has four sides. So it is a
square." The shape might really be a square. But a rectangle passes
the same premises, so the steps do not prove it.

```figure
(still (text 160 40 "valid is not true" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 80 "valid, false conclusion: salmon" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 70 116 60 60 'ink 1.5)
    (text 100 196 "square" 'centre 'small)
    (frame 170 126 100 40 'ink 1.5)
    (text 220 196 "rectangle" 'centre 'small)))
```

---

## Two ways to answer an argument

This gives you two ways to answer an argument you think is wrong.

You can show that a premise is false. Or you can show that the
conclusion does not follow, by finding a way out.

Either one is enough. And if you can do neither, the argument may be
sound, and its conclusion true.

Next, you will practise telling valid from sound yourself.

```figure
(still (th-node 160 60 160 "the conclusion"))
(if (>= (said) 1)
  (begin
    (th-node 90 160 130 "a premise")
    (line 50 160 130 160 'bad 2)
    (text 90 196 "false?" 'centre 'small 'bold)
    (arrow 230 147 180 73 'ink 1.5)
    (line 195 100 215 120 'bad 2)
    (text 240 196 "does not follow?" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 214 "either is enough" 'centre 'small))
```
