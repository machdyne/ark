; life-sky figures. A star is (ra-hours dec-degrees magnitude), J2000,
; from The Bright Star Catalogue (Hoffleit and Warren, 1991).

; a star: an ink disc, bigger for a brighter star (smaller magnitude)
(define (sk-r mag) (clamp (- 4.4 (* 1.05 mag)) 1.4 6))
(define (sk-star x y mag) (circle x y (sk-r mag) 'ink))

; a flat chart, north up and east to the left, s units a degree
(define (sk-xy st ra0 dec0 cx cy s)
  (list (- cx (* s 15 (- (car st) ra0) (cos (deg->rad (cadr st)))))
        (- cy (* s (- (cadr st) dec0)))))

; lines (index pairs) in grey, then the stars over them; returns the points
(define (sk-draw stars lines pts)
  (for-each (lambda (ln)
              (let ((a (list-ref pts (car ln))) (b (list-ref pts (cadr ln))))
                (line (car a) (cadr a) (car b) (cadr b) 'grey 1)))
            lines)
  (for-each (lambda (st p) (sk-star (car p) (cadr p) (caddr st))) stars pts)
  pts)

(define (sk-chart stars lines ra0 dec0 cx cy s)
  (sk-draw stars lines (map (lambda (st) (sk-xy st ra0 dec0 cx cy s)) stars)))

; the northern sky facing north: the pole at cx cy, straight up is the
; part of the sky due south of the pole; lst (hours) turns the sky
(define (sk-pxy st lst cx cy s)
  (let ((r (* s (- 90 (cadr st))))
        (h (deg->rad (* 15 (- lst (car st))))))
    (list (- cx (* r (sin h))) (- cy (* r (cos h))))))

(define (sk-pchart stars lines lst cx cy s)
  (sk-draw stars lines (map (lambda (st) (sk-pxy st lst cx cy s)) stars)))

; the stars
(define sk-dipper '((11.062 61.75 1.8) (11.031 56.38 2.4) (11.897 53.69 2.4)
  (12.257 57.03 3.3) (12.900 55.96 1.8) (13.399 54.93 2.2) (13.792 49.31 1.9)))
(define sk-dipper-l '((0 1) (1 2) (2 3) (3 0) (3 4) (4 5) (5 6)))
(define sk-polaris '((2.530 89.26 2.0)))
(define sk-cas '((0.153 59.15 2.3) (0.675 56.54 2.2) (0.945 60.72 2.2)
  (1.430 60.24 2.7) (1.907 63.67 3.4)))
(define sk-cas-l '((0 1) (1 2) (2 3) (3 4)))
; Betelgeuse Bellatrix Mintaka Alnilam Alnitak Saiph Rigel Meissa
(define sk-orion '((5.919 7.41 0.5) (5.419 6.35 1.6) (5.533 -0.30 2.2)
  (5.604 -1.20 1.7) (5.679 -1.94 1.8) (5.796 -9.67 2.1) (5.242 -8.20 0.1)
  (5.585 9.93 3.4)))
(define sk-orion-l '((0 4) (1 2) (2 3) (3 4) (4 5) (2 6) (7 0) (7 1)))
(define sk-sirius '((6.752 -16.72 -1.5)))
; Vega Deneb Altair
(define sk-tri '((18.616 38.78 0.0) (20.690 45.28 1.3) (19.846 8.87 0.8)))
(define sk-tri-l '((0 1) (1 2) (2 0)))
; Acrux Mimosa Gacrux Delta Epsilon
(define sk-crux '((12.443 -63.10 0.8) (12.795 -59.69 1.3) (12.519 -57.11 1.6)
  (12.252 -58.75 2.8) (12.356 -60.40 3.6)))
(define sk-crux-l '((2 0) (1 3)))
; Alpha Centauri, Hadar (Beta Centauri)
(define sk-cen '((14.660 -60.83 -0.3) (14.064 -60.37 0.6)))

; the Moon seen from the northern hemisphere; e degrees from new (0)
; to full (180) and back to new (360). Lit on the right while waxing.
; The lit part is solid (bright on the screen), the dark part an outline.
(define (sk-moon cx cy r e)
  (let ((c (cos (deg->rad e))) (sd (if (< e 180) 1 -1)) (acc '()))
    (circle cx cy r 'paper)
    (for-range 0 13
      (lambda (i)
        (let ((t (deg->rad (- 90 (* 15 i)))))
          (set! acc (cons (- cy (* r (sin t))) acc))
          (set! acc (cons (+ cx (* sd r (cos t))) acc)))))
    (for-range 0 13
      (lambda (i)
        (let ((t (deg->rad (- (* 15 i) 90))))
          (set! acc (cons (- cy (* r (sin t))) acc))
          (set! acc (cons (+ cx (* sd r c (cos t))) acc)))))
    (if (> (abs (- e 0)) 1) (poly acc 'ink))
    (ring cx cy r 'ink 1.2)))

; the Moon (or Earth) from above, lit from the Sun on the left:
; the lit half solid, the dark half an outline
(define (sk-moon-top cx cy r)
  (circle cx cy r 'paper)
  (poly (arc-points cx cy r 90 270) 'ink)
  (ring cx cy r 'ink 1))

; the name of the phase e degrees from new
(define (sk-phase e)
  (let ((k (modulo (round (/ e 45)) 8)))
    (list-ref '("new moon" "waxing crescent" "first quarter" "waxing gibbous"
                "full moon" "waning gibbous" "last quarter" "waning crescent") k)))
