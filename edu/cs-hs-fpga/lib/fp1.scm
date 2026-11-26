; Digital Logic and FPGAs, part 1: gates, tables, timing and states.

; bit i of n, and n as d binary digits (most significant first)
(define (fp1-bit n i) (modulo (floor (/ n (expt 2 i))) 2))
(define (fp1-bin n d)
  (let loop ((i (- d 1)) (s ""))
    (if (< i 0) s (loop (- i 1) (string-append s (if (= 1 (fp1-bit n i)) "1" "0"))))))

; a gate's output for bits a and b
(define (fp1-out g a b)
  (cond ((eq? g 'not) (- 1 a))
        ((eq? g 'and) (* a b))
        ((eq? g 'or) (max a b))
        ((eq? g 'xor) (if (= a b) 0 1))
        ((eq? g 'nand) (- 1 (* a b)))
        ((eq? g 'nor) (- 1 (max a b)))
        (else (if (= a b) 1 0))))

(define (fp1-mv x y pts)
  (if (null? pts) '()
      (cons (+ x (car pts)) (cons (+ y (cadr pts)) (fp1-mv x y (cddr pts))))))
(define fp1-or-shape '(0 0 20 0 35 5 45 12 50 20 45 28 35 35 20 40 0 40 6 30 8 20 6 10 0 0))
(define fp1-back '(-6 40 0 30 2 20 0 10 -6 0))

; a gate symbol 50 x 40 from (x, y); inputs at y+10, y+30 (NOT: y+20),
; output at y+20; returns the x of the output
(define (fp1-gate g x y)
  (let ((bub (memq g '(not nand nor xnor))))
    (cond ((eq? g 'not) (path (fp1-mv x y '(0 4 50 20 0 36 0 4)) 'ink 1.5))
          ((memq g '(and nand))
           (path (fp1-mv x y '(30 0 0 0 0 40 30 40)) 'ink 1.5)
           (arc (+ x 30) (+ y 20) 20 -90 90 'ink 1.5))
          (else (path (fp1-mv x y fp1-or-shape) 'ink 1.5)
                (if (memq g '(xor xnor)) (path (fp1-mv (- x 2) y fp1-back) 'ink 1.5))))
    (if bub (begin (ring (+ x 54) (+ y 20) 4 'ink 1.5) (+ x 58)) (+ x 50))))

; where an input wire ends on a gate drawn at x
(define (fp1-ix g x)
  (cond ((memq g '(or nor)) (+ x 7)) ((memq g '(xor xnor)) (- x 2)) (else x)))

; a wire: thick for 1, thin for 0
(define (fp1-wire x0 y0 x1 y1 v)
  (line x0 y0 x1 y1 'ink (if (= v 1) 3 1)))

; a lamp: filled when lit
(define (fp1-lamp x y v)
  (if (= v 1) (circle x y 9 'ink) (ring x y 9 'ink 1.5)))

; one gate with inputs A (and B), its lamp, and its truth table with
; the row for a, b framed
(define (fp1-demo g a b)
  (let* ((one (eq? g 'not)) (o (fp1-out g a b)) (ix (fp1-ix g 70)))
    (text 18 (if one 75 65) "A" 'body 'bold)
    (fp1-wire 32 (if one 70 60) ix (if one 70 60) a)
    (if (not one) (begin (text 18 85 "B" 'body 'bold) (fp1-wire 32 80 ix 80 b)))
    (fp1-wire (fp1-gate g 70 50) 70 150 70 o)
    (fp1-lamp 162 70 o)
    (text 162 110 (fmt o 0) 'centre 'big)
    (fp1-table 210 40 (if one '("A" "out") '("A" "B" "out"))
      (if one (list (list 0 (fp1-out g 0 0)) (list 1 (fp1-out g 1 0)))
          (list (list 0 0 (fp1-out g 0 0)) (list 0 1 (fp1-out g 0 1))
                (list 1 0 (fp1-out g 1 0)) (list 1 1 (fp1-out g 1 1))))
      (if one a (+ (* 2 a) b)))))

; a block with its name in the middle
(define (fp1-box x y w h lab)
  (rect x y w h 'paper)
  (frame x y w h 'ink 1.5)
  (text (+ x (/ w 2)) (+ y (/ h 2) 5) lab 'centre 'small 'bold))

; a truth table: heads a list of strings, rows a list of lists of
; numbers (or strings); row hi framed (-1: none)
(define (fp1-cell v) (if (number? v) (fmt v 0) v))
; a column is 22 units wide, or wider for a long heading or cell
(define (fp1-cw h v) (max 22 (+ 8 (* 7 (max (string-length h) (string-length (fp1-cell v)))))))
(define (fp1-cxs heads row x)
  (if (null? heads) (list x)
      (cons x (fp1-cxs (cdr heads) (cdr row) (+ x (fp1-cw (car heads) (car row)))))))
(define (fp1-table x y heads rows hi)
  (let* ((rh 17) (n (length heads)) (xs (fp1-cxs heads (car rows) x)) (w (- (list-ref xs n) x)))
    (define (mid c) (/ (+ (list-ref xs c) (list-ref xs (+ c 1))) 2))
    (for-range 0 n
      (lambda (c) (text (mid c) y (list-ref heads c) 'centre 'small 'bold)))
    (line x (+ y 5) (+ x w) (+ y 5) 'ink 1)
    (for-range 0 (length rows)
      (lambda (r)
        (let ((row (list-ref rows r)) (ty (+ y 20 (* r rh))))
          (for-range 0 n
            (lambda (c) (text (mid c) ty (fp1-cell (list-ref row c)) 'centre 'small)))
          (if (= r hi) (frame (- x 2) (- ty 13) (+ 4 w) 17 'ink 1)))))))

; a timing diagram row: levels of 0, 1 or 'u, each w units wide; the
; name on the left of x
(define (fp1-lv v y h) (if (= v 1) y (+ y h)))
(define (fp1-wave x y w h levels name)
  (fp1-wavef x y w h (length levels) (lambda (k) (list-ref levels k)) name))
; the same, the level of slot k from (f k), for n slots
(define (fp1-wavef x y w h n f name)
  (text (- x 6) (+ y h -2) name 'right 'small 'bold)
  (for-range 0 n
    (lambda (k)
      (let ((v (f k)) (p (if (= k 0) 'u (f (- k 1)))) (x0 (+ x (* k w))))
        (if (eq? v 'u)
            (begin (line x0 y (+ x0 w) y 'ink 1) (line x0 (+ y h) (+ x0 w) (+ y h) 'ink 1))
            (begin (line x0 (fp1-lv v y h) (+ x0 w) (fp1-lv v y h) 'ink 1.5)
                   (if (and (number? p) (not (= p v))) (line x0 y x0 (+ y h) 'ink 1.5))))))))

; the list 0, 1, ... n-1
(define (fp1-range n)
  (let loop ((i (- n 1)) (l '())) (if (< i 0) l (loop (- i 1) (cons i l)))))

; a clock of n cycles, 4 slots a cycle: 0 0 1 1 (rising edge at slot 2)
(define (fp1-clock n)
  (if (= n 0) '() (append '(0 0 1 1) (fp1-clock (- n 1)))))

; the Q of a D flip-flop for the D levels d (4 slots a cycle), from q0:
; at each rising edge (slot 2, 6, ...) Q takes D from the slot before
(define (fp1-dff d q0)
  (let loop ((k 0) (ls d) (prev 0) (q q0) (out '()))
    (if (null? ls) (reverse out)
        (let ((nq (if (= (modulo k 4) 2) prev q)))
          (loop (+ k 1) (cdr ls) (car ls) nq (cons nq out))))))

; a state circle; a double ring when it is the present state
(define (fp1-state x y r name on)
  (circle x y r 'paper)
  (ring x y r 'ink 1.5)
  (if on (ring x y (- r 4) 'ink 2.5))
  (text x (+ y 5) name 'centre 'small 'bold))

; an arrow from the state at (x0,y0) to the one at (x1,y1), both of
; radius r, pushed sideways by bend; its label beside the middle
(define (fp1-link x0 y0 x1 y1 r bend lab)
  (let* ((dx (- x1 x0)) (dy (- y1 y0)) (l (sqrt (+ (* dx dx) (* dy dy))))
         (ux (/ dx l)) (uy (/ dy l)) (px (- uy)) (py ux)
         (ax (+ x0 (* ux r) (* px bend))) (ay (+ y0 (* uy r) (* py bend)))
         (bx (+ x1 (- (* ux r)) (* px bend))) (by (+ y1 (- (* uy r)) (* py bend)))
         (o (if (< bend 0) -12 12)))
    (arrow ax ay bx by 'ink 1.5)
    (text (+ (/ (+ ax bx) 2) (* px o)) (+ (/ (+ ay by) 2) (* py o) 4) lab 'centre 'tiny)))

; an arrow from a state to itself, over its top
(define (fp1-loop x y r lab)
  (arc x (- y r 8) 10 -30 210 'ink 1.5)
  (arrow (+ x 9) (- y r 4) (+ x 7) (- y r 1) 'ink 1.5)
  (text x (- y r 22) lab 'centre 'tiny))

; is the one-letter string ch in the string s?
(define (fp1-has s ch)
  (let loop ((i 0))
    (cond ((>= i (string-length s)) #f)
          ((string=? (substring s i (+ i 1)) ch) #t)
          (else (loop (+ i 1))))))

; the segments lit for the digits 0-9 (a common choice for 6, 7 and 9)
(define (fp1-digit-segs n)
  (list-ref '("abcdef" "bc" "abdeg" "abcdg" "bcfg" "acdfg" "acdefg" "abc" "abcdefg" "abcdfg") n))

; a 7-segment digit s units wide from (x, y), the segments in segs lit
(define (fp1-seg7 x y s segs)
  (let ((t (/ s 5)))
    (define (seg ch sx sy w h)
      (if (fp1-has segs ch) (rect sx sy w h 'ink) (frame sx sy w h 'ink 1)))
    (seg "a" (+ x t) y s t)
    (seg "g" (+ x t) (+ y s t) s t)
    (seg "d" (+ x t) (+ y s s t t) s t)
    (seg "f" x (+ y t) t s)
    (seg "b" (+ x s t) (+ y t) t s)
    (seg "e" x (+ y s t t) t s)
    (seg "c" (+ x s t) (+ y s t t) t s)))
