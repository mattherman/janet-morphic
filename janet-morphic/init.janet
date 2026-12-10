(use ./morphic)
(import ./canvas)

(defn main
  [& args]
  (def outer (make-morph RectMorph @{:bounds [0 0 100 100] :color 0x54aeffff}))
  (def inner (make-morph RectMorph @{:bounds [10 10 80 80] :color 0x66b416ff}))

  (:add-child outer inner)

  (def world (make-morph Morph))
  (:add-child world outer)
  (canvas/open)

  (while (not (canvas/should-close))
    (def commands (:draw-all world))
    (pp commands)
    (canvas/render commands))

  (canvas/close))
