; Writing at Work: figure procedures. Every name starts with wr-.

; A page seen from far off: a frame with a title over it, and n rows
; of grey bars standing for lines of text. Row `main` (from 0) is a
; solid ink bar: the main point. Give -1 for no main point.
(define (wr-page x y w h n main title)
  (frame x y w h 'ink 1.5)
  (text (+ x (/ w 2)) (- y 6) title 'small 'centre 'bold)
  (for-range 0 n
    (lambda (i)
      (let ((by (+ y 12 (* i 14))))
        (if (= i main)
            (rect (+ x 8) by (- w 16) 8 'ink)
            (rect (+ x 8) (+ by 1) (- w 26) 5 'grey))))))

; A labelled block inside a page: a frame with words in it.
(define (wr-block x y w h words role)
  (rect x y w h role)
  (frame x y w h 'ink 1)
  (rect (+ x 4) (+ y 4) (- w 8) 14 'paper)
  (text (+ x (/ w 2)) (+ y 15) words 'small 'centre 'bold))
