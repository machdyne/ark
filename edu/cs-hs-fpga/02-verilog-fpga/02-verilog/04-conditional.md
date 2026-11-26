# Choosing with ? :

```lesson
(objective "Write a multiplexer with the conditional operator and compare values with ==.")
(minutes 20)
(keywords "conditional operator")
```

A multiplexer picks one of its inputs. Verilog has an operator that
does exactly that.

The **conditional operator** is written `s ? b : a`. If `s` is 1, its
value is `b`; if `s` is 0, its value is `a`. So this module is a
2-to-1 multiplexer, with `sel` as its select input:

```verilog
module mux2 (input a, input b, input sel,
             output y);
  assign y = sel ? b : a;
endmodule
```

```figure
(define a (if (toggle 'a "a") 1 0))
(define b (if (toggle 'b "b" #t) 1 0))
(define s (if (toggle 's "sel") 1 0))
(poly '(130 50 190 75 190 165 130 190) 'paper)
(path '(130 50 190 75 190 165 130 190 130 50) 'ink 1.5)
(text 160 125 "mux" 'centre 'small)
(line 60 90 130 90 (if (= s 0) 'ink 'grey) (if (= s 0) 3 1))
(line 60 150 130 150 (if (= s 1) 'ink 'grey) (if (= s 1) 3 1))
(text 52 94 (string-append "a = " (number->string a)) 'right 'small)
(text 52 154 (string-append "b = " (number->string b)) 'right 'small)
(text 140 108 "0" 'small) (text 140 156 "1" 'small)
(line 160 210 160 180 'ink 1.5)
(text 160 225 (string-append "sel = " (number->string s)) 'centre 'small)
(line 190 120 240 120 'ink 3)
(text 248 125 (string-append "y = " (number->string (if (= s 1) b a))) 'body 'bold)
```

```sources
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: operators")
```

```check
(number
  (ask "assign y = sel ? b : a; With sel = 0, a = 1 and b = 0, what is y? Type 0 or 1.")
  (answer 1)
  (wrong-if 0 "sel is 0, so y takes the value after the colon: a, which is 1.")
  (hint "When sel is 0, y is the value after the colon."))
```

---

## Whole vectors

The same line works for vectors. With 4-bit `a`, `b` and `y`, the
line `assign y = sel ? b : a;` is a 4-bit multiplexer: one 2-to-1
multiplexer for each bit, all switched by `sel` together.

```verilog
module mux4bit (input [3:0] a, input [3:0] b, input sel, output [3:0] y);
  assign y = sel ? b : a;
endmodule
```

```check
(text
  (ask "a = 4'b0101, b = 4'b1100 and sel = 1. What is y? Type the 4 bits.")
  (accept "1100") (accept "4'b1100")
  (wrong-if "0101" "That is a, which y gives when sel is 0. Here sel is 1.")
  (hint "When sel is 1, y is the value before the colon."))
```

---

## Comparing

`a == b` is 1 when `a` and `b` are equal in every bit, and 0
otherwise. `a != b` is the opposite. Both give a single bit, so they
fit well as the condition of `? :`.

```verilog
module same (input [3:0] a, input [3:0] b, output eq);
  assign eq = (a == b);
endmodule
```

```check
(number
  (ask "a = 4'b0101 and b = 4'b0100. What is a == b? Type 0 or 1.")
  (answer 0)
  (wrong-if 1 "== needs every bit to match. Bit 0 differs: 1 in a, 0 in b.")
  (hint "Compare the bits one by one."))
```

---

## Worked example

```example
(example
  (problem "Write an output big that is 4'd9 when a equals 4'd3, and 4'd0 otherwise.")
  (step "The condition is a == 4'd3.")
  (step "If it is 1, big is 4'd9; if 0, big is 4'd0.")
  (step "assign big = (a == 4'd3) ? 4'd9 : 4'd0;")
  (answer "assign big = (a == 4'd3) ? 4'd9 : 4'd0;"))
```

```example
(example
  (problem "assign m = (a == b) ? 4'd1 : c; Find m when a = 4'd2, b = 4'd5 and c = 4'd7.")
  (step "a == b compares 2 and 5: not equal, so 0.")
  (step "The condition is 0, so m takes the value after the colon.")
  (step (number (ask "What is m, in decimal?") (answer 7)
    (wrong-if 1 "1 is the value when a equals b. 2 and 5 differ.")))
  (answer "m = 4'd7."))
```

---

## Practice

```check
(choice
  (ask "Which line passes b when sel is 1 and a when sel is 0?")
  (right "assign y = sel ? b : a;")
  (wrong "assign y = sel ? a : b;"
    "This passes a when sel is 1. The value just after ? is the one for a 1.")
  (wrong "assign y = sel & b | a;"
    "When sel is 0 this gives a, but when sel is 1 and a is 1, it gives 1 even if b is 0.")
  (hint "After ? comes the value for 1; after : the value for 0."))
```

```check
(number
  (ask "a = 4'd6 and b = 4'd6. What is a != b? Type 0 or 1.")
  (answer 0)
  (wrong-if 1 "!= is 1 only when the values differ. 6 and 6 are equal.")
  (hint "!= means not equal."))
```

---

So: `sel ? b : a` is a multiplexer, and `==` and `!=` give a 1-bit
answer to a comparison.
