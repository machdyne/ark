; Growing Food: figures. Every name starts with gd-.

; a line that reads over any fill: a paper line under an ink one
(define (gd-ln x0 y0 x1 y1 w)
  (line x0 y0 x1 y1 'paper (+ w 3))
  (line x0 y0 x1 y1 'ink w))

; soil: a band x y w h in 'earth, its surface a thick line at y
(define (gd-ground x y w h)
  (rect x y w h 'earth)
  (line x y (+ x w) y 'ink 2))

; an oval as a polygon of 8 points (no sin or cos per frame)
(define gd-oct '(1 0 0.71 0.71 0 1 -0.71 0.71 -1 0 -0.71 -0.71 0 -1 0.71 -0.71))
(define (gd-ov cx cy rx ry p)
  (if (null? p) '()
      (cons (+ cx (* rx (car p))) (cons (+ cy (* ry (cadr p))) (gd-ov cx cy rx ry (cddr p))))))
(define (gd-oval cx cy rx ry role) (poly (gd-ov cx cy rx ry gd-oct) role))

; a seed: an ink oval with a paper rim, so it shows on soil
(define (gd-seed cx cy rx ry)
  (gd-oval cx cy (+ rx 2) (+ ry 2) 'paper)
  (gd-oval cx cy rx ry 'ink))

; a leaf from its base x y, length len, to the right (dir 1) or left (-1)
(define (gd-leaf x y len dir role)
  (let ((tx (+ x (* dir len))) (ty (- y (* len 0.35))))
    (poly (list x y (+ x (* dir len 0.45)) (- y (* len 0.42)) tx ty (+ x (* dir len 0.55)) (+ y (* len 0.05))) role)
    (path (list x y (+ x (* dir len 0.5)) (- y (* len 0.2)) tx ty) 'ink 1)))

; a plant from a seed at depth d under the surface at x y, at a stage:
; 0 a seed, 1 a root, 2 a shoot, 3 seed leaves above the soil,
; 4 true leaves above them too. The soil is drawn by the caller.
(define (gd-sprout x y d stage)
  (let ((sy (+ y d)))
    (if (>= stage 1)
        (begin (gd-ln x sy x (+ sy 30) 1.5)
               (gd-ln x (+ sy 14) (- x 9) (+ sy 26) 1)
               (gd-ln x (+ sy 20) (+ x 8) (+ sy 32) 1)))
    (if (= stage 2) (gd-ln x sy x (+ y 3) 2))
    (if (>= stage 3)
        (begin (gd-ln x sy x (- y 40) 2)
               (gd-leaf x (- y 38) 22 -1 'plant)
               (gd-leaf x (- y 38) 22 1 'plant)))
    (if (>= stage 4)
        (begin (line x (- y 40) x (- y 66) 'ink 2)
               (gd-leaf x (- y 62) 34 -1 'good)
               (gd-leaf x (- y 64) 34 1 'good)))
    (if (<= stage 2) (gd-seed x sy 6 4))))

; a jar test: a jar x y w h with layers (fractions of h, from the
; bottom) of sand, silt and clay, water above, labels on the right
(define (gd-jar x y w h sand silt clay)
  (let* ((b (+ y h)) (s1 (- b (* h sand))) (s2 (- s1 (* h silt))) (s3 (- s2 (* h clay)))
         (lx (+ x w 12)))
    (rect x s1 w (- b s1) 'warm)
    (rect x s2 w (- s1 s2) 'cool)
    (rect x s3 w (- s2 s3) 'earth)
    (line x s1 (+ x w) s1 'ink 1)
    (line x s2 (+ x w) s2 'ink 1)
    (line x s3 (+ x w) s3 'ink 1)
    (line x (+ y 14) (+ x w) (+ y 14) 'ink 1)
    (frame x y w h 'ink 2)
    (rect (- x 4) (- y 8) (+ w 8) 8 'ink)
    (if (> sand 0) (text lx (+ 4 (/ (+ b s1) 2)) "sand" 'small))
    (if (> silt 0) (text lx (+ 4 (/ (+ s1 s2) 2)) "silt" 'small))
    (if (> clay 0) (text lx (+ 4 (/ (+ s2 s3) 2)) "clay" 'small))
    (text lx (+ 4 (/ (+ s3 y 14) 2)) "water" 'small)))

; a compost pile x y (bottom left) w wide: layers from the bottom, each
; (kind height) with kind 'g a green layer or 'b a brown one
(define (gd-pile x y w layers)
  (let loop ((ls layers) (top y) (i 0))
    (if (pair? ls)
        (let* ((k (car (car ls))) (h (cadr (car ls))) (t (- top h)))
          (rect x t w h (if (eq? k 'g) 'plant 'earth))
          (line x t (+ x w) t 'paper 3)
          (line x t (+ x w) t 'ink 1)
          (text (+ x w 10) (+ t (/ h 2) 4) (if (eq? k 'g) "greens" "browns") 'small)
          (loop (cdr ls) t (+ i 1)))))
  (line (- x 20) y (+ x w 20) y 'ink 2))

; a row of n cells cw wide and 22 high from x y, with labels in them
(define (gd-row x y n cw labels)
  (let loop ((i 0) (ls labels))
    (if (< i n)
        (begin (frame (+ x (* i cw)) y cw 22 'ink 1)
               (if (pair? ls) (text (+ x (* i cw) (/ cw 2)) (+ y 15) (car ls) 'tiny 'centre))
               (loop (+ i 1) (if (pair? ls) (cdr ls) ls))))))

; mark cell i of such a row with a bar under it
(define (gd-cell x y cw i role)
  (rect (+ x (* i cw) 1) (+ y 25) (- cw 2) 10 role))

; words on a paper patch, so they read over soil or a pattern
(define (gd-tag x y words)
  (rect (- x 3) (- y 11) (+ 6 (* 7 (string-length words))) 15 'paper)
  (text x y words 'small))
