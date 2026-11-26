; cs-hs-sys part 1 (01-machine): figure procedures, prefix sy1-.

; bit i of n (bit 0 is worth 1)
(define (sy1-bit n i) (modulo (floor (/ n (expt 2 i))) 2))

; n as `digits` binary digits, most significant first
(define (sy1-bin n digits)
  (let loop ((i (- digits 1)) (acc ""))
    (if (< i 0) acc
        (loop (- i 1) (string-append acc (if (= 1 (sy1-bit n i)) "1" "0"))))))

; n as `digits` hex digits
(define (sy1-hex n digits)
  (let loop ((i (- digits 1)) (acc ""))
    (if (< i 0) acc
        (let ((d (modulo (floor (/ n (expt 16 i))) 16)))
          (loop (- i 1) (string-append acc (substring "0123456789ABCDEF" d (+ d 1))))))))

; a row of `digits` bit boxes, w wide, from (x, y), most significant on
; the left, a gap after every 4. labels: #f, #t (place values) or a list
; of strings, one per box from the left.
(define (sy1-bits x y digits n w labels)
  (for-range 0 digits
    (lambda (k)
      (let* ((i (- digits 1 k))
             (bx (+ x (* k w) (* 6 (floor (/ k 4)))))
             (cx (+ bx (/ w 2)))
             (one (= 1 (sy1-bit n i))))
        (if one (rect (+ bx 1) (+ y 1) (- w 2) (- w 2) 'ink))
        (frame bx y w w 'ink 1)
        (text cx (+ y (/ w 2) 6) (if one "1" "0") 'centre 'body (if one 'paper 'ink))
        (cond ((eq? labels #t) (text cx (- y 5) (fmt (expt 2 i) 0) 'centre 'tiny))
              ((pair? labels) (text cx (- y 5) (list-ref labels k) 'centre 'tiny)))))))

; registers as boxes: names and values (strings), one row each, from (x, y)
; hi: the index of the row to mark (or -1)
(define (sy1-regs x y names vals hi)
  (for-range 0 (length names)
    (lambda (k)
      (let ((ry (+ y (* k 26))))
        (if (= k hi) (rect (+ x 40) ry 110 22 'accent))
        (text (+ x 34) (+ ry 16) (list-ref names k) 'right 'body 'bold)
        (frame (+ x 40) ry 110 22 'ink 1)
        (rect (+ x 52) (+ ry 4) 86 14 'paper)
        (text (+ x 95) (+ ry 16) (list-ref vals k) 'centre 'body)))))

; an instruction's bits (a string of 32 0s and 1s) split into fields.
; widths: bits in each field from the left; names: a label under each.
(define (sy1-fields x y bits widths names)
  (let loop ((ws widths) (ns names) (pos 0) (fx x) (row 0))
    (if (pair? ws)
        (let* ((n (car ws)) (fw (* n 9)))
          (frame fx y fw 22 'ink 1)
          (text (+ fx (/ fw 2)) (+ y 15) (substring bits pos (+ pos n)) 'centre 'small)
          (text (+ fx (/ fw 2)) (+ y 36 (* 12 (modulo row 2))) (car ns) 'centre 'tiny)
          (loop (cdr ws) (cdr ns) (+ pos n) (+ fx fw 1) (+ row 1))))))

; the memory map as a bar: rows of (address name), each the same height
; (each top-nibble region of 256 MB is one row, so it is to scale).
; hi: the index of the row to shade (or -1)
(define (sy1-memmap x y w rows hi)
  (for-range 0 (length rows)
    (lambda (k)
      (let ((r (list-ref rows k)) (ry (+ y (* k 14))))
        (if (= k hi) (rect (+ x 76) ry w 14 'warm))
        (frame (+ x 76) ry w 14 'ink 1)
        (text (+ x 70) (+ ry 11) (car r) 'right 'tiny)
        (if (not (string=? (cadr r) ""))
            (begin
              (if (= k hi) (rect (+ x 80) (+ ry 2) (- w 8) 10 'paper))
              (text (+ x 76 (/ w 2)) (+ ry 11) (cadr r) 'centre 'tiny)))))))

; a labelled block
(define (sy1-box x y w h words role)
  (rect x y w h role)
  (frame x y w h 'ink 1.5)
  (rect (+ x 6) (+ y (/ h 2) -9) (- w 12) 14 'paper)
  (text (+ x (/ w 2)) (+ y (/ h 2) 2) words 'centre 'small 'bold))

; a quadratic curve as points
(define (sy1-qb x0 y0 cx cy x1 y1)
  (let loop ((i 0) (acc '()))
    (if (> i 8) acc
        (let* ((t (/ (- 8 i) 8)) (u (- 1 t)))
          (loop (+ i 1)
                (cons (+ (* u u x0) (* 2 u t cx) (* t t x1))
                      (cons (+ (* u u y0) (* 2 u t cy) (* t t y1)) acc)))))))

; a gate 'and 'or 'xor 'nand 'nor 'not, 48 x 40, from (x, y), with
; input wires and values a, b (0 or 1; b unused for 'not) and its
; output. Returns the output.
(define (sy1-gate kind x y a b)
  (let* ((out (cond ((eq? kind 'and) (* a b))
                    ((eq? kind 'or) (max a b))
                    ((eq? kind 'xor) (modulo (+ a b) 2))
                    ((eq? kind 'nand) (- 1 (* a b)))
                    ((eq? kind 'nor) (- 1 (max a b)))
                    (else (- 1 a))))
         (bub (or (eq? kind 'nand) (eq? kind 'nor) (eq? kind 'not)))
         (dee (or (eq? kind 'and) (eq? kind 'nand)))
         (tip (+ x (cond (dee 42) ((eq? kind 'not) 44) (else 48))))
         (inx (+ x (if (or dee (eq? kind 'not)) 0 4)))
         (ox (+ tip (if bub 8 0))))
    (cond (dee
           (path (list (+ x 22) y x y x (+ y 40) (+ x 22) (+ y 40)) 'ink 1.5)
           (arc (+ x 22) (+ y 20) 20 -90 90 'ink 1.5))
          ((eq? kind 'not)
           (path (list x y x (+ y 40) (+ x 44) (+ y 20) x y) 'ink 1.5))
          (else
           (path (sy1-qb x y (+ x 30) y (+ x 48) (+ y 20)) 'ink 1.5)
           (path (sy1-qb x (+ y 40) (+ x 30) (+ y 40) (+ x 48) (+ y 20)) 'ink 1.5)
           (path (sy1-qb x y (+ x 12) (+ y 20) x (+ y 40)) 'ink 1.5)
           (if (eq? kind 'xor)
               (path (sy1-qb (- x 7) y (+ x 5) (+ y 20) (- x 7) (+ y 40)) 'ink 1.5))))
    (if bub (ring (+ tip 4) (+ y 20) 4 'ink 1.5))
    (if (eq? kind 'not)
        (begin (line (- x 30) (+ y 20) x (+ y 20) 'ink 1.5)
               (text (- x 34) (+ y 25) (fmt a 0) 'right 'body 'bold))
        (begin (line (- x 30) (+ y 10) inx (+ y 10) 'ink 1.5)
               (line (- x 30) (+ y 30) inx (+ y 30) 'ink 1.5)
               (text (- x 34) (+ y 15) (fmt a 0) 'right 'body 'bold)
               (text (- x 34) (+ y 35) (fmt b 0) 'right 'body 'bold)))
    (line ox (+ y 20) (+ ox 30) (+ y 20) 'ink 1.5)
    (text (+ ox 34) (+ y 25) (fmt out 0) 'left 'body 'bold)
    out))
