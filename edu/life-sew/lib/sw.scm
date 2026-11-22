; Sewing and Mending -- cloth, thread and needles for figures (prefix sw-).
;
; Cloth seen from above is a pattern fill: the right side 'cool (sparse
; dots), the wrong side 'plant (falling lines); the figure names the side
; in words too. Thread on the side you look at is thick ink with a white
; edge, so it reads over either fill; thread on the far side, hidden, is
; 'grey dots. A stitch is a list of needle holes '(x0 y0 x1 y1 ...): the
; needle comes up at hole 0, goes down at hole 1, up at hole 2, down at
; hole 3 ... so the thread lies on top from an even hole to the next, and
; underneath from an odd hole to the next.

(define (sw-fill side) (if (eq? side 'wrong) 'plant 'cool))

; a piece of cloth seen from above
(define (sw-cloth x y w h side)
  (rect x y w h (sw-fill side))
  (frame x y w h 'ink 1.5))

; a cloth seen cut through: a thin band, its upper face on top
(define (sw-band x y w side)
  (rect x y w 8 (sw-fill side))
  (frame x y w 8 'ink 1))

; a layer of cloth seen cut through, both faces shown: up is the side that
; faces up ('right or 'wrong); the lower half gets the other side's fill
(define (sw-layer x y w up)
  (rect x y w 4 (sw-fill up))
  (rect x (+ y 4) w 4 (sw-fill (if (eq? up 'wrong) 'right 'wrong)))
  (frame x y w 8 'ink 1))

; thread on the side you see, and thread on the far side
(define (sw-top x0 y0 x1 y1)
  (line x0 y0 x1 y1 'paper 6.5)
  (line x0 y0 x1 y1 'ink 3.5))
(define (sw-under x0 y0 x1 y1)
  (line x0 y0 x1 y1 'paper 3.5)
  (line x0 y0 x1 y1 'grey 1.5))

; thread along a list of points (a cut-through view, a loop)
(define (sw-thread pts)
  (path pts 'paper 6)
  (path pts 'ink 3))

; a needle hole, a knot, a hole still to come
(define (sw-hole x y) (circle x y 2.2 'paper) (ring x y 2.2 'ink 1))
(define (sw-knot x y) (circle x y 4.5 'paper) (circle x y 3.2 'ink))
(define (sw-next x y) (circle x y 4.5 'paper) (ring x y 4.5 'ink 1.2) (dot x y 'ink))

; a needle: its point at (tx, ty), lying at ang degrees (0: the point to
; the right, 90: the point up), 50 long, with an open eye at the back.
; Returns nothing; (sw-eye tx ty ang) is where its eye is.
(define sw-nl 50)
(define (sw-p tx ty ux uy nx ny t s)
  (list (- tx (* ux t) (* nx s)) (- ty (* uy t) (* ny s))))
(define (sw-needle tx ty ang)
  (let* ((a (deg->rad ang)) (ux (cos a)) (uy (- (sin a))) (nx (- uy)) (ny ux)
         (L sw-nl))
    (poly (append (sw-p tx ty ux uy nx ny -2.5 0) (sw-p tx ty ux uy nx ny 10 4.3)
                  (sw-p tx ty ux uy nx ny (+ L 1.5) 4.3) (sw-p tx ty ux uy nx ny (+ L 4) 0)
                  (sw-p tx ty ux uy nx ny (+ L 1.5) -4.3) (sw-p tx ty ux uy nx ny 10 -4.3)) 'paper)
    (poly (append (sw-p tx ty ux uy nx ny 0 0) (sw-p tx ty ux uy nx ny 12 2.7)
                  (sw-p tx ty ux uy nx ny L 2.7) (sw-p tx ty ux uy nx ny (+ L 2) 0)
                  (sw-p tx ty ux uy nx ny L -2.7) (sw-p tx ty ux uy nx ny 12 -2.7)) 'ink)
    (poly (append (sw-p tx ty ux uy nx ny (- L 12) 0) (sw-p tx ty ux uy nx ny (- L 10.5) 1.2)
                  (sw-p tx ty ux uy nx ny (- L 3.5) 1.2) (sw-p tx ty ux uy nx ny (- L 2) 0)
                  (sw-p tx ty ux uy nx ny (- L 3.5) -1.2) (sw-p tx ty ux uy nx ny (- L 10.5) -1.2)) 'paper)))
(define (sw-eye tx ty ang)
  (let* ((a (deg->rad ang)) (t (- sw-nl 6)))
    (list (- tx (* (cos a) t)) (+ ty (* (sin a) t)))))

; a needle with its thread: the point at (tx, ty), the thread from its eye
; to the hole at (hx, hy) where it last came up
(define (sw-needle-thread tx ty ang hx hy)
  (let ((e (sw-eye tx ty ang)))
    (sw-top hx hy (car e) (cadr e))
    (sw-needle tx ty ang)))

(define (sw-x pts i) (list-ref pts (* 2 i)))
(define (sw-y pts i) (list-ref pts (+ 1 (* 2 i))))

; a stitch sewn as far as hole n-1 (n from 1), seen from the right side.
; If more holes follow, the next move is shown: the needle about to go
; down (on top, its point at the next hole, lying at ang), or the place it
; comes up next (a ringed hole, reached by grey dots underneath). With
; ang #f, the next hole is only ringed (a needle hidden in a fold).
(define (sw-seq pts n ang)
  (let ((m (/ (length pts) 2)))
    (for-range 0 n (lambda (i) (sw-hole (sw-x pts i) (sw-y pts i))))
    (for-range 0 (- n 1)
      (lambda (i) (if (odd? i) (sw-under (sw-x pts i) (sw-y pts i) (sw-x pts (+ i 1)) (sw-y pts (+ i 1))))))
    ; the thread on its way underneath to the next hole goes under the
    ; stitches on top (in a backstitch it runs beneath the last one)
    (if (and (< n m) (even? n))
        (sw-under (sw-x pts (- n 1)) (sw-y pts (- n 1)) (sw-x pts n) (sw-y pts n)))
    (for-range 0 (- n 1)
      (lambda (i) (if (even? i) (sw-top (sw-x pts i) (sw-y pts i) (sw-x pts (+ i 1)) (sw-y pts (+ i 1))))))
    (if (< n m)
        (if (odd? n)
            (if ang
                (sw-needle-thread (sw-x pts n) (sw-y pts n) ang (sw-x pts (- n 1)) (sw-y pts (- n 1)))
                (sw-next (sw-x pts n) (sw-y pts n)))
            (sw-next (sw-x pts n) (sw-y pts n))))))

; the same stitch seen from the wrong side, the cloth turned over top to
; bottom (so left and right stay where they were): what lay underneath
; now shows, and what lay on top is hidden. dy moves it down the figure.
(define (sw-seq-back pts n dy)
  (for-range 0 (- n 1)
    (lambda (i) (if (even? i) (sw-under (sw-x pts i) (+ dy (sw-y pts i)) (sw-x pts (+ i 1)) (+ dy (sw-y pts (+ i 1)))))))
  (for-range 0 (- n 1)
    (lambda (i) (if (odd? i) (sw-top (sw-x pts i) (+ dy (sw-y pts i)) (sw-x pts (+ i 1)) (+ dy (sw-y pts (+ i 1))))))))

; a small label on a white box ('tiny, 5 units a letter), so it reads over
; cloth; align 'left, 'centre or 'right, baseline at y
(define (sw-tag x y words align)
  (let* ((w (+ 4 (* 5 (string-length words))))
         (x0 (cond ((eq? align 'left) (- x 2)) ((eq? align 'right) (- x w -2)) (else (- x (/ w 2))))))
    (rect x0 (- y 9) w 12 'paper)
    (text x y words 'ink 'tiny align)))
