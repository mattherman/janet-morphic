(use jaylib)

(defn init []
  (init-window 800 600 "Morphic")
  (set-target-fps 60)
  (hide-cursor)
  
  (while (not (window-should-close))
    (begin-drawing)
    (clear-background [0 0 0])
    (end-drawing))
  (close-window))

