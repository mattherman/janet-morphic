(import ./canvas :as canvas)

(def Morph @{:draw (fn [self canvas] (print "[Morph]"))
             :draw-all (fn [self canvas]
                         (:draw self canvas)
                         (each submorph (self :submorphs)
                           (:draw-all submorph canvas)))
             :add-child (fn [self child]
                          # TODO: Remove the child from its current owner if it has one
                          (array/push (self :submorphs) child)
                          (set (child :owner) self))})

(defn make-morph [morph-type &opt impl]
  (def morph (merge @{:submorphs @[]} (default impl @{})))
  (table/setproto morph morph-type)
  morph)

(def RectMorph (make-morph Morph @{:draw (fn [self canvas]
                                           (printf "[RectMorph] bounds: %q color: %x" (self :bounds) (self :color)))
                                   :bounds [0 0 10 10]
                                   :color 0xFF0000}))
