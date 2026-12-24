(ns a.b
  ; below
  (:require [c :as d] ; after
            [e :as f]))

(defn g
  ; below
  "doc"
  [a b]
  (when a ; after
    (cond
      ; below
      a 1
      b (h a ; after
           b)
      :else {:a 1
             ; below
             :b [1 ; after
                 2]}))
  (-> a
      ; below
      (h 1)
      (i)))

(foo (let [a 1] ; after
       (do
         ; below
         a)))
