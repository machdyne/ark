# case

```lesson
(objective "Write a decoder and a 7-segment decoder with case and default.")
(minutes 25)
(keywords "case statement" "default (Verilog)")
```

When a value has many possible inputs, each with its own output, a
long `else if` chain gets hard to read. `case` lists them as a table.

A **case statement** compares one value with a list of choices and
runs the line of the first that matches. Here is a 2-to-4 decoder:

```verilog
module dec2to4 (input [1:0] n,
                output reg [3:0] y);
  always @(*) begin
    case (n)
      2'd0: y = 4'b0001;
      2'd1: y = 4'b0010;
      2'd2: y = 4'b0100;
      default: y = 4'b1000;
    endcase
  end
endmodule
```

```figure
(define n (slider 'n 0 3 1 "n" 1))
(fp2-table 40 40 60 '("n" "y")
  '(("0" "0001") ("1" "0010") ("2" "0100") ("3" "1000")) n)
(fp2-bits 190 60 4 (expt 2 n) 26)
(text 242 120 "y" 'centre 'small)
(caption "One output bit is 1: the one numbered n")
```

```sources
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: case statement")
```

```check
(text
  (ask "In dec2to4, n = 2'd2. What is y? Type the 4 bits.")
  (accept "0100") (accept "4'b0100")
  (wrong-if "0010" "That is the line for n = 1. Find the line that starts 2'd2.")
  (wrong-if "1000" "That is the last line, for n = 3. n = 2 has a line of its own.")
  (hint "Find the choice that matches 2'd2."))
```

---

## default

**default** is the choice for every value not listed. Here it catches
`n = 3`. Always give a `case` in an `always @(*)` block a `default`, so
that the output gets a value whatever the input is.

```check
(choice
  (ask "In dec2to4, which line gives y its value when n = 2'd3?")
  (right "default: y = 4'b1000;")
  (wrong "None: n = 3 is not listed, so y stays 0"
    "default catches every value not listed. n = 3 is one of them.")
  (hint "Which choice is for values with no line of their own?"))
```

---

## A 7-segment decoder

The 7 segments are a to g. Packed as `seg = {a, b, c, d, e, f, g}`,
with 1 for a lit segment, a `case` turns a digit into its segments.
The default here lights only the middle segment g, as a dash.

```verilog
case (d)
  4'd0: seg = 7'b1111110;
  4'd1: seg = 7'b0110000;
  4'd2: seg = 7'b1101101;
  4'd3: seg = 7'b1111001;
  4'd4: seg = 7'b0110011;
  4'd5: seg = 7'b1011011;
  4'd6: seg = 7'b1011111;
  4'd7: seg = 7'b1110000;
  4'd8: seg = 7'b1111111;
  4'd9: seg = 7'b1111011;
  default: seg = 7'b0000001;
endcase
```

```figure
(define d (slider 'd 0 15 2 "d" 1))
(define segs '("1111110" "0110000" "1101101" "1111001" "0110011" "1011011" "1011111" "1110000" "1111111" "1111011"))
(define s (if (< d 10) (list-ref segs d) "0000001"))
(fp2-seg7 60 60 s)
(text 80 160 (string-append "d = " (number->string d)) 'centre 'body)
(text 220 80 "abcdefg" 'centre 'body)
(text 220 105 s 'centre 'body 'bold)
(text 220 150 (if (< d 10) "a digit" "default") 'centre 'small)
```

```sources
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: case statement")
```

```check
(text
  (ask "Which 7 bits does the decoder give for the digit 7? Type them as abcdefg.")
  (accept "1110000") (accept "7'b1110000")
  (wrong-if "0110000" "That is 1: only b and c. A 7 also lights the top segment, a.")
  (hint "A 7 is the top bar and the right side.")
  (hint "a, b and c are lit; d, e, f and g are dark."))
```

---

## Worked example

```example
(example
  (problem "The decoder gets d = 4'd4. Which segments light?")
  (step "The line 4'd4 gives seg = 7'b0110011.")
  (step "Read the bits as a, b, c, d, e, f, g: 0, 1, 1, 0, 0, 1, 1.")
  (step "The 1s are b, c, f and g.")
  (answer "b, c, f and g: the shape of a 4."))
```

```example
(example
  (problem "The decoder gets d = 4'd12. What does it show?")
  (step "No line lists 4'd12.")
  (step "So the default line runs.")
  (step (text (ask "Which 7 bits does seg get? Type them.") (accept "0000001") (accept "7'b0000001")
    (wrong-if "0000000" "The default here is not blank: it lights g, the middle segment.")))
  (answer "seg = 7'b0000001: a dash."))
```

---

## Practice

```check
(text
  (ask "In dec2to4, n = 2'd0. What is y? Type the 4 bits.")
  (accept "0001") (accept "4'b0001")
  (wrong-if "1000" "That is the default, for n = 3. n = 0 has a line of its own.")
  (hint "Find the line that starts 2'd0."))
```

```check
(choice
  (ask "Which segment is off when the decoder shows 0?")
  (right "g, the middle")
  (wrong "a, the top" "The 0 has its top lit: the first bit of 1111110 is 1.")
  (wrong "None: all 7 are on" "All 7 on is the digit 8. A 0 has no middle bar.")
  (hint "Read 1111110 as a to g. Which one is 0?"))
```

---

So: `case` picks the line that matches, and `default` gives a value for
everything else.
