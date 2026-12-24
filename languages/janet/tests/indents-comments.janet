(defn b [c d]
  # below
  (let [e 1 # after
        f 2]
    (when e
      # below
      f))
  (h c # after
     d)
  {:a 1
   # below
   :b 2})
