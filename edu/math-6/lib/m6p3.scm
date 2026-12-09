; Grade 6 math, part 3 (expressions, equations): figures.
; Every name starts with m6p3-. Units: 320 x 240, y down.

; a pan at ex on the beam at ey: nb x-blocks, then k unit weights
(define (m6p3-pan ex ey nb k)
 (let* ((py (- ey 10)) (per (max 1 (- 8 (* 2 nb)))) (ux (+ ex -44 (* nb 22))))
  (line ex ey ex py 'ink 2)
  (line (- ex 46) py (+ ex 46) py 'ink 3)
  (for-range 0 nb (lambda (i)
   (rect (+ ex -44 (* i 22)) (- py 28) 20 26 'paper)
   (frame (+ ex -44 (* i 22)) (- py 28) 20 26 'ink 1.5)
   (label (+ ex -34 (* i 22)) (- py 10) "x" 'body 'bold)))
  (for-range 0 k (lambda (j)
   (let ((c (modulo j per)) (r (quotient j per)))
    (rect (+ ux (* c 11)) (- py 12 (* r 11)) 10 10 'warm)
    (frame (+ ux (* c 11)) (- py 12 (* r 11)) 10 10 'ink 1))))))

; a balance: left nl blocks, kl units; right nr, kr; a block weighs x.
; It tips to the heavier side, level only when both weigh the same.
(define (m6p3-balance nl kl nr kr x)
 (let* ((wl (+ (* nl x) kl)) (wr (+ (* nr x) kr))
        (t (cond ((> wl wr) 12) ((< wl wr) -12) (else 0))))
  (poly '(146 222 174 222 160 160) 'grey)
  (line 136 222 184 222 'ink 2)
  (line 55 (+ 160 t) 265 (- 160 t) 'ink 3)
  (circle 160 160 4 'ink)
  (m6p3-pan 55 (+ 160 t) nl kl)
  (m6p3-pan 265 (- 160 t) nr kr)))

; number line a..b, numbers every e, open circle at c, arrow dir 1 or -1
(define (m6p3-ineq x0 x1 y a b e c dir)
 (number-line x0 x1 y a b 1 e)
 (let* ((cx (nl-x c)) (end (if (> dir 0) (+ x1 4) (- x0 4))))
  (line (+ cx (* dir 5)) y end y 'ink 4)
  (arrow (- end (* dir 2)) y (+ end (* dir 10)) y 'ink 4)
  (circle cx y 5 'paper)
  (ring cx y 5 'ink 2)))

; a table of rows of strings: a bold name nw wide, cells w wide
(define (m6p3-table x y nw w rows)
 (let loop ((l rows) (yy y))
  (if (pair? l)
   (begin
    (frame x yy nw 24 'ink 1)
    (text (+ x (/ nw 2)) (+ yy 17) (car (car l)) 'centre 'small 'bold)
    (let col ((c (cdr (car l))) (xx (+ x nw)))
     (if (pair? c)
      (begin
       (frame xx yy w 24 'ink 1)
       (text (+ xx (/ w 2)) (+ yy 17) (car c) 'centre 'small)
       (col (cdr c) (+ xx w)))))
    (loop (cdr l) (+ yy 24))))))

; a bar in n equal parts, each labelled; total over it ("" for none)
(define (m6p3-tape x y w h n each total)
 (frame x y w h 'ink 1.5)
 (for-range 0 n (lambda (i)
  (if (> i 0) (line (+ x (/ (* w i) n)) y (+ x (/ (* w i) n)) (+ y h) 'ink 1))
  (label (+ x (/ (* w (+ i 0.5)) n)) (+ y (/ h 2) 5) each 'small)))
 (if (> (string-length total) 0)
  (begin (path (list x (- y 4) x (- y 10) (+ x w) (- y 10) (+ x w) (- y 4)) 'ink 1)
   (label (+ x (/ w 2)) (- y 15) total 'small 'bold))))

; boxes widths ws, h high: names over (tops), at left (side), inside (ins)
(define (m6p3-rects x y h ws tops side ins)
 (text (- x 8) (+ y (/ h 2) 5) side 'right 'body 'bold)
 (let loop ((w ws) (t tops) (i ins) (xx x))
  (if (pair? w)
   (begin
    (frame xx y (car w) h 'ink 2)
    (label (+ xx (/ (car w) 2)) (- y 8) (car t) 'body 'bold)
    (label (+ xx (/ (car w) 2)) (+ y (/ h 2) 5) (car i) 'body)
    (loop (cdr w) (cdr t) (cdr i) (+ xx (car w)))))))

; a cube of n^3 unit cubes, s units each, front bottom left at x y
(define (m6p3-cube x y n s)
 (let* ((dx (* 0.45 s)) (dy (* 0.35 s)) (L (* n s)) (X (+ x L)) (T (- y L)))
  (rect x T L L 'paper)
  (poly (list x T X T (+ X (* n dx)) (- T (* n dy)) (+ x (* n dx)) (- T (* n dy))) 'paper)
  (poly (list X y X T (+ X (* n dx)) (- T (* n dy)) (+ X (* n dx)) (- y (* n dy))) 'cool)
  (for-range 0 (+ n 1) (lambda (i) (let ((a (+ x (* i s))) (b (- y (* i s))))
   (line a y a T 'ink 1) (line a T (+ a (* n dx)) (- T (* n dy)) 'ink 1)
   (line x b X b 'ink 1) (line X b (+ X (* n dx)) (- b (* n dy)) 'ink 1))))
  (for-range 1 (+ n 1) (lambda (k) (let ((a (* k dx)) (b (* k dy)))
   (line (+ x a) (- T b) (+ X a) (- T b) 'ink 1)
   (line (+ X a) (- y b) (+ X a) (- T b) 'ink 1))))))

; first-quadrant plane 0..xmax, 0..ymax, grid and numbers every xs, ys
(define (m6p3-plane l t w h xmax ymax xs ys xn yn)
 (graph l t w h 0 xmax 0 ymax)
 (let lx ((v xs)) (if (<= v (+ xmax 0.000001))
  (begin (line (gx v) (gy 0) (gx v) (gy ymax) 'grey 1) (lx (+ v xs)))))
 (let ly ((v ys)) (if (<= v (+ ymax 0.000001))
  (begin (line (gx 0) (gy v) (gx xmax) (gy v) 'grey 1) (ly (+ v ys)))))
 (graph-axes xs ys xn yn)
 (text (- (gx 0) 5) (+ (gy 0) 13) "0" 'right 'tiny))
