# Private information

```lesson
(objective "Tell private information from what is safe to share, and say what to do when someone online asks for it.")
(standards "1B-NI-05")
(minutes 20)
(keywords "private information" "trusted adult" "online")
```

Some facts about you are private, and you keep them to yourself when
you are online.

You are **online** when your computer, tablet or phone is joined to
the Internet: for a game, a video or a message.

**Private information** is facts about you that a stranger could use to
find you, or to pretend to be you. Here are some:

- your full name together with where you live;
- your home address or your phone number;
- the name of your school;
- your birthday: the day, month and year;
- where you are right now.

```sources
(source "Federal Trade Commission (US), Consumer Advice: advice on protecting kids online")
(source "NetSmartz, National Center for Missing & Exploited Children (US): online safety for kids")
```

```check
(choice
  (several)
  (ask "Which of these are private information? Choose every one.")
  (right "Your home address")
  (right "The name of your school")
  (right "Your phone number")
  (wrong "Your favorite color"
    "Your favorite color cannot help anyone find you or pretend to be you. It is fine to share.")
  (hint "Could a stranger use it to find you?"))
```

---

## What is fine to share

Not everything is private. Your favorite color, a book you liked or a
drawing of a dragon cannot help anyone find you.

Pictures can show private things by mistake. A photo might show your
house number, a street sign or your school's name on your shirt.

```check
(choice
  (ask "Leo wants to share a photo of his new bike. Behind the bike you can read his house number and street name. What should he do?")
  (right "Take a new photo without the house number and street")
  (wrong "Share it: it is only a bike"
    "The bike is fine, but the house number and street name say where Leo lives. That is private information.")
  (wrong "Share it, but only with people who say they are his age"
    "Anyone can say they are his age. The photo still shows where he lives.")
  (hint "What else can people see in the photo?"))
```

---

## A trusted adult

A **trusted adult** is a grown-up you know well, who looks after you:
a parent, a grandparent, a teacher. If you are not sure whether something is
private, ask a trusted adult first.

```check
(choice
  (ask "Which person is a trusted adult?")
  (right "Your teacher at school")
  (wrong "A grown-up you met in an online game"
    "You have never met this person, and you cannot be sure who they are. A trusted adult is someone you know well in real life.")
  (wrong "A friend from your class"
    "A friend can help, but a trusted adult is a grown-up who looks after you, like a parent, a grandparent or a teacher.")
  (hint "A grown-up you know well, who looks after you."))
```

---

## When someone asks

Someone you know only online is a stranger. That is true even when they
are friendly, or say they are your age. You cannot be sure who they are.

```warn
(warn "If someone online asks"
  "If someone you know only online asks for private information, do not answer. Do not agree to meet them. Tell a trusted adult. You are not in trouble for telling.")
```

```check
(choice
  (ask "A friendly player in a game asks Mia which school she goes to. What should Mia do?")
  (right "Not answer, and tell a trusted adult")
  (wrong "Answer, because the player is friendly"
    "Being friendly does not tell Mia who the player really is. Her school is private information.")
  (wrong "Make up a school name and keep chatting"
    "It is better not to answer at all, and to tell a trusted adult. They can help if the player keeps asking.")
  (hint "Is a school name private? Who should Mia tell?"))
```

---

## Practice

```check
(choice
  (ask "A website for a contest asks for your full name, home address and phone number. What do you do first?")
  (right "Ask a trusted adult before typing anything")
  (wrong "Type them in, because you want to win"
    "Your address and phone number are private. A trusted adult can check if the website is safe, and decide with you.")
  (wrong "Type just your address"
    "Your address alone is private information too. Ask a trusted adult first.")
  (hint "Name, address and phone: are they private?"))
```

So: keep private information to yourself online, and when you are
unsure or someone asks, tell a trusted adult.

# Lecture

## Being online

You are online when your computer, tablet or phone is joined to the Internet.

You might be online to play a game, to watch a video, or to send a message.

Online, you can meet people from far away. Most of them you have never seen. So it helps to know what to keep to yourself.

```figure
(still
  (frame 40 70 70 50 'ink 2)
  (text 75 100 "you" 'centre 'small 'bold))
(if (>= (said) 0)
  (begin
    (line 110 95 170 95 'ink 2)
    (ring 210 95 38 'ink 1.5)
    (text 210 100 "Internet" 'centre 'small 'bold)))
(if (>= (said) 1) (text 160 170 "game, video, message" 'centre 'body))
(if (>= (said) 2) (text 160 210 "know what to keep to yourself" 'centre 'body 'bold))
```

---

## Private information

Some facts about you are private. Private information is facts that a stranger could use to find you.

It is also facts a stranger could use to pretend to be you.

You keep private information to yourself when you are online.

```figure
(still (text 160 40 "private information" 'centre 'big 'bold))
(text 160 100 "could help a stranger" 'centre 'body)
(text 160 130 "find you" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 160 "or pretend to be you" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 210 "keep it to yourself" 'centre 'body))
```

---

## What is private

Here are some kinds of private information. Your home address, and your phone number.

The name of your school. Your full name, together with where you live.

Your birthday, with the day, month and year. And where you are right now.

```figure
(still (text 160 30 "private" 'centre 'big 'bold))
(text 50 70 "home address" 'body)
(text 50 94 "phone number" 'body)
(if (>= (said) 1)
  (begin
    (text 50 118 "name of your school" 'body)
    (text 50 142 "full name + where you live" 'body)))
(if (>= (said) 2)
  (begin
    (text 50 166 "birthday: day, month, year" 'body)
    (text 50 190 "where you are right now" 'body)))
```

---

## What is fine to share

Not everything is private. Ask yourself: could a stranger use this to find me?

Your favorite color cannot help anyone find you. Neither can a book you liked, or a drawing of a dragon.

Those things are fine to share.

```figure
(still (text 160 40 "Could a stranger use it to find me?" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "favorite color" 'centre 'body)
    (text 160 116 "a book you liked" 'centre 'body)
    (text 160 142 "a drawing of a dragon" 'centre 'body)))
(if (>= (said) 2) (text 160 200 "no: fine to share" 'centre 'big 'bold))
```

---

## What a photo shows

Photos need a careful look. A picture can show private things by mistake.

Say you take a photo of your dog in front of your house. The dog is fine to share.

But look behind the dog. The house number is there, and a street sign. Together they say where you live.

A shirt with your school's name on it can give you away too. Before you share a photo, look at everything in it.

```figure
(still
  (frame 30 20 260 170 'ink 2)
  (poly '(170 80 220 40 270 80) 'ink)
  (frame 176 80 88 90 'ink 2)
  (frame 210 130 22 40 'ink 1.5)
  (text 220 110 "12" 'centre 'body 'bold)
  (line 60 170 60 70 'ink 2)
  (frame 40 50 70 20 'ink 1.5)
  (text 75 64 "OAK ST" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (circle 120 150 18 'grey)
    (circle 104 134 9 'grey)
    (circle 100 128 4 'ink)
    (text 120 182 "dog" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (ring 220 104 18 'ink 2)
    (ring 75 60 42 'ink 2)
    (text 160 214 "where you live!" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 230 "look at everything in it" 'centre 'small))
```

---

## Strangers online

Someone you know only online is a stranger.

That is true even when they are friendly. It is true even when they say they are your age.

You cannot see who they really are. Anyone can type that they are nine years old.

```figure
(still
  (frame 30 40 220 36 'ink 1.5)
  (text 40 63 "Hi! I am 9 too!" 'body))
(if (>= (said) 1) (text 160 120 "friendly ... but who is it?" 'centre 'body))
(if (>= (said) 2) (text 160 170 "known only online: a stranger" 'centre 'body 'bold))
```

---

## If someone asks

So what do you do if someone you know only online asks for private information?

Do not answer. Do not agree to meet them.

Tell a trusted adult. You are not in trouble for telling. Telling is the right thing to do.

```figure
(still
  (frame 30 30 260 36 'ink 1.5)
  (text 40 53 "What school do you go to?" 'body))
(if (>= (said) 1)
  (begin
    (text 160 110 "do not answer" 'centre 'body 'bold)
    (text 160 136 "do not agree to meet" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 180 "tell a trusted adult" 'centre 'big 'bold)
    (text 160 210 "you are not in trouble" 'centre 'body)))
```

---

## A trusted adult

A trusted adult is a grown-up you know well, who looks after you. It could be a parent, a grandparent, or a teacher.

A grown-up you met in an online game is not one. You do not know them in real life.

If you are not sure whether something is private, ask a trusted adult first.

```figure
(still (text 160 40 "trusted adult" 'centre 'big 'bold))
(text 160 80 "parent, grandparent, teacher" 'centre 'body)
(if (>= (said) 1) (text 160 130 "not someone from a game" 'centre 'body))
(if (>= (said) 2) (text 160 190 "not sure? ask first" 'centre 'big 'bold))
```

---

## An example, slowly

Let's think one through. Sam is playing a game online. Another player is friendly, and they play together.

Then the player asks: what street do you live on?

Is that private? Yes. A street can help a stranger find Sam.

So Sam does not answer. Sam tells a parent, who can help.

```figure
(if (>= (said) 1)
  (begin
    (frame 30 30 260 36 'ink 1.5)
    (text 40 53 "What street do you live on?" 'body)))
(if (= (said) 0) (text 160 110 "a friendly player" 'centre 'body))
(if (>= (said) 2) (text 160 110 "private? yes" 'centre 'big 'bold))
(if (>= (said) 3)
  (begin
    (text 160 160 "do not answer" 'centre 'body)
    (text 160 190 "tell a parent" 'centre 'body 'bold)))
```

---

## In short

Private information is facts a stranger could use to find you, or to pretend to be you. Keep it to yourself online.

Someone you know only online is a stranger, even a friendly one.

If you are not sure, or if someone asks, tell a trusted adult.

```figure
(still (text 160 50 "keep private things private" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 110 "online only: a stranger" 'centre 'body))
(if (>= (said) 2) (text 160 170 "tell a trusted adult" 'centre 'big 'bold))
```
