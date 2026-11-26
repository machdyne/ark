; cs-hs-fpga part 2 (02-verilog-fpga): procedures for its figures.
; Every name starts with fp2-.

; n as d binary digits, most significant first
(define (fp2-bin n d)
  (let loop ((k 0) (v n) (s ""))
    (if (>= k d) s
        (loop (+ k 1) (quotient v 2)
              (string-append (if (= (modulo v 2) 1) "1" "0") s)))))

; bit i of n
(define (fp2-bit n i) (modulo (quotient n (expt 2 i)) 2))

; a box with a centred label
(define (fp2-box x y w h s)
  (frame x y w h 'ink 1.2)
  (text (+ x (/ w 2)) (+ y (/ h 2) 5) s 'centre 'small))

; the same, shaded and bold: the part a figure points at
(define (fp2-box-on x y w h s)
  (rect x y w h 'cool)
  (frame x y w h 'ink 2)
  (text (+ x (/ w 2)) (+ y (/ h 2) 5) s 'centre 'small 'bold))

; a module: a box with its name, inputs on the left, outputs on the right
(define (fp2-module x y w h name ins outs)
  (frame x y w h 'ink 1.5)
  (text (+ x (/ w 2)) (+ y 16) name 'centre 'small 'bold)
  (fp2-ports x y h ins -1)
  (fp2-ports (+ x w) y h outs 1))

(define (fp2-ports x y h names side)
  (let ((n (length names)))
    (for-range 0 n
      (lambda (i)
        (let ((py (+ y (* h (/ (+ i 1) (+ n 1))))))
          (line x py (+ x (* side 24)) py 'ink 1.5)
          (text (+ x (* side 28)) (+ py 4) (list-ref names i)
                (if (< side 0) 'right 'left) 'small))))))

; a table as text: heads a list of strings, rows a list of lists of
; strings; column width cw; row hi framed (-1 for none)
(define (fp2-table x y cw heads rows hi)
  (let ((nc (length heads)))
    (for-range 0 nc
      (lambda (c)
        (text (+ x (* c cw) (/ cw 2)) y (list-ref heads c) 'centre 'small 'bold)))
    (line x (+ y 5) (+ x (* nc cw)) (+ y 5) 'ink 1)
    (for-range 0 (length rows)
      (lambda (r)
        (let ((row (list-ref rows r)) (ry (+ y 20 (* r 16))))
          (if (= r hi) (frame (- x 2) (- ry 12) (+ (* nc cw) 4) 16 'ink 1.5))
          (for-range 0 nc
            (lambda (c)
              (text (+ x (* c cw) (/ cw 2)) ry (list-ref row c) 'centre 'small))))))))

; a timing diagram row: levels a list of 0 and 1, one per slot of w
; units; the trace is h units high; name to the left of x
(define (fp2-wave x y w h levels name)
  (text (- x 6) (+ y (/ h 2) 4) name 'right 'small)
  (let loop ((l levels) (k 0) (prev -1) (pts '()))
    (if (null? l)
        (path (reverse pts) 'ink 1.5)
        (let* ((v (car l)) (yy (if (= v 1) y (+ y h))) (xx (+ x (* k w))))
          (loop (cdr l) (+ k 1) v
                (if (or (= prev -1) (= prev v))
                    (cons yy (cons (+ xx w) (if (= prev -1) (cons yy (cons xx pts)) pts)))
                    (cons yy (cons (+ xx w) (cons yy (cons xx pts))))))))))

; the levels of a clock of n cycles: low then high, 2 slots a cycle,
; so the rising edges are at slots 1, 3, 5 ...
(define (fp2-clock n)
  (if (= n 0) '() (cons 0 (cons 1 (fp2-clock (- n 1))))))

; the Q of a D flip-flop, slot by slot, for the D levels d (one per
; slot of fp2-clock): at each rising edge (odd slot) Q takes the D of
; the slot before; it starts at q0
(define (fp2-dffq d q0)
  (let loop ((l d) (k 0) (prev 0) (q q0) (out '()))
    (if (null? l) (reverse out)
        (let ((nq (if (= (modulo k 2) 1) prev q)))
          (loop (cdr l) (+ k 1) (car l) nq (cons nq out))))))

; dashed marks at the rising edges of an n-cycle fp2-clock, from y0 to y1
(define (fp2-edges x w n y0 y1)
  (for-range 0 n
    (lambda (i)
      (line (+ x (* w (+ 1 (* 2 i)))) y0 (+ x (* w (+ 1 (* 2 i)))) y1 'grey 1))))

; an LED: a lit disc with rays, or a dark ring; its name below
(define (fp2-led x y on name)
  (if on
      (begin (circle x y 12 'accent) (ring x y 12 'ink 2)
             (line (- x 20) (- y 20) (- x 15) (- y 15) 'ink 1.5)
             (line (+ x 20) (- y 20) (+ x 15) (- y 15) 'ink 1.5)
             (line x (- y 26) x (- y 18) 'ink 1.5))
      (ring x y 12 'ink 2))
  (text x (+ y 28) name 'centre 'small))

; n bit boxes holding val, most significant on the left, index above
(define (fp2-bits x y n val w)
  (for-range 0 n
    (lambda (k)
      (let ((i (- n 1 k)) (bx (+ x (* k w))))
        (if (= (fp2-bit val i) 1) (rect bx y w w 'cool))
        (frame bx y w w 'ink 1.2)
        (text (+ bx (/ w 2)) (- y 4) (number->string i) 'centre 'tiny)
        (text (+ bx (/ w 2)) (+ y (/ w 2) 5) (if (= (fp2-bit val i) 1) "1" "0")
              'centre 'body 'bold)))))

; a 7-segment digit at x y (40 wide, 80 high); bits a string "abcdefg"
; of 0s and 1s; a lit segment is filled, a dark one only outlined
(define (fp2-seg7 x y bits)
  (let ((seg (lambda (i sx sy w h)
               (if (string=? (substring bits i (+ i 1)) "1")
                   (rect (+ x sx) (+ y sy) w h 'ink)
                   (frame (+ x sx) (+ y sy) w h 'grey 1)))))
    (seg 0 6 0 28 6) (seg 1 34 6 6 31) (seg 2 34 43 6 31)
    (seg 3 6 74 28 6) (seg 4 0 43 6 31) (seg 5 0 6 6 31) (seg 6 6 37 28 6)))

; a state: a ring with its name; a double ring when it is the present one
(define (fp2-state x y r name on)
  (ring x y r 'ink 1.5)
  (if on (begin (ring x y (- r 4) 'ink 1.5)))
  (text x (+ y 4) name 'centre 'small (if on 'bold 'small)))
