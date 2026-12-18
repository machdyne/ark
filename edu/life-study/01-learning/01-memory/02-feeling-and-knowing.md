# Feeling and knowing

```lesson
(objective "Explain why rereading and highlighting feel like learning but help less than they seem to.")
(minutes 15)
(keywords "illusion of knowing")
```

Reading your notes again and highlighting them feel like learning, but
they help much less than they seem to. Many students study mostly
this way.

When you read a page a second time, the words look familiar. Reading
feels smooth and easy, and that feels like knowing. But seeing that
something is familiar is not the same as being able to recall it on
your own.

The feeling that you know something because it looks familiar, when you
could not recall it without the page, is an **illusion of knowing**.

```sources
(source "Brown, Roediger and McDaniel, Make It Stick (Harvard University Press, 2014), chapters 1 and 5")
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: rereading; highlighting")
```

```check
(choice
  (ask "Sam reads his science notes 3 times. They look very familiar now. What does that tell him?")
  (right "Only that he would know them if he saw them, not that he can recall them")
  (wrong "That he knows them well enough for the test"
    "Familiar is not the same as remembered. On a test, the page is not there to look at, so he needs to recall it himself.")
  (wrong "That rereading is the best way to study"
    "Rereading makes things look familiar, which feels good. That feeling can fool you into thinking you know more than you do.")
  (hint "On a test, is the page in front of you?"))
```

---

## Feeling sure, and being right

In one experiment, college students read a short text. Some read it 4
times. Others read it once and then wrote down all they could
remember, 3 times.

The students who only read it felt surest they would remember it.
But a week later, the students who had written down what they
remembered recalled more of it.

```sources
(source "Roediger and Karpicke, Test-Enhanced Learning, Psychological Science 17(3), 2006, experiment 2")
```

```check
(choice
  (ask "What does this experiment show about the feeling of knowing?")
  (right "Feeling sure you will remember is not a good guide to what you will remember")
  (wrong "Reading 4 times works best, because those students felt surest"
    "They felt surest, but they remembered less a week later. The feeling misled them.")
  (wrong "Nobody remembers anything after a week"
    "Both groups remembered some of the text. The students who had practiced recalling it remembered more.")
  (hint "Compare who felt surest with who remembered more."))
```

---

## What the research says

In 2013, 5 researchers looked at the studies of 10 ways of studying. They rated each one by how useful it is.

Rereading and highlighting were both rated **low**: they help a little,
or not at all, compared with better ways. Testing yourself and
spreading your study out were rated **high**. You learn both in this
course.

```sources
(source "Dunlosky, Rawson, Marsh, Nathan and Willingham, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013")
```

```check
(choice
  (ask "Which 2 ways of studying did the review rate as most useful?")
  (right "Testing yourself, and spreading your study out")
  (wrong "Rereading, and highlighting"
    "Those are popular, but the review rated both low. They feel useful because the page looks familiar.")
  (wrong "Highlighting, and testing yourself"
    "Testing yourself was rated high, but highlighting was rated low. Marking a word is not the same as recalling it.")
  (hint "The lesson said you learn both of them in this course."))
```

---

## A quick check on yourself

You can catch the illusion of knowing with one simple move: close the
book and try.

```example
(example
  (problem "You have read a page about the water cycle. Do you know it?")
  (step "Close the book.")
  (step "Say or write the main ideas from memory: what happens to the water, and in what order.")
  (step "Open the book and check. Mark what you missed or got wrong.")
  (answer "What you could recall, you know for now. What you missed is what to study next."))
```

```check
(choice
  (ask "Ana has read a page twice. What is the best next step?")
  (right "Close the book and try to write the main ideas")
  (wrong "Read it a third time, more slowly"
    "A third reading will feel even more familiar, but it will not tell her what she can recall.")
  (wrong "Highlight the important sentences"
    "Highlighting picks out sentences, but she still has not tried to recall anything on her own.")
  (hint "What is the one move that catches the illusion of knowing?"))
```

---

## Practice

```check
(choice
  (ask "Why does rereading feel like it works?")
  (right "The words look familiar, and familiar feels like knowing")
  (wrong "Because it really is the best way to learn"
    "The research rated rereading low. It feels good because reading familiar words is smooth and easy.")
  (wrong "Because it takes a long time"
    "Time spent is not the same as learning. What matters is what you can recall later.")
  (hint "What happens to the words the second time you read them?"))
```

```check
(choice
  (ask "Which of these catches an illusion of knowing?")
  (right "Covering the answers and trying to give them")
  (wrong "Underlining the key words in a new color"
    "Underlining still has the page in front of you. You only find out what you know when you try without it.")
  (wrong "Reading the summary at the end of the chapter"
    "A summary is still reading. It will feel familiar, which is the illusion, not the check.")
  (hint "The check is to try without the page."))
```

---

## This week

The next time you want to reread something, close it first. Write down
3 things you remember, then check them.

So: familiar is not the same as known, and the way to tell is to try
without the page.

# Lecture

## Two evenings

Tova and Bram have the same science test next week. They study the
same page.

Tova reads her notes three times and highlights the key words. By the
end, every line looks familiar. She feels ready.

Bram reads the page once. Then he closes it and writes down all he can
remember. It is hard, and he misses some things. He feels less sure.

Who will remember more next week? The answer may surprise you.

```figure
(still
  (text 90 40 "Tova" 'centre 'body 'bold)
  (text 230 40 "Bram" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 40 56 100 110 'ink 1.5)
    (rect 50 94 70 8 'accent)
    (for-range 0 6 (lambda (i) (line 52 (+ 74 (* 14 i)) 128 (+ 74 (* 14 i)) 'grey 2)))
    (text 90 188 "reads 3 times" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 180 56 100 110 'ink 1.5)
    (text 230 120 "?" 'centre 'big 'bold)
    (text 230 188 "reads, then recalls" 'centre 'small)))
(if (>= (said) 3) (text 160 212 "who remembers more?" 'centre 'small 'bold))
```

---

## Why reading again feels good

The second time you read a page, something changes. The words look
familiar. You read faster, and nothing trips you up.

That smooth, easy feeling is pleasant. And it feels a lot like
knowing.

But your memory is doing a different job. It is saying: I have seen
this before. It is not saying: I could tell you this without the page.

```figure
(still
  (frame 60 40 200 120 'ink 1.5)
  (for-range 0 6 (lambda (i) (line 76 (+ 60 (* 16 i)) 244 (+ 60 (* 16 i)) 'grey 2)))
  (text 160 182 "second time: smooth and easy" 'centre 'small))
(define ln (modulo (floor (* 2 (seconds))) 6))
(rect 66 (+ 54 (* 16 ln)) 5 10 'warm)
(if (>= (said) 1) (text 160 200 "it feels like knowing" 'centre 'small))
(if (>= (said) 2) (text 160 214 "familiar, not recalled" 'centre 'small 'bold))
```

---

## A face, but no name

You know this from everyday life. You see someone across the street
and know their face at once. But their name will not come.

Knowing that something is familiar is one thing. Bringing it back with
nothing in front of you is another. That is called recall, and it is
harder.

On a test, the page is not there. So recall is what you need.

```figure
(still
  (ring 110 96 34 'ink 2)
  (dot 98 88 'ink)
  (dot 122 88 'ink)
  (line 100 112 120 112 'ink 1.5)
  (frame 190 80 96 32 'ink 1.5)
  (text 238 101 "name: ?" 'centre 'small 'bold)
  (text 110 156 "you know the face" 'centre 'small))
(if (>= (said) 1) (text 160 186 "familiar: easy   recall: harder" 'centre 'small))
(if (>= (said) 2) (text 160 210 "a test needs recall" 'centre 'small 'bold))
```

---

## The illusion of knowing

The feeling that you know something because it looks familiar, when
you could not recall it without the page, has a name. It is called an
illusion of knowing.

An illusion is something that fools you, like a trick of the eye. This
one fools you about your own memory.

It is not a sign of being careless or slow. It happens to everyone.

```figure
(still (text 160 56 "illusion of knowing" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (line 100 100 220 100 'ink 2)
    (path '(112 90 100 100 112 110) 'ink 2)
    (path '(208 90 220 100 208 110) 'ink 2)
    (line 100 140 220 140 'ink 2)
    (path '(88 130 100 140 88 150) 'ink 2)
    (path '(232 130 220 140 232 150) 'ink 2)
    (text 160 180 "the same length" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "it happens to everyone" 'centre 'small 'bold))
```

---

## An experiment

Scientists have tested this. In one experiment, college students read
a short text.

Some read it four times. Others read it once, and then wrote down all
they could remember, three times.

Then they were asked how much they thought they would remember. The
students who only read felt surest.

But a week later, the students who had written down what they
remembered recalled more of the text.

```figure
(still (text 160 36 "R = read     W = write from memory" 'centre 'small))
(if (>= (said) 1)
  (begin
    (st-seq 40 76 "RRRR" "group 1: read 4 times")
    (st-seq 40 146 "RWWW" "group 2: read once, write 3 times")))
(if (>= (said) 2) (text 160 93 "felt surest" 'small 'bold))
(if (>= (said) 3) (text 160 163 "more, a week later" 'small 'bold))
```

---

## What the research says

In 2013, five researchers looked at the studies of ten common ways of
studying. They rated how useful each one is.

Rereading and highlighting were both rated low. They help a little, or
not at all, compared with better ways.

Testing yourself and spreading your study out were rated high. You
learn both in this course.

```figure
(still (text 160 36 "10 ways of studying, rated" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 30 50 120 84 'ink 1)
    (text 90 72 "rated low" 'centre 'body 'bold)
    (text 90 98 "rereading" 'centre 'small)
    (text 90 118 "highlighting" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 170 50 120 84 'ink 2)
    (text 230 72 "rated high" 'centre 'body 'bold)
    (text 230 98 "testing yourself" 'centre 'small)
    (text 230 118 "spreading it out" 'centre 'small)
    (text 160 170 "both are in this course" 'centre 'small)))
```

---

## The trouble with highlighting

Why does highlighting not help much? When you mark a sentence, you
choose it, and choosing feels like work.

But the answer is still right there on the page. You never have to
pull it out of your own memory.

Picking a sentence is not the same as being able to say it. And saying
it is what a test asks for.

```figure
(still
  (frame 60 40 200 100 'ink 1.5)
  (rect 70 74 150 10 'accent)
  (for-range 0 5 (lambda (i) (line 76 (+ 60 (* 16 i)) 244 (+ 60 (* 16 i)) 'grey 2)))
  (text 160 34 "a highlighted page" 'centre 'small))
(if (>= (said) 1) (text 160 168 "the answer stays in view" 'centre 'small))
(if (>= (said) 2) (text 160 196 "picking it is not saying it" 'centre 'small 'bold))
```

---

## An example, slowly

One simple move catches the illusion: close the book and try.

Say you have read a page about the water cycle. First, close the book.

Then say or write the main ideas from memory: what happens to the
water, and in what order.

Now open the book and check. Mark what you missed or got wrong.

What you could recall, you know for now. What you missed is what to
study next. Either way, you learned something useful.

```figure
(still (text 160 40 "a page on the water cycle" 'centre 'body 'bold))
(if (>= (said) 1) (text 40 76 "first: close the book" 'small))
(if (>= (said) 2) (text 40 104 "then: write the main ideas" 'small))
(if (>= (said) 3) (text 40 132 "then: open it and check" 'small))
(if (>= (said) 4)
  (begin
    (text 40 168 "recalled: you know it, for now" 'small)
    (text 40 192 "missed: study that next" 'small 'bold)))
```

---

## This week

So: familiar is not the same as known. To tell, try without the page.

This week, close it before you reread. Write 3 things you remember,
then check.

```figure
(still (text 160 60 "familiar is not known" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "close it, write 3 things," 'centre 'small)
    (text 160 128 "then check" 'centre 'small)
    (text 160 180 "like Bram: harder now, more later" 'centre 'small 'bold)))
```

```sources
(source "Roediger and Karpicke, Test-Enhanced Learning, Psychological Science (2006)")
(source "Dunlosky and others, Improving Students' Learning... (2013)")
```
