; How Computers Work, part 2 (the software): figure procedures.

; a box with a label in its middle; hi: a heavy frame and bold words
(define (sy2-box x y w h words hi)
  (rect x y w h 'paper)
  (frame x y w h 'ink (if hi 3 1))
  (if hi
      (text (+ x (/ w 2)) (+ y (/ h 2) 4) words 'centre 'small 'bold)
      (text (+ x (/ w 2)) (+ y (/ h 2) 4) words 'centre 'small)))

; boxes stacked downwards from (x, y), each h tall; box number hi
; (from 0) is drawn heavy, -1 for none
(define (sy2-stack x y w h names hi)
  (let loop ((ns names) (i 0))
    (if (pair? ns)
        (begin
          (sy2-box x (+ y (* i h)) w h (car ns) (= i hi))
          (loop (cdr ns) (+ i 1))))))

; boxes in a row from (x, y), each w wide with a gap, joined by arrows;
; box number hi drawn heavy
(define (sy2-flow x y w h gap names hi)
  (let loop ((ns names) (i 0))
    (if (pair? ns)
        (let ((bx (+ x (* i (+ w gap)))))
          (sy2-box bx y w h (car ns) (= i hi))
          (if (pair? (cdr ns))
              (arrow (+ bx w 1) (+ y (/ h 2)) (+ bx w gap -1) (+ y (/ h 2)) 'ink 1.5))
          (loop (cdr ns) (+ i 1))))))

; a bar from x, w wide, standing for the values lo to hi; each region
; is (start end "label" role), drawn to scale with its label under it
(define (sy2-membar x y w h lo hi regions)
  (frame x y w h 'ink 1)
  (for-each
    (lambda (r)
      (let ((a (+ x (* w (/ (- (car r) lo) (- hi lo)))))
            (b (+ x (* w (/ (- (list-ref r 1) lo) (- hi lo))))))
        (rect a y (- b a) h (list-ref r 3))
        (frame a y (- b a) h 'ink 1)
        (text (/ (+ a b) 2) (+ y h 13) (list-ref r 2) 'centre 'tiny)))
    regions))

; a packet as nested boxes: names from the outside in, each header hw
; wide on the left of its box; only the first n are drawn
(define (sy2-nest x y w h hw names n)
  (let loop ((ns names) (i 0))
    (if (and (pair? ns) (< i n))
        (let ((l (+ x (* i hw))) (t (+ y (* i 9)))
              (r (- (+ x w) (* i 5))) (b (- (+ y h) (* i 9))))
          (rect l t (- r l) (- b t) 'paper)
          (frame l t (- r l) (- b t) 'ink 1.5)
          (text (+ l (/ hw 2)) (+ t (/ (- b t) 2) 4) (car ns) 'centre 'tiny)
          (loop (cdr ns) (+ i 1))))))
