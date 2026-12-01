(use ./morphic)
(import ./canvas)

(defn main
  [& args]
  (def outer (make-morph RectMorph @{:bounds [0 0 100 100] :color 0x00FF00}))
  (def inner (make-morph RectMorph @{:bounds [10 10 80 80] :color 0x0000FF}))

  (:add-child outer inner)

  (def world (make-morph Morph))
  (:add-child world outer)
  (def canvas (canvas/init))

  (:draw-all world canvas))
