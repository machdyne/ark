; Grade 6 math, part 1 (ratios and rates): figures.
; Every name starts with m6p1-. Units: 320 x 240, y down.

; a double number line from x0 to x1: the top line at y, the bottom at
; y+50, both cut into n equal steps whose ticks line up; names tn and bn
; at the left; tops and bots: a string for each tick 0..n ("" for none)
(define (m6p1-dnl x0 x1 y n tn bn tops bots)
 (line x0 y (+ x1 8) y 'ink 1.5)
 (line x0 (+ y 50) (+ x1 8) (+ y 50) 'ink 1.5)
 (text (- x0 8) (+ y 5) tn 'right 'small 'bold)
 (text (- x0 8) (+ y 55) bn 'right 'small 'bold)
 (for-range 0 (+ n 1) (lambda (k)
  (let ((x (lerp x0 x1 (/ k n))))
   (line x (- y 6) x (+ y 6) 'ink 1)
   (line x (+ y 44) x (+ y 56) 'ink 1)
   (text x (- y 11) (list-ref tops k) 'centre 'small)
   (text x (+ y 73) (list-ref bots k) 'centre 'small)))))

; a table: rows of strings, the first a bold name nw wide, cells w wide
(define (m6p1-table x y nw w rows)
 (let loop ((l rows) (yy y))
  (if (pair? l)
   (begin
    (frame x yy nw 26 'ink 1)
    (text (+ x (/ nw 2)) (+ yy 18) (car (car l)) 'centre 'small 'bold)
    (let col ((c (cdr (car l))) (xx (+ x nw)))
     (if (pair? c)
      (begin
       (frame xx yy w 26 'ink 1)
       (text (+ xx (/ w 2)) (+ yy 18) (car c) 'centre 'small)
       (col (cdr c) (+ xx w)))))
    (loop (cdr l) (+ yy 26))))))

; an arrow from cell i to cell j (from 0) of a table drawn with
; m6p1-table: over the edge at y (d = -1) or under it (d = 1), labelled
(define (m6p1-hop x y nw w i j d lab)
 (let ((a (+ x nw (* w (+ i 0.5)))) (b (+ x nw (* w (+ j 0.5)))) (e (+ y (* d 14))))
  (path (list a (+ y (* d 3)) a e b e) 'ink 1)
  (arrow b e b (+ y (* d 3)) 'ink 1)
  (text (/ (+ a b) 2) (+ e (if (< d 0) -5 15)) lab 'centre 'small)))

; tape diagrams: rows (name parts each), each part s wide and 26 high,
; one row every 40 from y; every part the same size
(define (m6p1-tapes x y s rows)
 (let loop ((l rows) (yy y))
  (if (pair? l)
   (let* ((r (car l)) (n (cadr r)))
    (text (- x 8) (+ yy 18) (car r) 'right 'small 'bold)
    (for-range 0 n (lambda (i)
     (frame (+ x (* i s)) yy s 26 'ink 1.5)
     (text (+ x (* s (+ i 0.5))) (+ yy 18) (caddr r) 'centre 'small)))
    (loop (cdr l) (+ yy 40))))))

; a bracket right of x from y0 to y1, its label beside it
(define (m6p1-brace x y0 y1 lab)
 (path (list x y0 (+ x 6) y0 (+ x 6) y1 x y1) 'ink 1)
 (text (+ x 12) (+ (/ (+ y0 y1) 2) 5) lab 'left 'small 'bold))

; a bracket over x0..x1 above y, its label over it
(define (m6p1-over x0 x1 y lab)
 (path (list x0 (- y 3) x0 (- y 9) x1 (- y 9) x1 (- y 3)) 'ink 1)
 (text (/ (+ x0 x1) 2) (- y 14) lab 'centre 'small 'bold))

; a 10 x 10 square, side 10s, its first n small squares shaded
; (whole columns first)
(define (m6p1-hund x y s n role)
 (let ((c (quotient n 10)) (r (modulo n 10)))
  (if (> c 0) (rect x y (* c s) (* 10 s) role))
  (if (> r 0) (rect (+ x (* c s)) y s (* r s) role))
  (for-range 1 10 (lambda (i)
   (line (+ x (* i s)) y (+ x (* i s)) (+ y (* 10 s)) 'paper 3)
   (line x (+ y (* i s)) (+ x (* 10 s)) (+ y (* i s)) 'paper 3)))
  (grid x y 10 10 s)
  (frame x y (* 10 s) (* 10 s) 'ink 2)))

; n groups, each of a circles over b squares, in a light frame
(define (m6p1-groups x y n a b)
 (let ((w (+ 8 (* 16 (max a b)))))
  (for-range 0 n (lambda (g)
   (let ((x0 (+ x (* g (+ w 8)))))
    (frame x0 y w 46 'grey 1)
    (for-range 0 a (lambda (i) (circle (+ x0 12 (* 16 i)) (+ y 13) 6 'ink)))
    (for-range 0 b (lambda (i)
     (rect (+ x0 6 (* 16 i)) (+ y 26) 12 12 'cool)
     (frame (+ x0 6 (* 16 i)) (+ y 26) 12 12 'ink 1))))))))

; a first-quadrant plane 0..xmax, 0..ymax, grid and numbers every xs, ys
(define (m6p1-plane l t w h xmax ymax xs ys xn yn)
 (graph l t w h 0 xmax 0 ymax)
 (let lx ((v xs)) (if (<= v (+ xmax 0.000001))
  (begin (line (gx v) (gy 0) (gx v) (gy ymax) 'grey 1) (lx (+ v xs)))))
 (let ly ((v ys)) (if (<= v (+ ymax 0.000001))
  (begin (line (gx 0) (gy v) (gx xmax) (gy v) 'grey 1) (ly (+ v ys)))))
 (graph-axes xs ys xn yn)
 (text (- (gx 0) 5) (+ (gy 0) 13) "0" 'right 'tiny))
