; life-speak figures. Every name starts with sp-.

; a box with centered words; on: picked out (a heavy frame, a shaded
; strip at the left, bold words)
(define (sp-box x y w h s on)
  (rect x y w h 'paper)
  (if on (rect x y 8 h 'warm))
  (frame x y w h 'ink (if on 3 1))
  (if on
      (text (+ x 4 (/ w 2)) (+ y (/ h 2) 5) s 'centre 'small 'bold)
      (text (+ x (/ w 2)) (+ y (/ h 2) 5) s 'centre 'small)))

; a talk's shape: an opening, 3 key points side by side, a closing.
; names: 5 strings; k: the part picked out (0-4), or -1 for none.
(define (sp-shape names k)
  (sp-box 60 12 200 34 (list-ref names 0) (= k 0))
  (sp-box 8 92 96 34 (list-ref names 1) (= k 1))
  (sp-box 112 92 96 34 (list-ref names 2) (= k 2))
  (sp-box 216 92 96 34 (list-ref names 3) (= k 3))
  (sp-box 60 172 200 34 (list-ref names 4) (= k 4))
  (arrow 110 46 56 90 'ink 1)
  (arrow 160 46 160 90 'ink 1)
  (arrow 210 46 264 90 'ink 1)
  (arrow 56 126 110 170 'ink 1)
  (arrow 160 126 160 170 'ink 1)
  (arrow 264 126 210 170 'ink 1))

; a timing line to scale: x y the left end of the line, w its length,
; most: the seconds it spans (marked every 60 s), parts: (("Open" 30) ...)
; drawn as boxes along it, limit: seconds where a heavy mark stands
; (0 for none).
(define (sp-timeline x y w most parts limit)
  (let ((px (lambda (s) (+ x (* w (/ s most))))))
  (line x y (+ x w) y 'ink 1.5)
  (for-range 0 (+ 1 (quotient most 60))
    (lambda (m)
      (line (px (* m 60)) y (px (* m 60)) (+ y 6) 'ink 1)
      (text (px (* m 60)) (+ y 20) (fmt m 0) 'centre 'small)))
  (text (+ x (/ w 2)) (+ y 36) "minutes" 'centre 'small)
  (let loop ((l parts) (t 0) (i 0))
    (if (pair? l)
        (let* ((s (cadr (car l))) (a (px t)) (b (px (+ t s))))
          (rect a (- y 30) (- b a) 30 (if (= 0 (modulo i 2)) 'cool 'paper))
          (frame a (- y 30) (- b a) 30 'ink 1)
          (if (> (- b a) 30)
              (begin
                (rect (- (/ (+ a b) 2) 14) (- y 22) 28 14 'paper)
                (text (/ (+ a b) 2) (- y 11) (car (car l)) 'centre 'tiny)))
          (loop (cdr l) (+ t s) (+ i 1)))))
  (if (> limit 0)
      (begin
        (line (px limit) (- y 48) (px limit) (+ y 8) 'ink 3)
        (text (px limit) (- y 52) "limit" 'centre 'small 'bold)))))
