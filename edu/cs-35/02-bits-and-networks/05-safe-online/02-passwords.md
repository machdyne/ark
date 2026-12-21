# Passwords

```lesson
(objective "Say why a password is kept secret, tell a strong password from a weak one, and never give it because a message asks.")
(standards "1B-NI-05")
(minutes 20)
(keywords "password" "account (online)")
```

A password keeps your account safe, but only while it stays a secret.

An **account** is your own space in a game, an app or a website. It
keeps your things, like your saved games and messages.

A **password** is a secret word or group of words that you type to get
into your account. It proves that you are you.

```sources
(source "Timeless Computing (Zeitlos docs, tc.md), Security: Passwords and Keys")
```

```check
(choice
  (ask "What is a password for?")
  (right "To prove it is really you getting into your account")
  (wrong "To make the computer run faster"
    "A password does not change how fast a computer runs. It keeps other people out of your account.")
  (wrong "To tell everyone who you are"
    "A password is secret. It proves who you are to the computer, not to other people.")
  (hint "Who should be able to get into your account?"))
```

---

## Keep it secret

Anyone who knows your password can get into your account. They could
read your messages, or pretend to be you.

So keep your password secret, even from your best friend. The only
people who may know it are the grown-ups who look after you, like a
parent or grandparent.

```check
(choice
  (ask "Sam's best friend asks for his game password, to help him get to the next level. What should Sam do?")
  (right "Keep it secret, even from his best friend")
  (wrong "Tell him: he is his best friend"
    "Friends can fall out, or pass a password on by mistake. Then someone else could get into Sam's account.")
  (wrong "Tell him, then change it next year"
    "A year is a long time for someone else to use your account. Keep it secret from the start.")
  (hint "Who may know Sam's password?"))
```

---

## Strong and weak passwords

A **weak** password is easy to guess: your name, your pet's name, your
birthday, "password" or "123456".

A **strong** password is long and hard to guess. One good way is a few
words that have nothing to do with each other, put together. Make up
your own: do not use one from a lesson or a book.

Use a different password for each account. Then if one is found out,
the others stay safe.

```sources
(source "NIST Special Publication 800-63B, Digital Identity Guidelines (2017), section 5.1.1: Memorized Secrets")
(source "National Cyber Security Centre (UK): password advice (three random words)")
(source "Timeless Computing (Zeitlos docs, tc.md), Security: Passwords and Keys")
```

```check
(choice
  (ask "Which password is the strongest?")
  (right "three words with nothing in common, like lamp, river and cloud, put together")
  (wrong "your pet's name, Max"
    "Many people know your pet's name, and it is short. Someone could guess it.")
  (wrong "123456"
    "123456 is one of the first passwords anyone would try. It is very weak.")
  (wrong "your birthday"
    "Your birthday is easy to find out, so it is easy to guess.")
  (hint "Strong means long and hard to guess."))
```

---

## A message that asks

Sometimes a message or a pop-up asks you to type your password. It may
say you won a prize, or that your account is locked. A message that
asks for your password is very likely a trick.

Do not type your password. Do not click on anything in the message.
Show a trusted adult.

```sources
(source "Federal Trade Commission (US), Consumer Advice: How to Recognize and Avoid Phishing Scams")
```

```check
(choice
  (ask "A message says: \"You won 1000 coins! Type your password here to get them.\" What should you do?")
  (right "Not type it, and show a trusted adult")
  (wrong "Type it quickly before the prize is gone"
    "Messages like this often try to rush you. Someone could then get into your account. Show a trusted adult.")
  (wrong "Type it, then change it later"
    "In that time someone could get into your account and change the password first. Do not type it.")
  (hint "Is your password ever something to type because a message asks?"))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which of these help keep your account safe? Choose every one.")
  (right "A long password that is hard to guess")
  (right "A different password for each account")
  (right "Keeping your password secret")
  (wrong "Using your name as your password, so you never forget it"
    "Your name is one of the first things anyone would guess. Choose something long and hard to guess.")
  (hint "Think: secret, long, hard to guess, different for each account."))
```

So: keep your password secret, make it long and hard to guess, and
never type it because a message asks.

# Lecture

## Your account

Many games, apps and websites give you an account. An account is your own space there.

It keeps your things, like your saved games and your messages.

Only you should be able to get into it.

```figure
(still
  (frame 80 40 160 120 'ink 2)
  (text 160 64 "your account" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "saved games" 'centre 'small)
    (text 160 126 "messages" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "only you get in" 'centre 'body 'bold))
```

---

## A password

To get into your account, you type a password. A password is a secret word, or a group of words.

It proves to the computer that you are you. It works a bit like the key to a locker.

But a key keeps the locker safe only while nobody else has it.

```figure
(still
  (text 60 52 "password:" 'small)
  (frame 60 60 200 30 'ink 1.5))
(define n (min 10 (floor (* 3 (seconds)))))
(for-range 0 n (lambda (i) (circle (+ 76 (* 17 i)) 75 4 'ink)))
(if (>= (said) 1)
  (begin
    (frame 180 115 60 76 'ink 2)
    (circle 210 150 5 'ink)
    (ring 90 153 10 'ink 2)
    (line 100 153 140 153 'ink 2)
    (line 132 153 132 162 'ink 2)
    (line 124 153 124 160 'ink 2)
    (text 210 108 "locker" 'centre 'small)))
(if (>= (said) 2) (text 160 212 "safe only while it is secret" 'centre 'small 'bold))
```

---

## Keep it secret

Anyone who knows your password can get into your account.

They could read your messages. They could even pretend to be you.

So your password stays a secret.

```figure
(still (text 160 50 "know the password: get in" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "read your messages" 'centre 'body)
    (text 160 128 "pretend to be you" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "keep it secret" 'centre 'big 'bold))
```

---

## Even from a best friend

Keep it secret even from your best friend. That can feel strange. But friends can fall out. Or they can pass it on by mistake.

The only people who may know it are the grown-ups who look after you, like a parent or a grandparent.

```figure
(still
  (text 90 60 "best friend" 'centre 'body 'bold)
  (text 90 100 "no" 'centre 'big 'bold)
  (text 90 140 "even a best friend" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 230 60 "parent," 'centre 'body 'bold)
    (text 230 80 "grandparent" 'centre 'body 'bold)
    (text 230 120 "may know it" 'centre 'small)
    (text 160 200 "grown-ups who look after you" 'centre 'body)))
```

---

## Weak passwords

Some passwords are weak. A weak password is easy to guess.

Your name is weak. So is your pet's name, or your birthday. Lots of people know those things.

The word password is weak. So is 1 2 3 4 5 6. They are some of the first things anyone would try.

```figure
(still (text 160 40 "weak: easy to guess" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 80 86 "your name" 'body)
    (text 80 110 "your pet's name" 'body)
    (text 80 134 "your birthday" 'body)))
(if (>= (said) 2)
  (begin
    (text 80 166 "password" 'body)
    (text 80 190 "123456" 'body)))
```

---

## Strong passwords

A strong password is long and hard to guess.

One good way is to take a few words that have nothing to do with each other. Then put them together.

For example: lamp, river and cloud. But do not use that one! Make up your own. Never use one from a lesson or a book.

```figure
(still (text 160 40 "strong: long, hard to guess" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 30 70 76 30 'ink 1.5)
    (frame 122 70 76 30 'ink 1.5)
    (frame 214 70 76 30 'ink 1.5)
    (text 160 136 "a few words that do not go together" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 68 90 "lamp" 'centre 'body)
    (text 160 90 "river" 'centre 'body)
    (text 252 90 "cloud" 'centre 'body)
    (text 160 176 "only an example" 'centre 'body 'bold)
    (text 160 202 "make up your own" 'centre 'body)))
```

---

## One for each account

Use a different password for each account.

Then if one password is found out, only that one account is open. The others stay safe.

```figure
(define (acct x s open)
  (frame x 70 80 60 'ink 2)
  (text (+ x 40) 92 s 'centre 'small 'bold)
  (rect (+ x 32) 108 16 12 'ink)
  (arc (if open (+ x 46) (+ x 40)) 108 6 0 180 'ink 2))
(still (text 160 40 "3 accounts, 3 passwords" 'centre 'body 'bold))
(define found (>= (said) 1))
(acct 30 "game" found)
(acct 120 "app" #f)
(acct 210 "website" #f)
(if found
  (begin
    (text 70 156 "found out" 'centre 'small)
    (text 205 156 "still safe" 'centre 'small 'bold)))
```

---

## A message that asks

Sometimes a message or a pop-up asks you to type your password.

It may say you won a prize. Or it may say your account is locked.

A message that asks for your password is very likely a trick. It may try to rush you.

So do not type your password. Do not click on anything in the message. Show a trusted adult.

```figure
(still
  (frame 40 24 240 90 'ink 2)
  (rect 40 24 240 16 'ink))
(if (>= (said) 1)
  (begin
    (text 160 62 "You won a prize!" 'centre 'body 'bold)
    (text 60 86 "Type your password:" 'small)
    (frame 202 74 62 18 'ink 1)))
(if (>= (said) 2) (text 160 136 "very likely a trick" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 164 "do not type it, do not click" 'centre 'small)
    (text 160 196 "show a trusted adult" 'centre 'big 'bold)))
```

---

## An example, slowly

Let's think one through. Lina opens a game. A message pops up. It says: your account is locked, type your password to open it.

First, ask: does it want my password? Yes, it does.

A message that asks for a password is very likely a trick. So Lina does not type it, and does not click on anything.

Lina shows a parent. The parent can help check what is really going on.

```figure
(still
  (frame 40 24 240 90 'ink 2)
  (rect 40 24 240 16 'ink)
  (text 160 62 "Your account is locked." 'centre 'body 'bold)
  (text 60 86 "Type your password:" 'small)
  (frame 202 74 62 18 'ink 1))
(if (>= (said) 1) (text 160 136 "does it ask for my password? yes" 'centre 'small))
(if (>= (said) 2) (text 160 164 "do not type it, do not click" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 198 "show a parent" 'centre 'big 'bold))
```

---

## In short

A password proves that you are you. Keep it secret, even from friends.

Make it long and hard to guess, and use a different one for each account.

And never type it because a message asks. Show a trusted adult.

```figure
(still (text 160 50 "keep it secret" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "long and hard to guess" 'centre 'body)
    (text 160 126 "a different one for each account" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 170 "a message asks? do not type it" 'centre 'small 'bold)
    (text 160 200 "show a trusted adult" 'centre 'body 'bold)))
```
