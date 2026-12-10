(def Morph @{:draw (fn [self] [:none])
             :draw-all (fn [self]
                         (let [subshapes (mapcat (fn [submorph] (:draw-all submorph)) (self :submorphs))]
                           @[(:draw self) ;subshapes]))
             :add-child (fn [self child]
                          # TODO: Remove the child from its current owner if it has one
                          (array/push (self :submorphs) child)
                          (set (child :owner) self))})

(defn make-morph [morph-type &opt impl]
  (def morph (merge @{:submorphs @[]} (default impl @{})))
  (table/setproto morph morph-type)
  morph)

(def RectMorph (make-morph Morph @{:draw (fn [self] [:fill-rect (self :bounds) (self :color)])
                                   :bounds [0 0 10 10]
                                   :color 0xFF0000FF}))
