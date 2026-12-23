(ns a.b
  (:require [c :as d]
            [e :as f]))

(defn g
  "doc"
  [a b]
  (when a
    (cond
      a 1
      b (h a
           b)
      :else {:a 1
             :b [1
                 2]}))
  (-> a
      (h 1)
      (i)))

(foo (let [a 1]
       (do
         a)))
