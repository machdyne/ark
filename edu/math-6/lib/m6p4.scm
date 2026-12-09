; math-6, part 4 (area, volume, nets, statistics): prefix m6p4-.
; Units are figure units, y down.

; oblique depth of one unit of an edge s long: right and up
(define (m6p4-dx s) (* 0.45 s))
(define (m6p4-dy s) (* 0.35 s))

; a box of l x w x h cubes, s units a cube, front bottom left at x y,
; with its cube lines (l w h are counts of cubes)
(define (m6p4-box x y l w h s)
  (let* ((dx (m6p4-dx s)) (dy (m6p4-dy s)) (L (* l s)) (H (* h s))
         (X (+ x L)) (T (- y H)) (Dx (* w dx)) (Dy (* w dy)))
    (rect x T L H 'paper)
    (poly (list x T X T (+ X Dx) (- T Dy) (+ x Dx) (- T Dy)) 'paper)
    (poly (list X y X T (+ X Dx) (- T Dy) (+ X Dx) (- y Dy)) 'cool)
    (for-range 0 (+ l 1) (lambda (i) (let ((a (+ x (* i s))))
      (line a y a T 'ink 1) (line a T (+ a Dx) (- T Dy) 'ink 1))))
    (for-range 0 (+ h 1) (lambda (j) (let ((b (- y (* j s))))
      (line x b X b 'ink 1) (line X b (+ X Dx) (- b Dy) 'ink 1))))
    (for-range 1 (+ w 1) (lambda (k) (let ((a (* k dx)) (b (* k dy)))
      (line (+ x a) (- T b) (+ X a) (- T b) 'ink 1)
      (line (+ X a) (- y b) (+ X a) (- T b) 'ink 1))))))

; the outline of a box l x w x h, s units a unit of length
(define (m6p4-boxo x y l w h s)
  (let* ((Dx (* w (m6p4-dx s))) (Dy (* w (m6p4-dy s))) (X (+ x (* l s))) (T (- y (* h s))))
    (rect x T (* l s) (* h s) 'paper)
    (poly (list x T X T (+ X Dx) (- T Dy) (+ x Dx) (- T Dy)) 'paper)
    (poly (list X y X T (+ X Dx) (- T Dy) (+ X Dx) (- y Dy)) 'cool)
    (path (list x y X y X T x T x y) 'ink 2)
    (path (list x T (+ x Dx) (- T Dy) (+ X Dx) (- T Dy) (+ X Dx) (- y Dy) X y) 'ink 2)
    (line X T (+ X Dx) (- T Dy) 'ink 2)))

; the small square of a right angle at cx cy, between directions a and a+90
(define (m6p4-right cx cy a)
  (let* ((c (cos (deg->rad a))) (s (sin (deg->rad a)))
         (x1 (+ cx (* 9 c))) (y1 (- cy (* 9 s))) (x2 (+ cx (* -9 s))) (y2 (- cy (* 9 c))))
    (path (list x1 y1 (+ x1 (- x2 cx)) (+ y1 (- y2 cy)) x2 y2) 'ink 1)))

; a closed outline through x y x y ..., filled with role (or #f)
(define (m6p4-shape pts role)
  (if role (poly pts role))
  (path (append pts (list (car pts) (cadr pts))) 'ink 2))

; a triangle, base x0..x1 along y, top corner px py; its height thin,
; the base drawn on thinly when the height falls outside
(define (m6p4-trih x0 x1 y px py)
  (path (list x0 y x1 y px py x0 y) 'ink 2)
  (if (< px x0) (line px y x0 y 'ink 1))
  (if (> px x1) (line x1 y px y 'ink 1))
  (line px py px y 'cool 1.5)
  (m6p4-right px y (if (< px x1) 0 90)))

; a face of a net: a rectangle with words in it
(define (m6p4-face x y w h s)
  (frame x y w h 'ink 1.5)
  (if s (text (+ x (/ w 2)) (+ y (/ h 2) 4) s 'centre 'tiny)))

; a triangle of a net, with words at its middle
(define (m6p4-tri x0 y0 x1 y1 x2 y2 s)
  (path (list x0 y0 x1 y1 x2 y2 x0 y0) 'ink 1.5)
  (if s (text (/ (+ x0 x1 x2) 3) (+ (/ (+ y0 y1 y2) 3) 4) s 'centre 'tiny)))

; a plane from -n to n each way, sz units a step, numbers every st
(define (m6p4-plane4 l t sz n st)
  (graph l t (* 2 n sz) (* 2 n sz) (- n) n (- n) n)
  (for-range (- n) (+ n 1) (lambda (i)
    (line (gx i) (gy (- n)) (gx i) (gy n) 'grey 1)
    (line (gx (- n)) (gy i) (gx n) (gy i) 'grey 1)))
  (graph-axes st st "x" "y"))

; dots over the last number line: one per value, values in order
(define (m6p4-dots vals role)
  (let loop ((l vals) (p #f) (k 0))
    (if (pair? l)
        (let ((k2 (if (and p (= (car l) p)) (+ k 1) 0)))
          (circle (nl-x (car l)) (- (nl-y) 10 (* k2 11)) 4.5 role)
          (loop (cdr l) (car l) k2)))))

; a box plot over the last number line, its middle at y:
; least a, lower quartile b, median m, upper quartile c, greatest d
(define (m6p4-bp y a b m c d)
  (let ((A (nl-x a)) (B (nl-x b)) (M (nl-x m)) (C (nl-x c)) (D (nl-x d)))
    (line A y B y 'ink 1.5) (line C y D y 'ink 1.5)
    (line A (- y 8) A (+ y 8) 'ink 1.5) (line D (- y 8) D (+ y 8) 'ink 1.5)
    (rect B (- y 12) (- C B) 24 'paper)
    (frame B (- y 12) (- C B) 24 'ink 1.5)
    (line M (- y 12) M (+ y 12) 'ink 2.5)))

; a histogram: left top width height, counts up to ym, numbers every ys,
; one name and one count for each interval; the bars touch
(define (m6p4-hist l t w h ym ys labs cs)
  (let* ((n (length cs)) (bw (/ w n)) (b (+ t h)))
    (for-range 0 (+ (quotient ym ys) 1) (lambda (j)
      (let ((yy (- b (* h (/ (* j ys) ym)))))
        (line (- l 4) yy l yy 'ink 1)
        (text (- l 7) (+ yy 4) (fmt (* j ys) 0) 'right 'tiny))))
    (let loop ((i 0) (c cs) (s labs))
      (if (pair? c)
          (let ((x (+ l (* i bw))) (hh (* h (/ (car c) ym))))
            (if (> (car c) 0)
                (begin (rect x (- b hh) bw hh 'cool) (frame x (- b hh) bw hh 'ink 1.5)))
            (text (+ x (/ bw 2)) (+ b 14) (car s) 'centre 'tiny)
            (loop (+ i 1) (cdr c) (cdr s)))))
    (line l b (+ l w) b 'ink 1.5)
    (line l t l b 'ink 1.5)))
