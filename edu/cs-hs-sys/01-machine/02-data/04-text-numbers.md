# Text, numbers and new lines

```lesson
(objective "Tell the text \"42\" from the number 42, and name the control codes for a new line.")
(standards "3A-DA-09")
(minutes 20)
(keywords "control code" "line feed")
```

The digit 7 is a character like any other, with the ASCII code 55. So
the text "42" and the number 42 are different in memory, and a program
must convert between them.

| Stored as | Bytes |
|---|---|
| the number 42, in one byte | 0x2A |
| the text "42" | 0x34 0x32 |

```sources
(source "Timeless Computing (docs/tc.md), Information: Text")
```

```check
(number
  (ask "The digit 0 is 48 in ASCII. What is the code of the digit 7?")
  (answer 55) (from "48 + 7")
  (wrong-if 7 "7 is the number. The character 7 has its own code, 7 places after the digit 0.")
  (hint "The digits come in order after 0, which is 48."))
```

---

## From text to number

To turn a digit's code into its value, take away 48, the code of 0.
For text with several digits, a program works from the left: multiply
what it has so far by 10, then add the next digit.

```example
(example
  (problem "A program reads the bytes 0x34 0x32. What number is the text?")
  (step "0x34 is 52. 52 - 48 = 4.")
  (step "0x32 is 50. 50 - 48 = 2.")
  (step "4 x 10 + 2 = 42.")
  (answer "The text is the number 42."))
```

```check
(number
  (ask "A program reads the text \"305\", three bytes. Each byte minus 48 is a digit. What is the number?")
  (answer 305) (from "3 * 100 + 0 * 10 + 5")
  (wrong-if 8 "That adds the digits. Each digit has a place: 3 hundreds, 0 tens, 5 ones.")
  (hint "The digits are 3, 0 and 5."))
```

---

## Codes that are not printed

ASCII codes 0 to 31, and 127, are **control codes**. They are not
drawn; they tell the screen or printer what to do. The one you meet
most is the **line feed**, code 10. The common ones:

| Code | Name | Does |
|---|---|---|
| 8 | backspace | moves back one place |
| 10 | line feed | moves to a new line |
| 13 | carriage return | moves to the start of the line |
| 27 | escape | starts a special command |

```sources
(source "Timeless Computing (docs/tc.md), Information: Text")
```

```check
(choice
  (ask "Which of these is a control code, not a printed character?")
  (right "10")
  (wrong "32"
    "32 is the space. It prints nothing you can see, but it takes up a place on the line like a letter does.")
  (wrong "48"
    "48 is the digit 0, a printed character.")
  (hint "Control codes are 0 to 31, and 127."))
```

---

## The end of a line

A **line feed**, code 10, ends a line of text. Unix-like systems end
each line with a line feed alone. Windows and some internet standards use a
carriage return and then a line feed: 13, 10. This difference still
causes problems when text moves between systems.

The first program that runs when a Zeitlos computer starts sends a
carriage return before each line feed when it prints a line of text.

```sources
(source "Timeless Computing (docs/tc.md), Information: Text")
(source "Zeitlos source, sw/bios/bios.c: putchar()")
```

```check
(number
  (ask "A text has 3 lines, each ended by a carriage return and a line feed. How many control code bytes does it hold?")
  (answer 6) (from "3 * 2")
  (wrong-if 3 "Each line ends with two codes, 13 and 10.")
  (hint "2 codes for each of 3 lines."))
```

---

## Practice

```check
(choice
  (ask "A program adds the text \"5\" and the text \"3\" as if they were numbers, without converting. Which sum does it get?")
  (right "104, the codes 53 + 51" (true "53 + 51 = 104"))
  (wrong "8, the right sum" (false "53 + 51 = 8")
    "That needs the program to convert each character to its value first. Unconverted, it adds the codes 53 and 51.")
  (wrong "53, the text \"53\""
    "Joining the two texts would give \"53\". Adding them as numbers adds their codes.")
  (hint "The code of 5 is 53, and of 3 is 51."))
```

So: digits in text are character codes, not numbers, and control codes
such as line feed, 10, move the text instead of printing.
