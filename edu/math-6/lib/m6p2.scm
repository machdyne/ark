; Grade 6 math, part 2 (the number system): figure procedures.
; Every name starts with m6p2-. Units: the figure's 320 x 240, y down.

; "k/b" as a string, for (math ...)
(define (m6p2-s k b) (string-append (fmt k 0) "/" (fmt b 0)))

; long division as US schools write it. x: the left edge of the
; dividend, y: the quotient's baseline. Each string is put one
; character a column (14 units), its last character in column e (the
; dividend's first digit is column 0). rows: (("204" 3 #t) ...), each
; a string, its last column and #t for a line under it.
(define (m6p2-ldiv x y dsor dend quo qend rows)
  (define (put s e yy)
    (let ((m (string-length s)))
      (for-range 0 m
        (lambda (i)
          (label (+ x 10 (* 14 (- e (- m 1 i)))) yy (substring s i (+ i 1)) 'body 'bold)))))
  (text (- x 14) (+ y 22) dsor 'right 'body 'bold)
  (arc (- x 10) (+ y 17) 12 -50 50 'ink 1.5)
  (line (- x 3) (+ y 6) (+ x 6 (* 14 (string-length dend))) (+ y 6) 'ink 1.5)
  (put dend (- (string-length dend) 1) (+ y 22))
  (put quo qend y)
  (let loop ((l rows) (yy (+ y 42)))
    (if (pair? l)
        (let* ((r (car l)) (s (car r)) (e (cadr r)) (m (string-length s)))
          (put s e yy)
          (if (caddr r)
              (line (+ x 2 (* 14 (- e m -1))) (+ yy 5) (+ x 18 (* 14 e)) (+ yy 5) 'ink 1.5))
          (loop (cdr l) (+ yy 20))))))

; a vertical number line at x from top (value `to`) to bot (value
; `from`), a tick every step, numbers every lstep on the left, and zl
; beside 0 on the right ("" for none). Sets the line for m6p2-vy.
(define m6p2-V (list 120 20 200 -10 10))
(define (m6p2-vy v)
  (let ((L m6p2-V))
    (lerp (caddr L) (cadr L) (/ (- v (cadddr L)) (- (car (cddddr L)) (cadddr L))))))
(define (m6p2-vline x top bot from to step lstep zl)
  (set! m6p2-V (list x top bot from to))
  (line x (- top 6) x (+ bot 6) 'ink 1.5)
  (let loop ((v from))
    (if (<= v (+ to 0.000001))
        (let ((yy (m6p2-vy v)) (big (near-whole? (/ (- v from) lstep))))
          (line (- x (if big 6 3)) yy (+ x (if big 6 3)) yy 'ink 1)
          (if big (text (- x 10) (+ yy 4) v 'right 'small))
          (loop (+ v step)))))
  (if (> (string-length zl) 0) (text (+ x 12) (+ (m6p2-vy 0) 4) zl 'left 'small)))

; a point on the vertical line, its label on the right
(define (m6p2-vmark v role . lab)
  (let ((x (car m6p2-V)) (yy (m6p2-vy v)))
    (circle x yy 4 role)
    (ring x yy 4 'ink 1)
    (if (pair? lab) (text (+ x 12) (+ yy 4) (car lab) 'left 'small))))

; a plane from -n to n on both axes, sz units a step, its top left at
; l t: grid lines, the axes with numbers every 1, and (if q) the
; quadrant names in their corners
(define (m6p2-plane4 l t sz n q)
  (graph l t (* 2 n sz) (* 2 n sz) (- n) n (- n) n)
  (for-range (- n) (+ n 1)
    (lambda (i)
      (line (gx i) (gy (- n)) (gx i) (gy n) 'grey 1)
      (line (gx (- n)) (gy i) (gx n) (gy i) 'grey 1)))
  (graph-axes 1 1 "x" "y")
  (text (- (gx 0) 4) (+ (gy 0) 13) "0" 'right 'tiny)
  (if q
      (for-each
        (lambda (p)
          (let ((xx (gx (* (car p) (- n 0.7)))) (yy (gy (* (cadr p) (- n 0.7)))))
            (rect (- xx 13) (- yy 9) 26 17 'paper)
            (text xx (+ yy 5) (caddr p) 'centre 'body 'bold)))
        '((1 1 "I") (-1 1 "II") (-1 -1 "III") (1 -1 "IV")))))

; wh wholes side by side, w units in all, each cut into n parts; the
; first p parts shaded; groups of q parts marked under the bar from the
; left, numbered 1, 2, ..., a last part group labelled r/q
(define (m6p2-fit x y w wh n p q)
  (let* ((ww (/ w wh)) (u (/ ww n)) (g (ceiling (/ p q))))
    (for-range 0 wh
      (lambda (k) (frac-bar-at (+ x (* k ww)) y ww 26 n (clamp (- p (* k n)) 0 n) 'cool)))
    (for-range 1 wh
      (lambda (k) (line (+ x (* k ww)) (- y 4) (+ x (* k ww)) (+ y 30) 'ink 3)))
    (for-range 0 g
      (lambda (i)
        (let* ((a (+ x (* u q i))) (r (min q (- p (* q i)))) (b (+ a (* u r))))
          (path (list (+ a 2) (+ y 32) (+ a 2) (+ y 38) (- b 2) (+ y 38) (- b 2) (+ y 32)) 'ink 1.5)
          (if (< r q)
              (math (/ (+ a b) 2) (+ y 60) (m6p2-s r q) 15)
              (text (/ (+ a b) 2) (+ y 54) (fmt (+ i 1) 0) 'centre 'body 'bold)))))))

; a number line from 0 to w wholes, each cut into b parts; numbers
; under the wholes (lab 'whole) or k/b under every mark (lab 'frac).
; It sets the line for nl-x, nl-mark and nl-jump.
(define (m6p2-line x0 x1 y w b lab)
  (set! %nl (list x0 x1 y 0 w))
  (line (- x0 8) y (+ x1 8) y 'ink 1.5)
  (for-range 0 (+ (* w b) 1)
    (lambda (k)
      (let ((x (lerp x0 x1 (/ k (* w b)))) (whole (= 0 (modulo k b))))
        (line x (- y (if whole 7 4)) x (+ y (if whole 7 4)) 'ink (if whole 2 1))
        (cond ((eq? lab 'frac) (math x (+ y 24) (m6p2-s k b) 13))
              ((and whole (eq? lab 'whole))
               (text x (+ y 22) (fmt (/ k b) 0) 'centre 'body)))))))
