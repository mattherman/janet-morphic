(use jaylib)

(defn open []
  (init-window 800 600 "Morphic")
  (set-target-fps 60)
  (hide-cursor))

(defn close []
  (close-window))

(defn should-close []
  (window-should-close))

(defn render [commands]
  (begin-drawing)
  (clear-background [0 0 0])
  (each cmd commands
    (match cmd
      [:fill-rect [x y w h] color] (draw-rectangle x y w h color)))
  (end-drawing))
